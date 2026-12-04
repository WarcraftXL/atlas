-- SPDX-License-Identifier: MIT
-- Copyright (c) 2026 WarcraftXL
--
-- Holds every entry of the atlas against Wow.exe 12340 read from disk.
--
--   functions    the address is a function's start (something calls it, points at it, or it
--                follows the padding between functions); its size ends where a function may
--                end and overlaps no other; a declared convention and parameters agree with the
--                function's own code and with its callers' (conventions.lua)
--   globals      the address is inside a data section and something addresses it
--   vtables      each slot holds the function the entry names; a slot without a function entry
--                is a stub whose `ret` pops what its parameters fill; the constructor's code
--                stores the vtable
--   structs      the fields lie inside the size, in order, without overlapping; an embedded
--                struct's size is its own entry's; a field's witness function addresses it; bit
--                fields fit their integer, share no bit, and their witness masks their width
--   inlined      the functions it is inlined into are entries
--   call_sites   a five-byte call to the callee, inside the caller
--   sites        a place inside a function (an instruction, or an operand inside one) whose
--                bytes are the ones the entry declares
--   client_dbs   the global is the store StaticDBLoadAll loads, the file name is the one its
--                record's GetFilename answers, and the record's Load compares the row size
--   update_fields every descriptor record, the dword counts, and the mirror lists the watch
--                ranges come from

local bit = require("bit")
local x86 = require("atlas.x86")
local conventions = require("atlas.conventions")
local load = require("atlas.load")
local ffi = require("ffi")

local M = {}

local function fmt(...) return string.format(...) end

-- --- the map of functions -----------------------------------------------------------------------

