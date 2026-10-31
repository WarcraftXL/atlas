-- SPDX-License-Identifier: MIT
-- Copyright (c) 2026 WarcraftXL
--
-- How a function of Wow.exe is called, read from its own instructions and from its callers'.
--
-- The callee says which registers it reads before writing them (ECX alone: thiscall; others:
-- the compiler's own register convention), which stack dwords it reaches, and what its `ret`
-- pops (nothing: cdecl; something: stdcall or thiscall). A caller says how many dwords it pushes
-- before the call and how many bytes it takes back after it. A declared signature is held to both.

local x86 = require("atlas.x86")

local M = {}

local operands, branch_target, int = x86.operands, x86.branch_target, x86.int

local PARENT = {
  al = "eax", ah = "eax", ax = "eax", bl = "ebx", bh = "ebx", bx = "ebx",
  cl = "ecx", ch = "ecx", cx = "ecx", dl = "edx", dh = "edx", dx = "edx",
  si = "esi", di = "edi", bp = "ebp", sp = "esp",
  eax = "eax", ebx = "ebx", ecx = "ecx", edx = "edx", esi = "esi", edi = "edi", ebp = "ebp", esp = "esp",
}
local WIDTH = {
  al = 8, ah = 8, bl = 8, bh = 8, cl = 8, ch = 8, dl = 8, dh = 8,
  ax = 16, bx = 16, cx = 16, dx = 16, si = 16, di = 16, bp = 16, sp = 16,
}

local function set(list)
  local s = {}
  for _, v in ipairs(list) do s[v] = true end
  return s
end

-- The mnemonics whose first operand is written and not read.
local WRITE_FIRST = set { "mov", "movzx", "movsx", "movabs", "lea", "pop", "xchg", "fnstsw", "fstsw" }
-- The mnemonics whose first operand is read and written both.
local READ_WRITE_FIRST = set { "add", "adc", "sub", "sbb", "and", "or", "xor", "shl", "shr", "sar", "rol",
  "ror", "rcl", "rcr", "inc", "dec", "neg", "not", "imul", "mul", "idiv", "div", "xadd", "bts", "btr", "btc",
  "shld", "shrd" }
local RETS = set { "ret", "retn", "retf" }

M.VOLATILE = { "eax", "ecx", "edx" }
local VOLATILE = set(M.VOLATILE)
local PRESERVED = set { "ebx", "esi", "edi" }

local function starts(s, prefix) return s:sub(1, #prefix) == prefix end

-- The 32-bit registers an operand names, and whether it reaches memory.
local function registers(operand)
  local found = {}
  for word in operand:gmatch("[%w_]+") do
    local r = PARENT[word]
    if r then found[r] = true end
  end
  return found, operand:find("[", 1, true) ~= nil
end
M.registers = registers

local function union(a, b) for k in pairs(b) do a[k] = true end return a end

-- Whether the instruction sets its first operand, a register, to a value that does not depend on
-- what the register held: `xor r, r`, `sub r, r`, `sbb r, r`, `and r, 0`, `or r, -1`, and the
-- three-operand `imul r, src, imm`.
local function writes_without_reading(insn, ops)
  if #ops < 2 or not PARENT[ops[1]] then return false end
  local mn = insn.mn
  if (mn == "xor" or mn == "sub" or mn == "sbb") and #ops == 2 and ops[1] == ops[2] then return true end
  if mn == "imul" and #ops == 3 then return true end
  if (mn == "and" or mn == "or") and #ops == 2 and int(ops[2]) then
    local w = WIDTH[ops[1]] or 32
    local mask = 2 ^ w - 1
    local value = int(ops[2]) % (2 ^ w)
    return value == ((mn == "and") and 0 or mask)
  end
  return false
end

-- Whether the dword a `push reg` at `position` pushes is only room for a value stored there
-- afterwards: MSVC passes a float argument as `push ecx` then `fstp dword ptr [esp]`.
local function fills_pushed_slot(insns, position)
  for i = position + 1, #insns do
    local insn = insns[i]
    local ops = operands(insn)
    local target = ops[1] and ops[1]:gsub(" ", "") or ""
    if (insn.mn == "fstp" or insn.mn == "fst" or insn.mn == "mov") and target:sub(-5) == "[esp]" then
      return true
    end
    if insn.mn == "push" or insn.mn == "pop" or insn.mn == "call" or insn.mn == "ret" or insn.mn == "retn"
        or insn.ops:find("esp", 1, true) or starts(insn.mn, "j") then
      return false
    end
  end
  return false
end

-- The registers the instruction at `position` reads and writes. A memory operand reads the
-- registers that address it whatever the mnemonic does with the value.
local function effects(insns, position, saved)
  local insn = insns[position]
  local ops = operands(insn)
  local first = ops[1] or ""
  local reads, writes = {}, {}
  local mn = insn.mn
  for index, operand in ipairs(ops) do
    local found, memory = registers(operand)
    if memory then union(reads, found)
    elseif index == 1 and WRITE_FIRST[mn] then union(writes, found)
    elseif index == 1 and READ_WRITE_FIRST[mn] then union(reads, found); union(writes, found)
    elseif index == 1 and starts(mn, "set") then union(writes, found)
    elseif index == 1 and starts(mn, "cmov") then union(reads, found); union(writes, found)
    else union(reads, found) end
  end
  if mn == "lea" and #ops > 1 then
    -- lea computes an address: its bracket registers are read, its first operand written.
    union(reads, (registers(ops[2])))
    union(writes, (registers(ops[1])))
    for r in pairs(writes) do reads[r] = nil end
  end
  if writes_without_reading(insn, ops) then
    reads = (#ops == 3) and (registers(ops[2])) or {}
    writes = (registers(ops[1]))
  end
  -- The one-operand multiply and divide work on EDX:EAX: the operand is only read, EAX (and EDX for a divide)
  -- read, both written; cdq reads EAX and writes EDX.
  if (mn == "mul" or mn == "imul" or mn == "div" or mn == "idiv") and #ops == 1 then
    reads, writes = (registers(first)), { eax = true, edx = true }
    reads.eax = true
    if mn == "div" or mn == "idiv" then reads.edx = true end
  elseif mn == "cdq" then
    reads, writes = { eax = true }, { edx = true }
  end
  if mn == "push" and saved[first] then reads[first] = nil end
  if mn == "push" and VOLATILE[first] and fills_pushed_slot(insns, position) then reads[first] = nil end
  return reads, writes
end

local function is_padding_mov(insn)
  if insn.mn == "nop" then return true end
  if insn.mn ~= "mov" then return false end
  local ops = operands(insn)
  return #ops == 2 and ops[1] == ops[2]
end

local TRACKED = { "eax", "ebx", "ecx", "edx", "esi", "edi" }

-- The registers read before they are written along some path through the function, from the
-- instruction at `start` (past the entry run), following its branches. A call writes the
-- volatile registers.
local function path_reads(insns, start, saved)
  local at = {}
  for i, insn in ipairs(insns) do at[insn.addr] = i end
  local unwritten, found = {}, {}
  local initial = {}
  for _, r in ipairs(TRACKED) do initial[r] = true end
  local todo = { { start, initial } }
  while #todo > 0 do
    local item = table.remove(todo)
    local position, state = item[1], item[2]
    while position <= #insns do
      local before = unwritten[position]
      if before then
        local new = false
        for r in pairs(state) do if not before[r] then new = true; break end end
        if not new then break end
        local merged = {}
        for r in pairs(state) do merged[r] = true end
        for r in pairs(before) do merged[r] = true end
        state = merged
      end
      unwritten[position] = state
      local insn = insns[position]
      if RETS[insn.mn] then break end
      if not is_padding_mov(insn) then
        local reads, writes = effects(insns, position, saved)
        for r in pairs(reads) do
          if state[r] and not found[r] then found[r] = insn.addr end
        end
        local next_state = {}
        for r in pairs(state) do
          if not writes[r] and not (insn.mn == "call" and VOLATILE[r]) then next_state[r] = true end
        end
        state = next_state
      end
      if starts(insn.mn, "j") then
        local target = branch_target(insn)
        if insn.mn == "jmp" then
          if not target or not at[target] then break end
          position = at[target]
          goto continue
        end
        if target and at[target] then todo[#todo + 1] = { at[target], state } end
      end
      position = position + 1
      ::continue::
    end
  end
  return found
end

-- MSVC's SEH frame entry: two pushed immediates and a call to a prolog that leaves EBP where
-- `push ebp; mov ebp, esp` would. `frame_prolog(target)` says whether a call target is such a prolog.
local function seh_entry(insns, frame_prolog)
  if not frame_prolog or #insns < 3 then return false end
  local a, b, c = insns[1], insns[2], insns[3]
  if a.mn ~= "push" or b.mn ~= "push" or c.mn ~= "call" then return false end
  if not int(a.ops) or not int(b.ops) then return false end
  local target = branch_target(c)
  return target ~= nil and frame_prolog(target)
end

-- What the function's own instructions say about how it was called.
function M.read_callee(insns, frame_prolog)
  local facts = { frame = false, reg_args = {}, reg_at = {}, slots = {}, rets = {}, notes = {} }
  if #insns == 0 then
    facts.notes[#facts.notes + 1] = "nothing decoded at the function's address"
    return M.finish(facts)
  end
  local entry_run = 0
  if seh_entry(insns, frame_prolog) then
    facts.frame, entry_run = true, 3
    facts.notes[#facts.notes + 1] = string.format("an SEH frame entry: the prolog at 0x%08X sets up EBP", branch_target(insns[3]))
  end
  -- A register this function pushes and later pops is one it is saving, not one it was handed.
  local saved = {}
  for _, insn in ipairs(insns) do
    if insn.mn == "pop" then
      for r in pairs((registers(insn.ops))) do if PRESERVED[r] then saved[r] = true end end
    end
  end
  local written, seen_call, esp, prologue = {}, false, 0, true
  for position, insn in ipairs(insns) do
    local ops = operands(insn)
    local first = ops[1] or ""
    local skip = position <= entry_run
    if prologue and not skip then
      -- The entry run: the frame, the saves, and MSVC's `push ecx` for four bytes of frame.
      if insn.mn == "push" and first == "ebp" and not facts.frame then esp = esp + 4; skip = true
      elseif insn.mn == "mov" and first == "ebp" and ops[2] == "esp" then facts.frame = true; skip = true
      elseif insn.mn == "push" and PRESERVED[first] then esp = esp + 4; skip = true
      elseif insn.mn == "push" and (first == "ecx" or first == "eax") and facts.frame then esp = esp + 4; skip = true
      elseif insn.mn == "sub" and first == "esp" and ops[2] and int(ops[2]) then esp = esp + int(ops[2]); skip = true
      else prologue = false end
    end
    if not skip then
      if insn.mn == "push" then esp = esp + 4
      elseif insn.mn == "pop" then esp = esp - 4
      elseif (insn.mn == "sub" or insn.mn == "add") and first == "esp" and ops[2] and int(ops[2]) then
        esp = esp + int(ops[2]) * ((insn.mn == "sub") and 1 or -1)
      end
      if RETS[insn.mn] then
        facts.rets[#facts.rets + 1] = { insn.addr, int(insn.ops) or 0 }
      elseif not is_padding_mov(insn) then
        if not facts.prologue_end then facts.prologue_end = position end
        local reads, writes = effects(insns, position, saved)
        local ordered = {}
        for r in pairs(reads) do ordered[#ordered + 1] = r end
        table.sort(ordered)
        for _, r in ipairs(ordered) do
          if not written[r] and r ~= "esp" and r ~= "ebp" and not (VOLATILE[r] and seen_call) then
            if not facts.reg_at[r] then
              facts.reg_args[#facts.reg_args + 1] = r
              facts.reg_at[r] = insn.addr
            end
          end
        end
        union(written, writes)
        -- Stack arguments: [ebp+N] once the frame is up; without one, [esp+N] measured against
        -- the entry stack pointer.
        for base, sign, value in insn.ops:gmatch("%f[%w](e[bs]p)%s*([%+%-])%s*([%w]+)") do
          local v = int(value)
          if v and sign == "+" then
            local entry
            if base == "ebp" and facts.frame then entry = v - 4
            elseif base == "esp" and not facts.frame then entry = v - esp end
            if entry and entry >= 4 and entry <= 4 * 64 then
              local index = math.floor((entry - 4) / 4)
              if not facts.slots[index] then facts.slots[index] = insn.addr end
              -- A double or a 64-bit integer read from the stack takes the next slot too.
              local wide = (insn.ops:find("qword ptr", 1, true) and 1) or (insn.ops:find("tbyte ptr", 1, true) and 2) or 0
              for k = 1, wide do
                if not facts.slots[index + k] then facts.slots[index + k] = insn.addr end
              end
            end
          end
        end
        if insn.mn == "call" then seen_call = true end
      end
    end
  end
  -- The straight-line read misses a register one branch writes before it returns while another
  -- reads it unwritten: the branches are followed too.
  local extra = path_reads(insns, facts.prologue_end or 1, saved)
  local late = {}
  for r, addr in pairs(extra) do late[#late + 1] = { r, addr } end
  table.sort(late, function(a, b) return a[2] < b[2] end)
  for _, item in ipairs(late) do
    local r, addr = item[1], item[2]
    if not facts.reg_at[r] then
      facts.reg_args[#facts.reg_args + 1] = r
      facts.reg_at[r] = addr
      facts.notes[#facts.notes + 1] = string.format("%s is read unwritten at 0x%08X on a branch the straight-line "
        .. "read passes after a write", r:upper(), addr)
    end
  end
  return M.finish(facts)
end

-- The derived answers: stack dwords reached, bytes popped, the convention the code implies.
function M.finish(facts)
  local widest = -1
  for i in pairs(facts.slots) do if i > widest then widest = i end end
  local popped = 0
  local amounts, distinct = {}, 0
  for _, r in ipairs(facts.rets) do
    if math.floor(r[2] / 4) > popped then popped = math.floor(r[2] / 4) end
    if not amounts[r[2]] then amounts[r[2]] = true; distinct = distinct + 1 end
  end
  facts.stack_dwords = math.max(widest + 1, popped)
  if #facts.rets > 0 and distinct == 1 then facts.cleans = facts.rets[1][2] end
  local regs = facts.reg_args
  if #regs > 0 and not (#regs == 1 and regs[1] == "ecx") then facts.convention = "regparm"
  elseif #regs == 1 then facts.convention = "thiscall"
  elseif facts.cleans == nil then
    -- A function that ends in a tail call has no `ret` to read. With nothing on the stack there
    -- is nothing to clean, and cdecl and stdcall are the same code.
    facts.convention = (facts.stack_dwords == 0) and "cdecl" or nil
  elseif facts.cleans > 0 then facts.convention = "stdcall"
  else facts.convention = "cdecl" end
  if #facts.rets == 0 and facts.stack_dwords > 0 then
    facts.unsettled = string.format("no `ret` was decoded inside its extent, so who cleans its %d stack dword(s) "
      .. "is undetermined", facts.stack_dwords)
  elseif #facts.rets == 0 then
    facts.notes[#facts.notes + 1] = "it ends without a `ret` (a tail call), but it takes nothing on the stack, so "
      .. "cdecl and stdcall are the same code here"
  elseif distinct > 1 then
    local parts = {}
    for _, r in ipairs(facts.rets) do parts[#parts + 1] = string.format("0x%08X pops %d", r[1], r[2]) end
    facts.notes[#facts.notes + 1] = "its returns pop different amounts (" .. table.concat(parts, ", ")
      .. "), so the cleanup is undetermined"
  end
  if not facts.frame and next(facts.slots) then
    facts.notes[#facts.notes + 1] = "it has no ebp frame; the stack slots were read through esp and may be off if "
      .. "a branch moved it"
  end
  return facts
end

-- --- the callers --------------------------------------------------------------------------------

local BOUNDARY = set { "call", "jmp", "ret", "retn", "leave", "int3" }

local function site(addr, pushes, cleanup, note, witness)
  return { addr = addr, pushes = pushes, cleanup = cleanup, note = note, witness = witness or false,
    through = {}, folded = 0 }
end

-- The dwords a call provably pushes and takes back, or nil when the two do not add up.
function M.takes(s)
  if s.note or not s.cleanup or not s.pushes then return nil end
  if s.cleanup - s.folded == 4 * s.pushes then return s.pushes end
  return nil
end

function M.describe_site(s)
  local kind = s.witness and "witness" or "caller"
  if s.note then return string.format("%s 0x%08X unread (%s)", kind, s.addr, s.note) end
  local parts = { string.format("%s 0x%08X pushes %d", kind, s.addr, s.pushes) }
  if #s.through > 0 then
    local t = {}
    for _, a in ipairs(s.through) do t[#t + 1] = string.format("0x%08X", a) end
    parts[#parts + 1] = " across the call(s) at " .. table.concat(t, ", ")
  end
  if s.cleanup and s.cleanup ~= 0 then
    parts[#parts + 1] = string.format(" and cleans %d", s.cleanup)
    if s.folded > 0 then parts[#parts + 1] = string.format(" (%d of them the call at 0x%08X's)", s.folded, s.folded_from) end
  else
    parts[#parts + 1] = " and cleans nothing"
  end
  return table.concat(parts)
end

-- The analysis over one binary and one map of functions: `functions` answers
-- containing(address) -> start, extent and extent_at(start) -> extent.
local Reader = {}
Reader.__index = Reader

function M.reader(decoder, functions)
  return setmetatable({ decoder = decoder, functions = functions, callee_cache = {} }, Reader)
end

function Reader:body(start, extent)
  return x86.trim_tables(self.decoder:disasm(start, start + extent), start, start + extent)
end

-- What the function starting at `address` says about itself, or nil when it is not mapped.
function Reader:callee_at(address)
  if self.callee_cache[address] ~= nil then return self.callee_cache[address] or nil end
  local extent = self.functions.extent_at(address)
  local facts = extent and M.read_callee(self:body(address, extent), self:frame_prolog()) or false
  self.callee_cache[address] = facts
  return facts or nil
end

-- A predicate for SEH frame prologs: code that pushes an immediate, then the thread's fs:[0] chain.
function Reader:frame_prolog()
  if self.prolog_test then return self.prolog_test end
  local known = {}
  self.prolog_test = function(target)
    if known[target] == nil then
      local ok, insns = pcall(self.decoder.disasm, self.decoder, target, target + 16)
      local a, b = ok and insns[1], ok and insns[2]
      known[target] = (a and b and a.mn == "push" and int(a.ops) ~= nil and b.mn == "push"
                       and b.ops:find("fs:", 1, true) ~= nil) and true or false
    end
    return known[target]
  end
  return self.prolog_test
end

function Reader:passes_registers_only(insn)
  local target = branch_target(insn)
  local facts = target and self:callee_at(target)
  return facts ~= nil and (facts.convention == "regparm" or facts.convention == "thiscall") and facts.stack_dwords == 0
end

-- One call site: the pushes before the call and the cleanup after it, or why neither. The
-- enclosing function is decoded from its entry, so every instruction before the call is the one
-- the processor sees. A witness may be an indirect call; its push count is read across a direct
-- call to a function that takes nothing on the stack, and a cleanup larger than its pushes is
-- accounted for when the call just before them is to a function its caller cleans for.
function Reader:read_site(target, call_addr, witness)
  local start, extent = self.functions.containing(call_addr)
  if not start then return site(call_addr, nil, nil, "no mapped function contains it", witness) end
  local insns = self:body(start, extent)
  local at
  for n, insn in ipairs(insns) do if insn.addr == call_addr then at = n; break end end
  if not at then
    return site(call_addr, nil, nil, string.format("decoding 0x%08X from 0x%08X does not land on it", call_addr, start), witness)
  end
  local insn = insns[at]
  if insn.mn == "jmp" then
    return site(call_addr, nil, nil, "a tail call: the frame is the caller's, so no cleanup follows it", witness)
  end
  if insn.mn ~= "call" then
    return site(call_addr, nil, nil, "the instruction there is `" .. x86.text(insn) .. "`", witness)
  end
  local direct = branch_target(insn)
  if direct and direct ~= target then
    return site(call_addr, nil, nil, "the call there goes to `" .. insn.ops .. "`, not the function", witness)
  end
  -- Cleanup: `add esp, N`, or the `pop ecx` the compiler writes for one or two dwords.
  local cleanup, step, popped = nil, at + 1, 0
  while step <= #insns and step <= at + 4 do
    local i = insns[step]
    local ops = operands(i)
    if i.mn == "add" and ops[1] == "esp" and ops[2] and int(ops[2]) then
      cleanup = popped + int(ops[2])
      break
    end
    if i.mn == "pop" and (i.ops == "ecx" or i.ops == "edx") and step == at + 1 + popped / 4 then
      popped = popped + 4
      cleanup = popped
      step = step + 1
    else
      if BOUNDARY[i.mn] or starts(i.mn, "j") or i.ops:find("esp", 1, true) then break end
      step = step + 1
    end
  end
  -- Pushes: counted backwards to the previous boundary.
  local pushes, bound, through = 0, nil, {}
  step = at - 1
  while step >= 1 and step >= at - 24 do
    local i = insns[step]
    local ops = operands(i)
    if i.mn == "push" then pushes = pushes + 1
    elseif witness and i.mn == "call" and self:passes_registers_only(i) then through[#through + 1] = i.addr
    elseif BOUNDARY[i.mn] or starts(i.mn, "j") or ((i.mn == "add" or i.mn == "sub") and ops[1] == "esp") then
      bound = i
      break
    end
    step = step - 1
  end
  local s = site(call_addr, pushes, cleanup, nil, witness)
  table.sort(through)
  s.through = through
  local excess = (cleanup or 0) - 4 * pushes
  if witness and excess > 0 and bound and bound.mn == "call" then
    local earlier = branch_target(bound)
    local facts = earlier and self:callee_at(earlier)
    if facts and facts.cleans == 0 and (facts.convention == "cdecl" or facts.convention == "regparm")
        and 4 * facts.stack_dwords == excess then
      s.folded, s.folded_from = excess, bound.addr
    end
  end
  return s
end

local function evidence(callee, sites)
  local parts = {}
  for _, r in ipairs(callee.reg_args) do parts[#parts + 1] = string.format("%s first read at 0x%08X", r:upper(), callee.reg_at[r]) end
  local idx = {}
  for i in pairs(callee.slots) do idx[#idx + 1] = i end
  table.sort(idx)
  if #idx > 0 then
    local a = {}
    for _, i in ipairs(idx) do a[#a + 1] = string.format("0x%08X", callee.slots[i]) end
    parts[#parts + 1] = "stack slots read at " .. table.concat(a, ", ")
  end
  for n = 1, math.min(2, #callee.rets) do
    parts[#parts + 1] = string.format("`ret %d` at 0x%08X", callee.rets[n][2], callee.rets[n][1])
  end
  for _, s in ipairs(sites) do parts[#parts + 1] = M.describe_site(s) end
  return (#parts > 0) and (" [" .. table.concat(parts, "; ") .. "]") or ""
end
M.evidence = evidence

function M.observed(callee, convention)
  if not callee then return "unreadable" end
  convention = convention or "undetermined"
  if convention == "regparm" then
    local regs = {}
    for _, r in ipairs(callee.reg_args) do regs[#regs + 1] = r:upper() end
    return string.format("regparm (%s) + %d stack dword(s)", table.concat(regs, ", "), callee.stack_dwords)
  elseif convention == "thiscall" then
    return string.format("thiscall (ECX) + %d stack dword(s)", callee.stack_dwords)
  end
  return string.format("%s, %d stack dword(s)", convention, callee.stack_dwords)
end

-- One declared signature against the binary. `decl` is { address, extent, conv, dwords, regs,
-- witnesses, label }; answers a finding { callee, convention, sites, witnesses, problems, notes }.
function Reader:check(decl, max_callers)
  local finding = { problems = {}, notes = {}, sites = {}, witnesses = {} }
  local label = decl.label
  local function problem(fmt, ...) finding.problems[#finding.problems + 1] = label .. ": " .. string.format(fmt, ...) end
  local function note(fmt, ...) finding.notes[#finding.notes + 1] = string.format(fmt, ...) end
  local address = decl.address
  local insns = self:body(address, decl.extent)
  local callee = M.read_callee(insns, self:frame_prolog())
  -- A member whose body ends in a jump to another member (a base class's, a shared one) without
  -- a `ret` of its own is read through to it: `this` and the stack pass on untouched.
  local last = insns[#insns]
  if decl.conv == "thiscall" and #callee.rets == 0 and last and last.mn == "jmp" then
    local through = branch_target(last)
    local extent = through and self.functions.extent_at(through)
    if extent then
      callee = M.read_callee(self:body(through, extent), self:frame_prolog())
      note("it jumps to 0x%08X, read in its place", through)
    end
  end
  finding.callee = callee
  for _, n in ipairs(callee.notes) do finding.notes[#finding.notes + 1] = n end

  -- Call sites, until one of them cleans the stack explicitly. MSVC folds the cleanup of a call
  -- into a later adjustment, so a site without one proves nothing and the next is tried.
  local callers = self.decoder:callers(address)
  for n = 1, math.min(#callers, max_callers or 8) do
    local s = self:read_site(address, callers[n], false)
    finding.sites[#finding.sites + 1] = s
    if s.cleanup and s.cleanup ~= 0 then break end
  end

  local conv = decl.conv
  local expected
  if conv == "thiscall" then expected = math.max(0, decl.dwords - 1)
  elseif conv == "fastcall" then expected = math.max(0, decl.dwords - 2)
  elseif conv == "regparm" then expected = decl.regs and (decl.dwords - #decl.regs) or nil
  else expected = decl.dwords end
  local observed = callee.convention
  -- The register conventions read as thiscall (ECX alone) or regparm (others) from the code.
  local declared_as = conv
  if conv == "fastcall" then declared_as = "regparm" end
  -- A member that never reads `this` is the same code as a stdcall function popping the same
  -- bytes (or, with nothing on the stack, as a cdecl one): its own code cannot tell them apart.
  if conv == "thiscall" and #callee.reg_args == 0 and (observed == "stdcall" or observed == "cdecl")
      and (callee.cleans or 0) == 4 * expected then
    note("it never reads ECX: a thiscall member that does not use `this` is stdcall-shaped code")
    observed = "thiscall"
  end

  -- A witness is a call site the entry declares, for a function reached only through a pointer
  -- or one whose own code does not say who cleans: it must push exactly the declared stack
  -- dwords and take them back.
  local proven = {}
  for _, at in ipairs(decl.witnesses or {}) do
    local s = self:read_site(address, at, true)
    finding.witnesses[#finding.witnesses + 1] = s
    if conv ~= "cdecl" then
      problem("a witness proves a call its caller cleans for, but the entry declares %s", conv)
    elseif s.note then
      problem("its witness at 0x%08X cannot be read: %s", at, s.note)
    elseif not M.takes(s) then
      problem("its witness does not add up: %s", M.describe_site(s))
    elseif M.takes(s) ~= expected then
      problem("the parameters fill %d stack dword(s), but its witness hands it %d: %s", expected, M.takes(s), M.describe_site(s))
    else
      proven[#proven + 1] = s
    end
  end
  if observed == nil and callee.unsettled and #proven > 0 then
    observed = "cdecl"
    note("its own code does not say who cleans; its witness at 0x%08X pushes %d and takes them back, so it is cdecl",
      proven[1].addr, proven[1].pushes)
  elseif callee.unsettled then
    finding.notes[#finding.notes + 1] = callee.unsettled
  end
  finding.convention = observed

  local all_sites = {}
  for _, s in ipairs(finding.sites) do all_sites[#all_sites + 1] = s end
  for _, s in ipairs(finding.witnesses) do all_sites[#all_sites + 1] = s end
  local cleaning = {}
  for _, s in ipairs(all_sites) do
    if s.cleanup and s.cleanup ~= 0 and not s.note then cleaning[#cleaning + 1] = s end
  end

  -- The convention. cdecl and stdcall part company only over who cleans; with no stack to clean
  -- they are the same machine code.
  if observed == nil then
    note("the binary does not settle the convention; the entry says %s", conv)
  elseif observed ~= declared_as then
    local same = callee.stack_dwords == 0 and (observed == "cdecl" or observed == "stdcall")
      and (declared_as == "cdecl" or declared_as == "stdcall")
    if not same then
      problem("declared %s, but 0x%08X is %s%s", conv, address, M.observed(callee, observed), evidence(callee, all_sites))
    end
  end

  -- The argument count. A cdecl function that never reads its trailing parameters is still
  -- handed them: what the callee reads is then a lower bound, and the count that decides is a
  -- caller's that pushes exactly the declared count and cleans exactly that many bytes.
  if expected and observed and callee.stack_dwords ~= expected then
    local unread
    for _, s in ipairs(cleaning) do
      if observed == "cdecl" and callee.stack_dwords < expected and M.takes(s) == expected then unread = s; break end
    end
    if unread then
      note("0x%08X reads %d of its %d stack parameter(s); its %s at 0x%08X pushes all %d and cleans them, so the "
        .. "declared count stands", address, callee.stack_dwords, expected, unread.witness and "witness" or "caller",
        unread.addr, expected)
    else
      problem("the parameters fill %d stack dword(s), but 0x%08X reads %d%s", expected, address, callee.stack_dwords,
        evidence(callee, all_sites))
    end
  end
  if declared_as == "regparm" and observed == "regparm" then
    local total = #callee.reg_args + callee.stack_dwords
    if total ~= decl.dwords then
      local regs = {}
      for _, r in ipairs(callee.reg_args) do regs[#regs + 1] = r:upper() end
      problem("declares %d parameter dword(s), but 0x%08X takes %d in registers (%s) and %d on the stack%s",
        decl.dwords, address, #callee.reg_args, table.concat(regs, ", "), callee.stack_dwords, evidence(callee, finding.sites))
    end
    if decl.regs then
      local want, got = {}, {}
      for _, r in ipairs(decl.regs) do want[r] = true end
      for _, r in ipairs(callee.reg_args) do got[r] = true end
      local same = true
      for r in pairs(want) do if not got[r] then same = false end end
      for r in pairs(got) do if not want[r] then same = false end end
      if not same then
        local regs = {}
        for _, r in ipairs(callee.reg_args) do regs[#regs + 1] = r:upper() end
        problem("declares its registers %s, but 0x%08X reads %s%s", table.concat(decl.regs, ", "):upper(), address,
          table.concat(regs, ", "), evidence(callee, finding.sites))
      end
    end
  end

  -- Who cleans.
  if #cleaning > 0 and (observed == "stdcall" or observed == "thiscall") and callee.stack_dwords > 0 then
    problem("0x%08X cleans its own %d byte(s), but its %s at 0x%08X cleans %d too", address, callee.cleans or 0,
      cleaning[1].witness and "witness" or "caller", cleaning[1].addr, cleaning[1].cleanup)
  end
  if #cleaning > 0 then
    if cleaning[1].cleanup < callee.stack_dwords * 4 then
      note("its %s at 0x%08X cleans %d byte(s) where the function reads %d", cleaning[1].witness and "witness" or "caller",
        cleaning[1].addr, cleaning[1].cleanup, callee.stack_dwords * 4)
    end
  elseif observed == "cdecl" and callee.stack_dwords > 0 and #finding.sites > 0 then
    note("no call site cleans the stack explicitly, so cdecl rests on the function's own `ret`")
  end
  if #finding.sites == 0 and #finding.witnesses == 0 then
    note("no call site: nothing calls 0x%08X directly, so only the function's own code was read", address)
  end
  return finding
end

-- --- whether a function answers anything --------------------------------------------------------

local EAX_PARTS = set { "eax", "ax", "al", "ah" }
local PURE_WRITES = set { "mov", "lea", "movzx", "movsx", "pop" }
for _, c in ipairs { "a", "ae", "b", "be", "c", "e", "g", "ge", "l", "le", "na", "nae", "nb", "nbe", "nc", "ne",
  "ng", "nge", "nl", "nle", "no", "np", "ns", "nz", "o", "p", "pe", "po", "s", "z" } do
  PURE_WRITES["set" .. c] = true
end

local function names_eax(op)
  for word in op:gmatch("[%w_]+") do if EAX_PARTS[word] then return true end end
  return false
end

-- What one instruction does with EAX: "reads", "writes" (without reading it first) or nil.
local function eax_after(insn)
  local ops = operands(insn)
  local mn = insn.mn
  if mn == "call" then
    for _, op in ipairs(ops) do if names_eax(op) then return "reads" end end
    return "writes"
  end
  if mn == "cdq" or mn == "cwde" or mn == "cbw" or mn == "stosd" or mn == "stosb" or mn == "stosw" then return "reads" end
  if PURE_WRITES[mn] and ops[1] and EAX_PARTS[ops[1]] then
    for n = 2, #ops do if names_eax(ops[n]) then return "reads" end end
    if ops[1] ~= "eax" then return "reads" end
    return "writes"
  end
  if (mn == "xor" or mn == "sub" or mn == "sbb") and #ops == 2 and ops[1] == "eax" and ops[2] == "eax" then return "writes" end
  for _, op in ipairs(ops) do if names_eax(op) then return "reads" end end
  return nil
end

-- Whether the code after a call reads EAX before writing it, on any path within the caller:
-- "reads", "dead" (every path writes it first, or calls again) or "unknown".
function Reader:site_uses_eax(call_addr, budget)
  budget = budget or 300
  local start, extent = self.functions.containing(call_addr)
  if not start then return "unknown" end
  local insns = self:body(start, extent)
  local at = {}
  for i, insn in ipairs(insns) do at[insn.addr] = i end
  if not at[call_addr] then return "unknown" end
  local pending, seen, steps, verdict = { at[call_addr] + 1 }, {}, 0, "dead"
  while #pending > 0 do
    local i = table.remove(pending)
    while true do
      if i > #insns or seen[i] then break end
      seen[i] = true
      steps = steps + 1
      if steps > budget then return "unknown" end
      local insn = insns[i]
      local effect = eax_after(insn)
      if effect == "reads" then return "reads" end
      if effect == "writes" then break end
      if insn.mn == "ret" or insn.mn == "retn" then verdict = "unknown"; break end
      if starts(insn.mn, "j") then
        local target = branch_target(insn)
        if not target or not at[target] then verdict = "unknown"; break end
        if insn.mn == "jmp" then i = at[target]; goto continue end
        pending[#pending + 1] = at[target]
      end
      i = i + 1
      ::continue::
    end
  end
  return verdict
end

return M
