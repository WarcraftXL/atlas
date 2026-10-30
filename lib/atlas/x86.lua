-- SPDX-License-Identifier: MIT
-- Copyright (c) 2026 WarcraftXL
--
-- Instructions of Wow.exe: llvm-objdump decodes them, a scan of .text finds the direct calls and
-- jumps. An instruction is { addr, size, mn, ops }: the mnemonic and the operands in lower case,
-- a branch target's `<symbol>` dropped, a scaled index written `reg*N`.

local M = {}

local PREFIXES = {
  lock = true, rep = true, repe = true, repz = true, repne = true, repnz = true, data16 = true,
  addr32 = true, cs = true, ds = true, es = true, fs = true, gs = true, ss = true, notrack = true,
  bnd = true, xacquire = true, xrelease = true,
}

local function trim(s) return (s:gsub("^%s+", ""):gsub("%s+$", "")) end
M.trim = trim

-- The operands of an instruction, split at its commas.
function M.operands(insn)
  if insn._operands then return insn._operands end
  local out = {}
  if insn.ops:find("%S") then
    for part in (insn.ops .. ","):gmatch("([^,]*),") do out[#out + 1] = trim(part) end
  end
  insn._operands = out
  return out
end

function M.text(insn) return trim(insn.mn .. " " .. insn.ops) end

-- A number written 0x.., -0x.. or in decimal, or nil.
function M.int(s)
  s = trim(s or "")
  local neg, body = s:match("^(%-?)(.*)$")
  local v
  if body:match("^0x%x+$") then v = tonumber(body:sub(3), 16)
  elseif body:match("^%d+$") then v = tonumber(body, 10) end
  if not v then return nil end
  return neg == "-" and -v or v
end

function M.is_immediate(s) return M.int(s) ~= nil end

-- The instructions of an `llvm-objdump -d --x86-asm-syntax=intel` listing, in address order. A
-- prefix printed on a line of its own (`lock`) is folded into the instruction it prefixes, and a
-- prefix printed before the mnemonic (`rep stosd`) is dropped. A line holding only bytes continues
-- the instruction above it. An encoding objdump cannot decode reads as `(bad)`.
function M.parse_objdump(text)
  local out, pending = {}, nil
  for line in text:gmatch("[^\n]*") do
    line = line:gsub("\r$", "")
    local addr_s, rest = line:match("^%s*(%x+):%s(.*)$")
    if addr_s then
      local addr = tonumber(addr_s, 16)
      -- The encoding: hex byte pairs, then a tab and the instruction.
      local bytes, insn = rest:match("^([%x ]-)%s*\t(.*)$")
      if not bytes then bytes, insn = rest, "" end
      local size = 0
      for _ in bytes:gmatch("%x%x") do size = size + 1 end
      if size > 0 and bytes:match("^[%x ]*$") then
        insn = trim(insn or "")
        if insn == "" then
          local last = out[#out]
          if last and last.addr + last.size == addr then last.size = last.size + size end
        else
          local mn, ops
          if insn:sub(1, 9) == "<unknown>" then
            mn, ops = "(bad)", ""
          else
            mn, ops = insn:match("^(%S+)%s*(.*)$")
            mn, ops = mn:lower(), trim(ops)
            while PREFIXES[mn] and ops ~= "" do
              local head, tail = ops:gsub("\t", " "):match("^(%S+)%s*(.*)$")
              mn, ops = head:lower(), trim(tail)
            end
          end
          if PREFIXES[mn] then
            if pending == nil then pending = { addr, size } else pending[2] = pending[2] + size end
          else
            ops = ops:gsub("%s*<[^<>]*>$", ""):lower()
            ops = ops:gsub("%f[%w](%d+)%*(e?[a-z][a-z])%f[%W]", "%2*%1")
            ops = ops:gsub("%s+", " ")
            if pending and pending[1] + pending[2] == addr then
              addr, size = pending[1], pending[2] + size
            end
            pending = nil
            out[#out + 1] = { addr = addr, size = size, mn = mn, ops = ops }
          end
        end
      end
    end
  end
  return out
end

-- The address a direct call or jump goes to, or nil for an indirect one.
function M.branch_target(insn)
  local hex = insn.ops:match("^%s*0x(%x+)%s*$") or insn.ops:match("^%s*0x(%x+)%s")
    or insn.ops:match("^%s*(%x+)%s*$")
  if hex and #hex <= 8 then return tonumber(hex, 16) end
  return nil
end

-- The instructions up to the first switch table the function's own code points into. A
-- `jmp dword ptr [reg*4 + 0x...]` is followed by its table, and a linear decode turns those
-- addresses into plausible instructions that read registers the function never takes.
function M.trim_tables(insns, start, finish)
  local limit = finish
  for _, insn in ipairs(insns) do
    if insn.addr >= limit then break end
    if insn.mn == "jmp" or insn.ops:find("*", 1, true) then
      for inner in insn.ops:gmatch("%[([^%]]*)%]") do
        for hex in inner:gmatch("0x(%x+)") do
          if #hex >= 6 and #hex <= 8 then
            local target = tonumber(hex, 16)
            if start < target and target < limit then limit = target end
          end
        end
      end
    end
  end
  local out = {}
  for _, insn in ipairs(insns) do
    if insn.addr < limit then out[#out + 1] = insn end
  end
  return out
end

-- The decoder: Wow.exe's code read by llvm-objdump, and the direct references found in its bytes.
local Decoder = {}
Decoder.__index = Decoder

function M.find_objdump(explicit)
  if explicit then return explicit end
  local names = { "llvm-objdump" }
  for v = 30, 14, -1 do names[#names + 1] = "llvm-objdump-" .. v end
  for _, name in ipairs(names) do
    local p = io.popen("command -v " .. name .. " 2>/dev/null")
    local found = p:read("*l")
    p:close()
    if found and found ~= "" then return found end
  end
  return nil
end

function M.decoder(image, objdump)
  return setmetatable({ image = image, text = image.text, objdump = objdump, runs = 0, cache = {} }, Decoder)
end

local function shell_quote(s) return "'" .. tostring(s):gsub("'", "'\\''") .. "'" end

-- Every instruction from `start` up to `finish`, decoded linearly from `start`. A linear decode
-- trusts wherever it is pointed: `start` must be a function entry or a call target.
function Decoder:disasm(start, finish)
  local key = start .. ":" .. finish
  local hit = self.cache[key]
  if hit then return hit end
  local text = self.text
  if start < text.va or start >= text.va + text.size then
    error({ unusable = string.format("0x%08X is outside Wow.exe's code (.text, 0x%08X-0x%08X)",
      start, text.va, text.va + text.size) })
  end
  -- objdump decodes the instruction that straddles --stop-address whole; asking a little further
  -- and keeping what starts before `finish` gives the same list either way.
  local stop = math.min(finish + 16, text.va + text.size)
  local command = string.format("%s -d --x86-asm-syntax=intel --print-imm-hex --section=.text "
    .. "--start-address=0x%x --stop-address=0x%x %s 2>&1", shell_quote(self.objdump), start, stop,
    shell_quote(self.image.path))
  local p = io.popen(command)
  local out = p:read("*a")
  p:close()
  self.runs = self.runs + 1
  local insns = {}
  for _, insn in ipairs(M.parse_objdump(out)) do
    if insn.addr >= start and insn.addr < finish then insns[#insns + 1] = insn end
  end
  if #insns == 0 and finish > start then
    error({ unusable = string.format("%s decoded nothing at 0x%08X: %s", self.objdump, start, out:sub(1, 300)) })
  end
  self.cache[key] = insns
  return insns
end

-- Every `call rel32` (E8) and `jmp rel32` (E9) in .text, by target: { calls = {target -> {from}},
-- jumps = {target -> {from}} }. The scan reads bytes, not instructions: an E8 inside another
-- instruction's encoding is listed too, so a caller is decoded from its entry before it is read.
function Decoder:references()
  if self._refs then return self._refs end
  local calls, jumps = {}, {}
  local text = self.text
  local p, base, last = text.bytes, text.va, text.size - 5
  for o = 0, last do
    local b = p[o]
    if b == 0xE8 or b == 0xE9 then
      local rel = p[o + 1] + p[o + 2] * 256 + p[o + 3] * 65536 + p[o + 4] * 16777216
      if rel >= 0x80000000 then rel = rel - 0x100000000 end
      local target = base + o + 5 + rel
      if target >= base and target < base + text.size then
        local into = (b == 0xE8) and calls or jumps
        local list = into[target]
        if not list then list = {}; into[target] = list end
        list[#list + 1] = base + o
      end
    end
  end
  self._refs = { calls = calls, jumps = jumps }
  return self._refs
end

-- The instructions after which a function's code may stop.
local ENDS = { ret = true, retn = true, jmp = true }
M.ENDS = ENDS

-- Which bytes of .text start an instruction, from one linear decode of the whole section: a
-- uint8_t per byte, 1 where an instruction starts, 2 where it is one a function may end with,
-- 3 where it is a call. A linear decode can run out of step inside
-- data (a switch table); it falls back in step at the padding between functions, so a function
-- whose first byte is marked was decoded from its start, exactly as a decode from there would be.
function Decoder:boundaries()
  if self._starts then return self._starts end
  local ffi = require("ffi")
  local text = self.text
  local marks = ffi.new("uint8_t[?]", text.size + 1)
  local command = string.format("%s -d --no-show-raw-insn --x86-asm-syntax=intel --section=.text %s 2>&1",
    shell_quote(self.objdump), shell_quote(self.image.path))
  local p = io.popen(command)
  local base, size = text.va, text.size
  for line in p:lines() do
    local hex, mn = line:match("^%s*(%x+):%s*(%S*)")
    if hex then
      local o = tonumber(hex, 16) - base
      if o >= 0 and o < size then marks[o] = ENDS[mn] and 2 or (mn == "call" and 3) or 1 end
    end
  end
  p:close()
  marks[size] = 1
  self.runs = self.runs + 1
  self._starts = marks
  return marks
end

function Decoder:callers(address)
  return self:references().calls[address] or {}
end

return M