local function function_map(model)
  local starts, extent = {}, {}
  for _, f in ipairs(model.functions) do
    if f.size and not extent[f.at] then
      extent[f.at] = f.size
      starts[#starts + 1] = f.at
    elseif f.size and f.size > extent[f.at] then
      extent[f.at] = f.size
    end
  end
  table.sort(starts)
  local map = { starts = starts, extent = extent }
  function map.extent_at(address) return extent[address] end
  function map.containing(address)
    local lo, hi = 1, #starts
    local found
    while lo <= hi do
      local mid = math.floor((lo + hi) / 2)
      if starts[mid] <= address then found = mid; lo = mid + 1 else hi = mid - 1 end
    end
    if not found then return nil end
    local s = starts[found]
    if address >= s + extent[s] then return nil end
    return s, extent[s]
  end
  return map
end

-- --- references found in the bytes --------------------------------------------------------------

-- Which addresses the image's bytes point at: dwords of the data sections, and immediates of
-- `push imm32`, `mov r32, imm32` and `mov r/m32, imm32` in .text.
local function pointer_index(image)
  local data_refs, code_imms, code_any, mov_ecx, getters = {}, {}, {}, {}, {}
  local text = image.text
  -- Four bytes that read as a short string ("Feb\0") are an address only by accident when the
  -- dwords around them read as strings too.
  local function printable(c) return c >= 0x20 and c < 0x7F end
  local function stringy(p, o, size)
    if o < 0 or o + 4 > size then return false end
    return p[o + 3] == 0 and printable(p[o]) and (printable(p[o + 1]) or p[o + 1] == 0)
      and (printable(p[o + 2]) or p[o + 2] == 0)
  end
  for _, s in ipairs(image.sections) do
    if s ~= text then
      local p = s.bytes
      for o = 0, s.size - 4, 4 do
        local v = p[o] + p[o + 1] * 256 + p[o + 2] * 65536 + p[o + 3] * 16777216
        if v >= 0x00400000 and v < 0x01000000
            and not (stringy(p, o, s.size) and (stringy(p, o - 4, s.size) or stringy(p, o + 4, s.size))) then
          data_refs[v] = (data_refs[v] or 0) + 1
        end
      end
    end
  end
  local p = text.bytes
  for o = 1, text.size - 4 do
    local v = p[o] + p[o + 1] * 256 + p[o + 2] * 65536 + p[o + 3] * 16777216
    if v >= 0x00400000 and v < 0x01000000 then
      code_any[v] = (code_any[v] or 0) + 1
      local b1 = p[o - 1]
      local imm = (b1 == 0x68) or (b1 >= 0xB8 and b1 <= 0xBF)
      if b1 == 0xB9 then mov_ecx[v] = text.va + o - 1 end
      if b1 == 0xB8 and p[o + 4] == 0xC3 then getters[v] = text.va + o - 1 end
      if not imm and o >= 2 and p[o - 2] == 0xC7 then
        local modrm = b1
        imm = modrm < 0x40 and (modrm % 8) ~= 4 and (modrm % 8) ~= 5
      end
      if not imm and o >= 3 and p[o - 3] == 0xC7 then
        local modrm = p[o - 2]
        imm = modrm >= 0x40 and modrm < 0x80 and (modrm % 8) ~= 4
      end
      if not imm and o >= 6 and p[o - 6] == 0xC7 and p[o - 5] == 0x05 then imm = true end
      if imm then code_imms[v] = (code_imms[v] or 0) + 1 end
    end
  end
  -- The NUL-terminated strings of .rdata, by text: their first address.
  local strings = {}
  local rdata = image:section(".rdata")
  if rdata then
    local q, start = rdata.bytes, 0
    for o = 0, rdata.size - 1 do
      if q[o] == 0 then
        if o > start then
          local str = ffi.string(q + start, o - start)
          if not strings[str] then strings[str] = rdata.va + start end
        end
        start = o + 1
      end
    end
  end
  return { data = data_refs, imm = code_imms, any = code_any, mov_ecx = mov_ecx, getters = getters, strings = strings }
end

-- --- the checks ---------------------------------------------------------------------------------

local Verifier = {}
Verifier.__index = Verifier

function M.new(model, image, decoder, options)
  local self = setmetatable({ model = model, image = image, decoder = decoder, options = options or {} }, Verifier)
  self.text = image.text
  self.map = function_map(model)
  self.reader = conventions.reader(decoder, self.map)
  self.results = {}          -- kind -> { pass, fail }
  self.failures = {}         -- { kind, where, problems }
  self.warnings = {}
  return self
end

function Verifier:record(kind, where, problems)
  local r = self.results[kind]
  if not r then r = { pass = 0, fail = 0 }; self.results[kind] = r end
  if #problems == 0 then
    r.pass = r.pass + 1
  else
    r.fail = r.fail + 1
    self.failures[#self.failures + 1] = { kind = kind, where = where, problems = problems }
  end
end

function Verifier:warn(where, text) self.warnings[#self.warnings + 1] = where .. ": " .. text end

function Verifier:in_text(address)
  return address >= self.text.va and address < self.text.va + self.text.size
end

function Verifier:byte(address) return self.image:u8(address) end

-- Why `address` is a function's start, or nil.
function Verifier:start_evidence(address)
  local refs = self.decoder:references()
  if refs.calls[address] then return "called" end
  if self.pointers.data[address] then return "pointed at from data" end
  if self.pointers.imm[address] then return "an immediate in code" end
  local before = self:byte(address - 1)
  if before == 0xCC or before == 0x90 then return "after padding" end
  if address % 16 == 0 then
    if before == 0xC3 then return "aligned after a ret" end
    if self:byte(address - 3) == 0xC2 then return "aligned after a ret n" end
  end
  if refs.jumps[address] and address % 16 == 0 then return "an aligned jump target" end
  return nil
end

-- Whether a function may end at `finish`: padding follows, another function starts there (an
-- entry, or an address something calls or points at), or it is a 16-byte boundary (a function
-- ending exactly on one has no padding).
function Verifier:end_evidence(finish)
  local b = self:byte(finish)
  if b == 0xCC or b == 0x90 then return true end
  if self.map.extent_at(finish) or self:start_evidence(finish) then return true end
  return finish % 16 == 0
end

function Verifier:check_functions()
  local seen = {}
  local starts = self.map.starts
  for _, f in ipairs(self.model.functions) do
    local problems = {}
    local function problem(...) problems[#problems + 1] = fmt(...) end
    if seen[f.at] then
      problem("0x%08X is also %s", f.at, seen[f.at])
    end
    seen[f.at] = f._where
    if not self:in_text(f.at) then
      problem("0x%08X is outside .text", f.at)
    else
      if not self:start_evidence(f.at) then
        problem("nothing calls 0x%08X, points at it, or puts it after padding: not a function's start", f.at)
      end
      if f.size then
        local finish = f.at + f.size
        if finish > self.text.va + self.text.size then
          problem("its size 0x%X runs past .text", f.size)
        elseif self:byte(finish - 1) == 0xCC then
          problem("its size 0x%X takes in the int3 padding after its code (0x%08X)", f.size, finish - 1)
        elseif not self:end_evidence(finish) then
          problem("its size 0x%X ends at 0x%08X, inside code: no padding, no function and no 16-byte boundary there",
            f.size, finish)
        end
        self:check_boundary(f, problem)
        local s, e = self.map.containing(f.at - 1)
        if s and s ~= f.at and s + e > f.at then
          problem("it starts inside the function at 0x%08X (0x%X bytes)", s, e)
        end
      end
      if f.conv then
        if not f.size then
          problem("a convention is declared, but no size says where its code ends")
        else
          local ok, err = pcall(function() self:check_convention(f, problems) end)
          if not ok then problem("its code cannot be read: %s", type(err) == "table" and err.unusable or tostring(err)) end
        end
      end
    end
    self:record("functions", f._where, problems)
  end
end

-- The function's code decodes from its start and its last instruction ends at its size. The
-- decode of the whole of .text answers for most functions; one it does not reach in step, or
-- that ends in data, is decoded on its own.
-- The functions that never return: the targets of calls followed directly by padding.
function Verifier:noreturn()
  if self._noreturn then return self._noreturn end
  local marks, p, size, base = self.decoder:boundaries(), self.text.bytes, self.text.size, self.text.va
  local out = {}
  for o = 0, size - 6 do
    if marks[o] == 3 and p[o] == 0xE8 and p[o + 5] == 0xCC then
      local rel = p[o + 1] + p[o + 2] * 256 + p[o + 3] * 65536 + p[o + 4] * 16777216
      if rel >= 0x80000000 then rel = rel - 0x100000000 end
      out[base + o + 5 + rel] = true
    end
  end
  self._noreturn = out
  return out
end

-- Whether code may stop after the instruction at `insn_at`: a return, a jump, or a call to a
-- function that never returns.
function Verifier:may_end_after(mn, insn_at, target, finish)
  if x86.ENDS[mn] then return true end
  if mn ~= "call" then return false end
  -- A call followed by padding is a call that does not return.
  return (target ~= nil and self:noreturn()[target] == true) or self:byte(finish) == 0xCC
end

function Verifier:check_boundary(f, problem)
  local marks = self.decoder:boundaries()
  local o, finish = f.at - self.text.va, f.at + f.size
  if marks[o] ~= 0 and marks[o + f.size] ~= 0 then
    local k = o + f.size - 1
    while k > o and marks[k] == 0 do k = k - 1 end
    local kind = marks[k]
    local target
    if kind == 3 and self.text.bytes[k] == 0xE8 then
      local p = self.text.bytes
      local rel = p[k + 1] + p[k + 2] * 256 + p[k + 3] * 65536 + p[k + 4] * 16777216
      if rel >= 0x80000000 then rel = rel - 0x100000000 end
      target = self.text.va + k + 5 + rel
    end
    if kind == 2 or (kind == 3 and ((target and self:noreturn()[target]) or self:byte(finish) == 0xCC)) then return end
  end
  local insns = self.decoder:disasm(f.at, finish)
  if insns[1] and insns[1].mn == "(bad)" then
    problem("0x%08X does not decode", f.at)
    return
  end
  -- A function whose switch tables follow its code ends in data, which decodes as anything.
  local code = x86.trim_tables(insns, f.at, finish)
  if #code < #insns then return end
  local last = insns[#insns]
  if last and last.addr + last.size ~= finish then
    problem("its size 0x%X ends at 0x%08X, inside the instruction `%s` at 0x%08X", f.size, finish, x86.text(last), last.addr)
  elseif last and not self:may_end_after(last.mn, last.addr, last.mn == "call" and x86.branch_target(last) or nil, finish) then
    problem("its size 0x%X ends after `%s` at 0x%08X, which code does not stop after", f.size, x86.text(last), last.addr)
  end
end

function Verifier:check_convention(f, problems)
  local finding = self.reader:check({
    address = f.at, extent = f.size, conv = f.conv, dwords = load.dwords(f.params), regs = f.regs,
    witnesses = f.witness, label = fmt("0x%08X", f.at),
  }, self.options.max_callers or 8)
  for _, p in ipairs(finding.problems) do problems[#problems + 1] = p end
  -- A declared answer nobody reads is a function that answers nothing.
  local ret = f.ret
  if ret ~= "void" and not ret:find("float") and not ret:find("double") then
    local callers = self.decoder:callers(f.at)
    if #callers > 0 then
      local dead = true
      for _, at in ipairs(callers) do
        if self.reader:site_uses_eax(at) ~= "dead" then dead = false; break end
      end
      if dead then self:warn(f._where, fmt("declared to answer %s, but no caller of 0x%08X reads EAX after it", ret, f.at)) end
    end
  end
  if self.options.verbose then
    self.notes = self.notes or {}
    self.notes[#self.notes + 1] = fmt("%s: %s; %s", f._where, conventions.observed(finding.callee, finding.convention),
      table.concat(finding.notes, "; "))
  end
end

local function data_section(image, address)
  local s = image:holding(address)
  return s and s ~= image.text and s or nil, s
end

function Verifier:check_globals()
  local seen = {}
  for _, g in ipairs(self.model.globals) do
    local problems = {}
    if seen[g.at] then problems[#problems + 1] = fmt("0x%08X is also %s", g.at, seen[g.at]) end
    seen[g.at] = g._where
    local s, any = data_section(self.image, g.at)
    if not any then
      problems[#problems + 1] = fmt("0x%08X is in no section", g.at)
    elseif not s then
      problems[#problems + 1] = fmt("0x%08X is in .text, not in a data section", g.at)
    elseif not (self.pointers.any[g.at] or self.pointers.data[g.at]) then
      -- An array read through a computed address, or a constant the compiler folded, is
      -- addressed by nothing; the address is still the static's.
      self:warn(g._where, fmt("nothing in Wow.exe addresses 0x%08X directly", g.at))
    end
    self:record("globals", g._where, problems)
  end
end

function Verifier:function_named(address) return self.functions_at[address] end

function Verifier:check_vtables()
  for _, v in ipairs(self.model.vtables) do
    local problems = {}
    local function problem(...) problems[#problems + 1] = fmt(...) end
    local s = data_section(self.image, v.at)
    if not s then problem("0x%08X is not in a data section", v.at) end
    for _, slot in ipairs(v.slots) do
      local index, name, address = slot[1], slot[2], slot[3]
      local held = self.image:u32(v.at + 4 * index)
      if held ~= address then
        problem("slot %d (%s) holds 0x%08X, not 0x%08X", index, name, held or 0, address)
      else
        local f = self:function_named(address)
        if f then
          if f.conv and f.conv ~= "thiscall" then problem("slot %d (%s): 0x%08X is declared %s, but a vtable calls it thiscall", index, name, address, f.conv) end
          if slot.params then problem("slot %d (%s) declares a signature, but 0x%08X has its own entry", index, name, address) end
        elseif slot.params then
          -- A stub without an entry: its body is `ret n`, popping what the parameters fill.
          local pops = 4 * (load.dwords(slot.params) - 1)
          local b = self:byte(address)
          local got = (b == 0xC3) and 0 or (b == 0xC2 and (self:byte(address + 1) + 256 * self:byte(address + 2))) or nil
          if got ~= pops then
            local insns = self.decoder:disasm(address, address + 0x40)
            local first_ret
            for _, i in ipairs(insns) do if i.mn == "ret" then first_ret = i; break end end
            local n = first_ret and (x86.int(first_ret.ops) or 0)
            if n ~= pops then
              problem("slot %d (%s): 0x%08X pops %s, its parameters fill %d", index, name, address, tostring(n or got), pops)
            end
          end
        else
          problem("slot %d (%s): 0x%08X is neither a function entry nor declared with its parameters", index, name, address)
        end
      end
    end
    if v.factory then
      local f = self:function_named(v.factory)
      if not f then
        problem("its factory 0x%08X is not a function entry", v.factory)
      elseif f.size then
        -- The factory builds the object: it, or a function it calls, stores the vtable.
        local found = false
        local function stores(start, size)
          for o = start, start + size - 4 do
            if self.image:u32(o) == v.at then return true end
          end
          return false
        end
        found = stores(f.at, f.size)
        if not found then
          local ok, insns = pcall(self.decoder.disasm, self.decoder, f.at, f.at + f.size)
          for _, i in ipairs(ok and insns or {}) do
            local t = (i.mn == "call" or i.mn == "jmp") and x86.branch_target(i)
            local callee = t and self:function_named(t)
            if callee and callee.size and stores(callee.at, callee.size) then found = true; break end
          end
        end
        if not found then problem("its factory 0x%08X never stores 0x%08X, directly or through a function it calls", v.factory, v.at) end
      end
    end
    self:record("vtables", v._where, problems)
  end
end

local PRIMITIVE = { u8 = 1, i8 = 1, u16 = 2, i16 = 2, u32 = 4, i32 = 4, f32 = 4, ptr = 4, vfptr = 4, u64 = 8, i64 = 8, f64 = 8 }

-- The size a field's type implies, when the atlas can tell: a primitive, an embedded struct of
-- the atlas, or an array of either.
function Verifier:type_size(t)
  local base, count = t:match("^(.-)%[(%d+)%]$")
  if not base then base, count = t, 1 end
  count = tonumber(count)
  if PRIMITIVE[base] then return PRIMITIVE[base] * count end
  local rec = base:match("^rec:(.+)$")
  if rec then
    local s = self.structs_by_name[rec]
    if s then return s.size * count end
  end
  return nil
end

function Verifier:check_structs()
  for _, s in ipairs(self.model.structs) do
    local problems = {}
    local function problem(...) problems[#problems + 1] = fmt(...) end
    if not s.size or s.size <= 0 then problem("its size is not positive") end
    local last_off, last_end, last_name = -1, 0, nil
    local names = {}
    local unit = nil -- the bit fields sharing the storage unit before this field: off, size, taken bits
    for _, f in ipairs(s.fields or {}) do
      if names[f.name] then problem("two fields named %s", f.name) end
      names[f.name] = true
      if f.off < last_off then problem("%s at 0x%X comes after %s at 0x%X", f.name, f.off, last_name, last_off) end
      if f.off >= s.size then problem("%s at 0x%X is past its size 0x%X", f.name, f.off, s.size) end
      local shares = false
      if f.bits then
        local first, count = f.bits[1], f.bits[2]
        local width = f.size and f.size * 8 or 0
        if not (f.size and f.type and PRIMITIVE[f.type] and f.type:match("^[ui]%d+$")) then
          problem("%s has bits but is not an integer field with its size", f.name)
        elseif type(first) ~= "number" or type(count) ~= "number" or first < 0 or count < 1 or first + count > width then
          problem("%s: bits { %s, %s } do not fit its %d bits", f.name, tostring(first), tostring(count), width)
        else
          local mask = (2 ^ count - 1) * 2 ^ first
          if unit and unit.off == f.off and unit.size == f.size then
            shares = true
            if bit.band(unit.taken, mask) ~= 0 then problem("%s's bits overlap another field's in the same 0x%X bytes", f.name, f.size) end
            unit.taken = bit.bor(unit.taken, mask)
          else
            unit = { off = f.off, size = f.size, taken = mask }
          end
        end
      else
        unit = nil
      end
      if f.size then
        if f.off + f.size > s.size then problem("%s (0x%X bytes at 0x%X) runs past its size 0x%X", f.name, f.size, f.off, s.size) end
        if f.off < last_end and not shares and not f.name:find("[%.%[]") then
          problem("%s at 0x%X overlaps the field before it, which ends at 0x%X", f.name, f.off, last_end)
        end
        if f.type then
          local implied = self:type_size(f.type)
          if implied and implied ~= f.size then problem("%s is a %s, 0x%X bytes, but its size is 0x%X", f.name, f.type, implied, f.size) end
          local rec = f.type:match("^rec:([^%[]+)")
          if rec and not self.structs_by_name[rec] then problem("%s embeds %s, which has no struct entry", f.name, rec) end
        end
        if not f.name:find("[%.%[]") then last_end = math.max(last_end, f.off + f.size) end
      end
      last_off, last_name = f.off, f.name
      if f.witness then
        local fn = self:function_named(f.witness)
        local size = fn and fn.size or 0x400
        local ok, insns = pcall(self.decoder.disasm, self.decoder, f.witness, f.witness + size)
        local hit = false
        if ok then
          local want = fmt("+ 0x%x]", f.off)
          for _, i in ipairs(insns) do
            if f.off == 0 then
              if i.ops:find("%[e[a-z][a-z]%]") then hit = true; break end
            elseif i.ops:find(want, 1, true) then hit = true; break end
          end
        end
        if not hit then problem("no instruction of 0x%08X addresses %s at +0x%X", f.witness, f.name, f.off) end
        if ok and f.bits and f.size then
          local width = 2 ^ f.bits[2] - 1
          local placed = width * 2 ^ f.bits[1]
          local all = 2 ^ (f.size * 8) - 1
          local masked = false
          for _, i in ipairs(insns) do
            local imm = i.mn == "and" and i.ops:match(", (0x%x+)$")
            imm = imm and tonumber(imm) or (i.mn == "and" and tonumber(i.ops:match(", (%d+)$") or "")) or nil
            if imm and (imm == width or imm == placed or imm == all - placed) then masked = true; break end
          end
          if not masked then problem("no `and` of 0x%08X masks %s's %d bits", f.witness, f.name, f.bits[2]) end
        end
      end
    end
    self:record("structs", s._where, problems)
  end
end

function Verifier:check_inlined()
  for _, e in ipairs(self.model.inlined) do
    local problems = {}
    for _, at in ipairs(e.into) do
      if not self:function_named(at) then problems[#problems + 1] = fmt("0x%08X, which it is inlined into, is not a function entry", at) end
    end
    self:record("inlined", e._where, problems)
  end
end

function Verifier:check_call_sites()
  for _, c in ipairs(self.model.call_sites) do
    local problems = {}
    local function problem(...) problems[#problems + 1] = fmt(...) end
    local caller = self:function_named(c.caller)
    if not caller then problem("its caller 0x%08X is not a function entry", c.caller)
    elseif not caller.size or c.at < caller.at or c.at >= caller.at + caller.size then
      problem("0x%08X is outside its caller 0x%08X", c.at, c.caller)
    else
      local insns = self.decoder:disasm(caller.at, caller.at + caller.size)
      local insn
      for _, i in ipairs(insns) do if i.addr == c.at then insn = i; break end end
      if not insn or insn.mn ~= "call" or insn.size ~= 5 or x86.branch_target(insn) ~= c.callee then
        problem("0x%08X is not a five-byte call to 0x%08X (%s)", c.at, c.callee, insn and x86.text(insn) or "no instruction starts there")
      end
    end
    if not self:function_named(c.callee) then problem("its callee 0x%08X is not a function entry", c.callee) end
    self:record("call_sites", c._where, problems)
  end
end

function Verifier:check_sites()
  local seen = {}
  for _, e in ipairs(self.model.sites) do
    local problems = {}
    local function problem(...) problems[#problems + 1] = fmt(...) end
    if seen[e.at] then problem("0x%08X is also %s", e.at, seen[e.at]) end
    seen[e.at] = e._where
    local f = self:function_named(e.fn)
    if not f then problem("its function 0x%08X is not a function entry", e.fn)
    elseif not f.size or e.at <= f.at or e.at >= f.at + f.size then
      problem("0x%08X is not inside its function 0x%08X", e.at, e.fn)
    end
    local want = {}
    for hex in tostring(e.bytes):gmatch("%x%x") do want[#want + 1] = tonumber(hex, 16) end
    if #want == 0 then problem("`bytes` names no byte") end
    local got = {}
    for i = 1, #want do got[i] = string.format("%02X", self.image:u8(e.at + i - 1) or 0) end
    for i, b in ipairs(want) do
      if self.image:u8(e.at + i - 1) ~= b then
        problem("the bytes at 0x%08X are %s, not %s", e.at, table.concat(got, " "), e.bytes)
        break
      end
    end
    self:record("sites", e._where, problems)
  end
end

local function le32(v)
  return string.char(v % 256, math.floor(v / 256) % 256, math.floor(v / 65536) % 256, math.floor(v / 16777216) % 256)
end

function Verifier:check_client_dbs()
  local text = self.text
  for _, db in ipairs(self.model.client_dbs) do
    local problems = {}
    local function problem(...) problems[#problems + 1] = fmt(...) end
    local g = self.globals_by_name[db.global]
    if not g then
      problem("its global %s is not a global entry", db.global)
    elseif not self.pointers.mov_ecx[g.at] then
      problem("no `mov ecx, 0x%08X` loads %s", g.at, db.global)
    end
    local string_at = self.pointers.strings[db.file]
    local getter = string_at and self.pointers.getters[string_at]
    if not string_at then
      problem("Wow.exe holds no string %q", db.file)
    elseif not getter then
      problem("no function answers %q (mov eax, 0x%08X; ret)", db.file, string_at)
    else
      -- The record's Load calls its GetFilename and compares the file's row size with its own.
      local imm = db.row_size < 128 and ("\131\248" .. string.char(db.row_size)) or ("\61" .. le32(db.row_size))
      local ok = false
      for _, call in ipairs(self.decoder:callers(getter)) do
        local s, e = self.map.containing(call)
        if s then
          local hits = self.image:find_all({ bytes = text.bytes + (s - text.va), size = e, va = s }, imm)
          if #hits > 0 then ok = true; break end
        end
      end
      if not ok then problem("no function calling %q's getter at 0x%08X compares a row size of %d", db.file, getter, db.row_size) end
    end
    self:record("client_dbs", db._where, problems)
  end
end

local VALUE_TYPES = { u32 = { 1 }, i32 = { 1 }, u16x2 = { 2 }, i16x2 = { 2 }, f32 = { 3 }, guid = { 4 }, u64 = { 4 }, bytes = { 5, 6 } }

function Verifier:check_update_fields()
  for _, holder in ipairs(self.model.update_fields) do
    local u, file = holder.value, holder.file
    local kinds = {}
    for i, k in ipairs(u.kinds) do kinds[k.kind] = k; k.position = i end
    -- The dword counts: s_objDwordCount holds each kind's finish, in kind order.
    local problems = {}
    for i, k in ipairs(u.kinds) do
      local held = self.image:u32(u.counts.at + 4 * (i - 1))
      if held ~= k.finish then problems[#problems + 1] = fmt("%s[%d] holds 0x%X, %s finishes at 0x%X", u.counts.name, i - 1, held or 0, k.kind, k.finish) end
      local parent = k.parent and kinds[k.parent]
      if k.parent and not parent then problems[#problems + 1] = fmt("%s's parent %s is not a kind", k.kind, k.parent) end
      if (parent and parent.finish or 0) ~= k.first then
        problems[#problems + 1] = fmt("%s starts at 0x%X, its parent finishes at 0x%X", k.kind, k.first, parent and parent.finish or 0)
      end
    end
    self:record("update_fields", file .. ": dword counts", problems)
    -- Each field: its descriptor record { name, offset in the kind, count, type, flags }.
    local next_index = {}
    for _, f in ipairs(u.fields) do
      local p = {}
      local k = kinds[f.kind]
      if not k then
        p[1] = fmt("%s is not a kind", f.kind)
      else
        local n = next_index[f.kind] or 0
        next_index[f.kind] = n + 1
        local at = k.descriptors + 20 * n
        local name = self.image:cstring(self.image:u32(at) or 0, 128)
        local off, count, kind_type, flags = self.image:u32(at + 4), self.image:u32(at + 8), self.image:u32(at + 12), self.image:u32(at + 16)
        if name ~= f.name then p[#p + 1] = fmt("%s's descriptor %d at 0x%08X names %s", k.name, n, at, tostring(name)) end
        if (off or -1) + k.first ~= f.index then p[#p + 1] = fmt("descriptor at 0x%08X: index 0x%X, the entry 0x%X", at, (off or 0) + k.first, f.index) end
        if count ~= f.size then p[#p + 1] = fmt("descriptor at 0x%08X: %d dwords, the entry %d", at, count or -1, f.size) end
        if kind_type ~= f.type then p[#p + 1] = fmt("descriptor at 0x%08X: type %d, the entry %d", at, kind_type or -1, f.type) end
        if flags ~= f.flags then p[#p + 1] = fmt("descriptor at 0x%08X: flags 0x%X, the entry 0x%X", at, flags or 0, f.flags) end
        local types = VALUE_TYPES[f.value]
        local fits = false
        for _, t in ipairs(types or {}) do if t == f.type then fits = true end end
        if not fits then p[#p + 1] = fmt("a %s value cannot be held by a field of descriptor type %d", tostring(f.value), f.type) end
        if f.index < k.first or f.index + f.size > k.finish then p[#p + 1] = fmt("dwords 0x%X+%d are outside %s [0x%X, 0x%X)", f.index, f.size, f.kind, k.first, k.finish) end
      end
      self:record("update_fields", fmt("%s: %s", file, f.name), p)
    end
    -- The watch ranges: the dwords the mirror lists name, each list ending at the first value
    -- that reaches past the block it covers.
    local declared = {}
    for _, w in ipairs(u.watch) do
      local key = w.kind .. "/" .. w.scope
      declared[key] = declared[key] or {}
      table.insert(declared[key], fmt("0x%X-0x%X", w.first, w.finish))
    end
    for _, k in ipairs(u.kinds) do
      for _, mirror in ipairs(k.mirrors or {}) do
        local p = {}
        local limit = (mirror.scope == "any" and k.others_finish or k.finish) - k.first
        local values, n = {}, 0
        while n < 4096 do
          local v = self.image:u32(mirror.at + 4 * n)
          n = n + 1
          if not v or v >= limit then break end
          values[v] = true
        end
        if n ~= mirror.count then p[#p + 1] = fmt("%s at 0x%08X ends after %d dword(s), the entry says %d", mirror.name, mirror.at, n, mirror.count) end
        local sorted = {}
        for v in pairs(values) do sorted[#sorted + 1] = v end
        table.sort(sorted)
        local runs, got = {}, {}
        for _, v in ipairs(sorted) do
          local d = k.first + v
          if #runs > 0 and runs[#runs][2] == d then runs[#runs][2] = d + 1 else runs[#runs + 1] = { d, d + 1 } end
        end
        for _, r in ipairs(runs) do got[#got + 1] = fmt("0x%X-0x%X", r[1], r[2]) end
        local want = declared[k.kind .. "/" .. mirror.scope] or {}
        if table.concat(got, ",") ~= table.concat(want, ",") then
          p[#p + 1] = fmt("%s gives the watch ranges %s, the entries %s", mirror.name, table.concat(got, ","), table.concat(want, ","))
        end
        declared[k.kind .. "/" .. mirror.scope] = nil
        self:record("update_fields", fmt("%s: %s", file, mirror.name), p)
      end
    end
    for key in pairs(declared) do
      self:record("update_fields", file .. ": watch " .. key, { "watch ranges with no mirror list to read them from" })
    end
  end
end

function Verifier:run()
  self.pointers = pointer_index(self.image)
  self.functions_at = {}
  for _, f in ipairs(self.model.functions) do self.functions_at[f.at] = self.functions_at[f.at] or f end
  self.structs_by_name = {}
  for _, s in ipairs(self.model.structs) do self.structs_by_name[s.name] = s end
  self.globals_by_name = {}
  for _, g in ipairs(self.model.globals) do
    self.globals_by_name[g.name] = g
    for _, a in ipairs(g.aka or {}) do self.globals_by_name[a] = self.globals_by_name[a] or g end
  end
  local only = self.options.only
  local steps = {
    { "functions", self.check_functions }, { "globals", self.check_globals }, { "vtables", self.check_vtables },
    { "structs", self.check_structs }, { "inlined", self.check_inlined }, { "call_sites", self.check_call_sites },
    { "sites", self.check_sites },
    { "client_dbs", self.check_client_dbs }, { "update_fields", self.check_update_fields },
  }
  for _, step in ipairs(steps) do
    if not only or only[step[1]] then step[2](self) end
  end
  return self
end

return M
