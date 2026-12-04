#!/usr/bin/env luajit
-- SPDX-License-Identifier: MIT
-- Copyright (c) 2026 WarcraftXL
--
-- The verifier's self-test. A checker nobody has seen fail is not known to work: a stub program
-- of synthetic functions whose conventions are known because this file wrote their instructions,
-- each declared right and then wrong; the objdump parser on every line shape it reads; the shape
-- rules of the data; and, when $WXL_WOW_EXE names Wow.exe, entries of the real atlas broken on
-- purpose. `luajit tests/run.lua`; exits 1 on any failure.

local here = (arg and arg[0] or ""):match("^(.*)/[^/]*$") or "."
local root = here .. "/.."
package.path = root .. "/lib/?.lua;" .. package.path

local x86 = require("atlas.x86")
local conventions = require("atlas.conventions")
local load = require("atlas.load")

local passed, failed = 0, 0
local function report(label, ok, want, got)
  if ok then
    passed = passed + 1
  else
    failed = failed + 1
    print("FAIL " .. label)
    if want then print("  want: " .. tostring(want)) end
    if got then print("  got:  " .. tostring(got)) end
  end
end

-- --- the stub program ---------------------------------------------------------------------------

local function body(...) return { ... } end

local PROGRAM = {
  [0x00401000] = body({ 1, "push ebp" }, { 2, "mov ebp, esp" }, { 3, "mov eax, dword ptr [ebp + 8]" },
    { 3, "add eax, dword ptr [ebp + 0xc]" }, { 1, "pop ebp" }, { 1, "ret" }),                       -- cdecl of two
  [0x00401100] = body({ 1, "push ebp" }, { 2, "mov ebp, esp" }, { 3, "mov eax, dword ptr [ebp + 8]" },
    { 3, "add eax, dword ptr [ebp + 0xc]" }, { 1, "pop ebp" }, { 3, "ret 8" }),                     -- stdcall of two
  [0x00401200] = body({ 1, "push ebp" }, { 2, "mov ebp, esp" }, { 1, "push esi" }, { 2, "mov esi, ecx" },
    { 3, "mov eax, dword ptr [ebp + 8]" }, { 3, "mov dword ptr [esi + 4], eax" }, { 1, "pop esi" },
    { 1, "pop ebp" }, { 3, "ret 4" }),                                                               -- thiscall of one
  [0x00401280] = body({ 1, "push ebp" }, { 2, "mov ebp, esp" }, { 1, "push esi" }, { 3, "lea esi, [edi + 0x10]" },
    { 3, "mov eax, dword ptr [ebp + 8]" }, { 1, "pop esi" }, { 1, "pop ebp" }, { 1, "ret" }),         -- EDI + one
  [0x00401300] = body({ 3, "mov edx, dword ptr [esi + 0x14]" }, { 3, "cmp edx, 6" }, { 2, "ja 0x401306" },
    { 7, "jmp dword ptr [edx*4 + 0x401320]" }, { 1, "push eax" }, { 1, "push ecx" }, { 2, "mov ecx, esi" },
    { 5, "call 0x409840" }, { 1, "ret" },
    { 2, "mov edi, edi" }, { 3, "add al, byte ptr [eax + 0x40]" }, { 3, "add byte ptr [esi], dl" }, { 2, "inc eax" }),
  [0x00401400] = body({ 1, "push ebp" }, { 2, "mov ebp, esp" }, { 2, "push 2" }, { 2, "push 1" },
    { 5, "call 0x401000" }, { 3, "add esp, 8" }, { 1, "pop ebp" }, { 1, "ret" }),                    -- caller cleans
  [0x00401600] = body({ 1, "push ebp" }, { 2, "mov ebp, esp" }, { 5, "mov eax, 1" }, { 1, "pop ebp" }, { 1, "ret" }),
  [0x00401700] = body({ 1, "push ebp" }, { 2, "mov ebp, esp" }, { 5, "call 0x409840" }, { 2, "push 2" },
    { 2, "push 1" }, { 5, "call 0x401600" }, { 3, "add esp, 8" }, { 1, "pop ebp" }, { 1, "ret" }),
  [0x00401800] = body({ 1, "push ebp" }, { 2, "mov ebp, esp" }, { 5, "mov eax, 1" }, { 1, "pop ebp" }, { 1, "ret" }),
  [0x00401900] = body({ 1, "push ebp" }, { 2, "mov ebp, esp" }, { 2, "push 2" }, { 2, "push 1" },
    { 5, "call 0x401800" }, { 2, "push 3" }, { 5, "call 0x409840" }, { 3, "add esp, 0xc" }, { 1, "pop ebp" }, { 1, "ret" }),
  [0x00401CC0] = body({ 1, "push ebp" }, { 2, "mov ebp, esp" }, { 3, "or edi, 1" }, { 2, "mov eax, edi" },
    { 1, "pop ebp" }, { 1, "ret" }),
  [0x00401D00] = body({ 1, "push ebp" }, { 2, "mov ebp, esp" }, { 5, "mov eax, 1" }, { 1, "pop ebp" }, { 1, "ret" }),
  [0x00401E00] = body({ 2, "mov eax, dword ptr [eax]" }, { 1, "ret" }),
  [0x00401F00] = body({ 1, "push ebp" }, { 2, "mov ebp, esp" }, { 2, "test esi, esi" }, { 2, "je 0x401f1e" },
    { 2, "push 1" }, { 3, "mov eax, dword ptr [ebp + 8]" }, { 5, "call 0x401e00" }, { 2, "push 2" }, { 2, "push 3" },
    { 3, "mov ecx, dword ptr [esi + 0x10]" }, { 2, "call ecx" }, { 3, "add esp, 0xc" }, { 1, "pop ebp" }, { 1, "ret" }),
  [0x00402000] = body({ 1, "push ebp" }, { 2, "mov ebp, esp" }, { 3, "mov eax, dword ptr [ebp + 8]" },
    { 3, "mov ecx, dword ptr [ebp + 0xc]" }, { 1, "pop ebp" }, { 5, "jmp 0x409840" }),               -- tail jump
  [0x00402100] = body({ 1, "push ebp" }, { 2, "mov ebp, esp" }, { 3, "mov eax, dword ptr [ebp + 8]" },
    { 1, "pop ebp" }, { 1, "ret" }),
  [0x00402200] = body({ 1, "push ebp" }, { 2, "mov ebp, esp" }, { 2, "push 5" }, { 5, "call 0x402100" },
    { 2, "push 1" }, { 2, "push 2" }, { 5, "call 0x402000" }, { 3, "add esp, 0xc" }, { 1, "pop ebp" }, { 1, "ret" }),
  [0x00402300] = body({ 1, "push ebp" }, { 2, "mov ebp, esp" }, { 3, "mov eax, dword ptr [ebp + 8]" }, { 1, "push ecx" },
    { 3, "fld dword ptr [ebp + 0xc]" }, { 3, "fstp dword ptr [esp]" }, { 3, "add esp, 4" }, { 1, "pop ebp" }, { 1, "ret" }),
  [0x00402340] = body({ 1, "push ebp" }, { 2, "mov ebp, esp" }, { 3, "mov eax, dword ptr [ebp + 8]" }, { 1, "push ecx" },
    { 3, "add esp, 4" }, { 1, "pop ebp" }, { 1, "ret" }),
  [0x004024C0] = body({ 1, "push ebp" }, { 2, "mov ebp, esp" }, { 3, "mov eax, dword ptr [ebp + 8]" },
    { 2, "test eax, eax" }, { 2, "jne 0x4024d1" }, { 3, "mov ecx, dword ptr [ebp + 8]" }, { 1, "pop ebp" }, { 3, "ret 4" },
    { 6, "mov ecx, dword ptr [ecx + 0x350]" }, { 1, "pop ebp" }, { 3, "ret 4" }),
  [0x00402500] = body({ 1, "push ebp" }, { 2, "mov ebp, esp" }, { 5, "mov eax, 1" }, { 1, "pop ebp" }, { 3, "ret 8" }),  -- ignores this
}

local EXTENT = {
  [0x00401000] = 0x20, [0x00401100] = 0x20, [0x00401200] = 0x20, [0x00401280] = 0x20, [0x00401300] = 0x30,
  [0x00401400] = 0x20, [0x00401600] = 0x20, [0x00401700] = 0x20, [0x00401800] = 0x20, [0x00401900] = 0x20,
  [0x00401CC0] = 0x10, [0x00401D00] = 0x10, [0x00401E00] = 0x10, [0x00401F00] = 0x30, [0x00402000] = 0x10,
  [0x00402100] = 0x10, [0x00402200] = 0x20, [0x00402300] = 0x20, [0x00402340] = 0x20, [0x004024C0] = 0x20,
  [0x00402500] = 0x10,
}

-- Every instruction of the program, by address; the direct calls, by target.
local MEMORY, CALLS = {}, {}
for start, insns in pairs(PROGRAM) do
  local at = start
  for _, item in ipairs(insns) do
    local mn, ops = item[2]:match("^(%S+)%s*(.*)$")
    MEMORY[at] = { addr = at, size = item[1], mn = mn, ops = ops }
    if mn == "call" then
      local t = x86.branch_target(MEMORY[at])
      if t then CALLS[t] = CALLS[t] or {}; table.insert(CALLS[t], at) end
    end
    at = at + item[1]
  end
end

local function address_of(start, text)
  local at = start
  for _, item in ipairs(PROGRAM[start]) do
    if item[2] == text then return at end
    at = at + item[1]
  end
  error("no `" .. text .. "` at " .. start)
end
local DISPATCH_CALL = address_of(0x00401F00, "call ecx")
local DISPATCH_PUSH = address_of(0x00401F00, "push 3")
local TAIL_CALL = address_of(0x00402200, "call 0x402000")

local stub = { runs = 0 }
function stub:disasm(start, finish)
  local out, at = {}, start
  while at < finish and MEMORY[at] do
    out[#out + 1] = MEMORY[at]
    at = at + MEMORY[at].size
  end
  return out
end
function stub:callers(address) return CALLS[address] or {} end

local starts = {}
for a in pairs(EXTENT) do starts[#starts + 1] = a end
table.sort(starts)
local map = {}
function map.extent_at(a) return EXTENT[a] end
function map.containing(a)
  for i = #starts, 1, -1 do
    if starts[i] <= a then
      if a < starts[i] + EXTENT[starts[i]] then return starts[i], EXTENT[starts[i]] end
      return nil
    end
  end
end

local reader = conventions.reader(stub, map)

local function check(at, conv, params, extra)
  local decl = { address = at, extent = EXTENT[at], conv = conv, dwords = load.dwords(params), label = string.format("0x%08X", at) }
  for k, v in pairs(extra or {}) do decl[k] = v end
  return reader:check(decl, 8)
end

local function case(label, at, conv, params, want, extra)
  local finding = check(at, conv, params, extra)
  local text = table.concat(finding.problems, " | ") .. " || " .. table.concat(finding.notes, " | ")
  if want == nil then
    report(label, #finding.problems == 0, "no problem", table.concat(finding.problems, " | "))
  else
    report(label, #finding.problems > 0 and text:find(want, 1, true) ~= nil, want, text)
  end
end

case("a cdecl function declared cdecl", 0x00401000, "cdecl", { "int32_t a", "int32_t b" })
case("a stdcall function declared stdcall", 0x00401100, "stdcall", { "int32_t a", "int32_t b" })
case("a thiscall function declared thiscall", 0x00401200, "thiscall", { "void* self", "int32_t a" })
case("a regparm function with its register", 0x00401280, "regparm", { "void* p", "int32_t a" }, nil, { regs = { "edi" } })
case("a regparm function declared cdecl", 0x00401280, "cdecl", { "int32_t a" },
  "declared cdecl, but 0x00401280 is regparm (EDI) + 1 stack dword(s)")
case("a regparm function with the wrong register", 0x00401280, "regparm", { "void* p", "int32_t a" },
  "declares its registers ESI, but 0x00401280 reads EDI", { regs = { "esi" } })
case("a thiscall function declared cdecl", 0x00401200, "cdecl", { "int32_t a" },
  "declared cdecl, but 0x00401200 is thiscall (ECX) + 1 stack dword(s)")
case("a member reading this only past a branch, declared stdcall", 0x004024C0, "stdcall", { "int32_t a" },
  "declared stdcall, but 0x004024C0 is thiscall (ECX) + 1 stack dword(s)")
case("the same, declared thiscall", 0x004024C0, "thiscall", { "void* self", "int32_t a" })
case("a stdcall function declared cdecl", 0x00401100, "cdecl", { "int32_t a", "int32_t b" },
  "declared cdecl, but 0x00401100 is stdcall, 2 stack dword(s)")
case("a cdecl function declared stdcall", 0x00401000, "stdcall", { "int32_t a", "int32_t b" },
  "declared stdcall, but 0x00401000 is cdecl, 2 stack dword(s)")
case("a parameter dropped", 0x00401000, "cdecl", { "int32_t a" }, "the parameters fill 1 stack dword(s), but 0x00401000 reads 2")
case("a parameter invented", 0x00401200, "thiscall", { "void* self", "int32_t a", "int32_t b" },
  "the parameters fill 2 stack dword(s), but 0x00401200 reads 1")
case("a uint64 counts as two dwords", 0x00401000, "cdecl", { "uint64_t guid" })
case("a switch table after the body is not code", 0x00401300, "regparm", { "void* object", "const void* create", "uint32_t time" },
  nil, { regs = { "esi", "eax", "ecx" } })
case("a regparm entry with the wrong number of registers", 0x00401300, "regparm", { "void* object", "const void* create" },
  "takes 3 in registers (ESI, EAX, ECX) and 0 on the stack", { regs = { "esi", "eax" } })
case("a cdecl handler that ignores what its caller hands it", 0x00401600, "cdecl", { "const void* data", "void* param" })
case("the same, with no caller cleaning exactly what it declares", 0x00401800, "cdecl", { "const void* data", "void* param" },
  "the parameters fill 2 stack dword(s), but 0x00401800 reads 0")
case("a parameter invented on a handler that ignores its own", 0x00401600, "cdecl", { "void* a", "void* b", "int32_t c" },
  "the parameters fill 3 stack dword(s), but 0x00401600 reads 0")
case("`or r, 1` reads the register it sets", 0x00401CC0, "cdecl", {},
  "declared cdecl, but 0x00401CC0 is regparm (EDI) + 0 stack dword(s)")
case("a `push ecx` that only makes room for a float is no read of ecx", 0x00402300, "cdecl", { "int32_t a", "float b" })
case("a `push ecx` whose slot nothing fills reads ecx", 0x00402340, "cdecl", { "int32_t a" },
  "declared cdecl, but 0x00402340 is thiscall (ECX)")
case("a handler reached only through a pointer, without a witness", 0x00401D00, "cdecl", { "int32_t a", "int32_t b", "int32_t c" },
  "the parameters fill 3 stack dword(s), but 0x00401D00 reads 0")
case("the same, with its dispatcher's indirect call as its witness", 0x00401D00, "cdecl", { "int32_t a", "int32_t b", "int32_t c" },
  nil, { witnesses = { DISPATCH_CALL } })
case("a witness that hands it fewer than declared", 0x00401D00, "cdecl", { "int32_t a", "int32_t b", "int32_t c", "int32_t d" },
  "the parameters fill 4 stack dword(s), but its witness hands it 3", { witnesses = { DISPATCH_CALL } })
case("a witness that is not a call", 0x00401D00, "cdecl", { "int32_t a", "int32_t b", "int32_t c" },
  "the instruction there is `push 3`", { witnesses = { DISPATCH_PUSH } })
case("a witness on a function its caller does not clean for", 0x00401100, "stdcall", { "int32_t a", "int32_t b" },
  "a witness proves a call its caller cleans for, but the entry declares stdcall", { witnesses = { 0x00401404 } })
case("a tail-jumping function with its caller as its witness", 0x00402000, "cdecl", { "int32_t a", "int32_t b" },
  nil, { witnesses = { TAIL_CALL } })
case("the same, declared stdcall", 0x00402000, "stdcall", { "int32_t a", "int32_t b" },
  "a witness proves a call its caller cleans for", { witnesses = { TAIL_CALL } })
case("a member that never reads this, declared thiscall", 0x00402500, "thiscall", { "void* self", "int32_t a", "int32_t b" })
case("the same, declared with one parameter too many", 0x00402500, "thiscall", { "void* self", "int32_t a", "int32_t b", "int32_t c" },
  "0x00402500 is stdcall, 2 stack dword(s)")

-- --- the instruction rules, on objdump's spelling of them ---------------------------------------

for _, item in ipairs {
  { "`or r, -1` writes without reading", "or\tedi, -0x1", {} },
  { "`or r, 0xffffffff` writes without reading", "or\tedi, 0xffffffff", {} },
  { "`or r8, 0xff` writes without reading", "or\tal, 0xff", {} },
  { "`and r, 0` writes without reading", "and\tesi, 0x0", {} },
  { "`sub r, r` writes without reading", "sub\tebx, ebx", {} },
  { "`imul r, m, imm` reads only its source", "imul\tecx, dword ptr [edx + 0x8], 0x1c", { "edx" } },
  { "`or r, 1` reads", "or\tedi, 0x1", { "edi" } },
  { "`and r, 0xff` reads", "and\tesi, 0xff", { "esi" } },
  { "`fnstsw ax` writes without reading", "fnstsw\tax\n  401002: 90\ttest\tah, 0x5", {} },
} do
  local listing = "  401000: 90 90 90\t" .. item[2] .. "\n  401003: c3\tret\n"
  local facts = conventions.read_callee(x86.parse_objdump(listing))
  local got = table.concat(facts.reg_args, ",")
  report(item[1], got == table.concat(item[3], ","), table.concat(item[3], ","), got)
end

do
  -- A double read from the stack fills two slots.
  local listing = "  401000: 55\tpush\tebp\n  401001: 8b ec\tmov\tebp, esp\n"
    .. "  401003: dd 45 0c\tfld\tqword ptr [ebp + 0xc]\n  401006: 5d\tpop\tebp\n  401007: c3\tret\n"
  local facts = conventions.read_callee(x86.parse_objdump(listing))
  report("a qword read at [ebp + 0xc] reaches three stack dwords", facts.stack_dwords == 3, 3, facts.stack_dwords)
end

do
  -- An SEH frame entry: the prolog leaves EBP as `push ebp; mov ebp, esp` would.
  local listing = "  401000: 6a 0c\tpush\t0xc\n  401002: 68 78 f4 aa 00\tpush\t0xaaf478\n"
    .. "  401007: e8 5c d3 00 00\tcall\t0x40e368\n  40100c: 8b 75 08\tmov\tesi, dword ptr [ebp + 0x8]\n"
    .. "  40100f: 8b 45 0c\tmov\teax, dword ptr [ebp + 0xc]\n  401012: c3\tret\n"
  local insns = x86.parse_objdump(listing)
  local framed = conventions.read_callee(insns, function(target) return target == 0x40e368 end)
  report("an SEH frame entry reads [ebp + 0x8] and [ebp + 0xc] as two stack dwords", framed.stack_dwords == 2, 2, framed.stack_dwords)
  local plain = conventions.read_callee(insns)
  report("without the prolog test the same code reads no stack dword", plain.stack_dwords == 0, 0, plain.stack_dwords)
end

-- --- the objdump parser -------------------------------------------------------------------------

local LISTING = table.concat({
  "",
  "Wow.exe:\tfile format coff-i386",
  "",
  "Disassembly of section .text:",
  "",
  "00401000 <.text>:",
  "  806200: 55                           \tpush\tebp",
  "  806201: 8b ec                        \tmov\tebp, esp",
  "  806210: e8 8b 1b 0b 00               \tcall\t0x8b7da0 <.text+0x4b6da0>",
  "  8062ac: f7 85 50 fd ff ff 04 04 00 00\ttest\tdword ptr [ebp - 0x2b0], 0x404",
  "  42597c: c7 84 85 ac fe ff ff 00 00 00 00     \tmov\tdword ptr [ebp + 4*eax - 0x154], 0x0",
  "  8062b8: 83 cf ff                     \tor\tedi, -0x1",
  "  40472e: f0                           \tlock",
  "  40472f: 0f b1 0e                     \tcmpxchg\tdword ptr [esi], ecx",
  "  40bbdf: f3 ab                        \trep\t\tstosd\tdword ptr es:[edi], eax",
  "  40cc3e: 8f e4 8b                     \t<unknown>",
  "  690220: c2 04 00                     \tret\t0x4",
  "",
}, "\n")
local EXPECTED = {
  { 0x806200, 1, "push", "ebp" }, { 0x806201, 2, "mov", "ebp, esp" }, { 0x806210, 5, "call", "0x8b7da0" },
  { 0x8062AC, 10, "test", "dword ptr [ebp - 0x2b0], 0x404" },
  { 0x42597C, 11, "mov", "dword ptr [ebp + eax*4 - 0x154], 0x0" }, { 0x8062B8, 3, "or", "edi, -0x1" },
  { 0x40472E, 4, "cmpxchg", "dword ptr [esi], ecx" }, { 0x40BBDF, 2, "stosd", "dword ptr es:[edi], eax" },
  { 0x40CC3E, 3, "(bad)", "" }, { 0x690220, 3, "ret", "0x4" },
}
do
  local got = x86.parse_objdump(LISTING)
  local a, b = {}, {}
  for _, e in ipairs(EXPECTED) do a[#a + 1] = string.format("%x %d %s %s", e[1], e[2], e[3], e[4]) end
  for _, e in ipairs(got) do b[#b + 1] = string.format("%x %d %s %s", e.addr, e.size, e.mn, e.ops) end
  report("the objdump parser reads every line shape", table.concat(a, "\n") == table.concat(b, "\n"),
    table.concat(a, "; "), table.concat(b, "; "))
end

-- --- the shape of the data ----------------------------------------------------------------------

local function shape_problems(text)
  local dir = os.tmpname()
  os.remove(dir)
  os.execute("mkdir -p '" .. dir .. "'")
  local f = assert(io.open(dir .. "/T.lua", "wb"))
  f:write(text)
  f:close()
  local model = load.load(dir)
  os.execute("rm -rf '" .. dir .. "'")
  return table.concat(model.problems, " | ")
end
for _, item in ipairs {
  { "a well-formed function", 'return { functions = { { at = 0x00401000, name = "F", size = 0x10 } } }', "" },
  { "an unknown key", 'return { functions = { { at = 0x00401000, name = "F", size = 0x10, colour = 1 } } }', "unknown key `colour`" },
  { "a function without a name", 'return { functions = { { at = 0x00401000, size = 0x10 } } }', "without `name`" },
  { "a convention without its signature", 'return { functions = { { at = 0x00401000, name = "F", size = 0x10, conv = "cdecl" } } }', "without its signature" },
  { "a convention that does not exist", 'return { functions = { { at = 0x00401000, name = "F", size = 0x10, conv = "pascal", ret = "void", params = {} } } }', "not cdecl" },
  { "registers on a convention that takes none", 'return { functions = { { at = 0x00401000, name = "F", size = 0x10, conv = "cdecl", regs = { "eax" }, ret = "void", params = { "int a" } } } }', "`regs` on a convention" },
  { "a witness on a stdcall entry", 'return { functions = { { at = 0x00401000, name = "F", size = 0x10, conv = "stdcall", ret = "void", params = {}, witness = { 0x00401010 } } } }', "only a cdecl entry" },
  { "an unknown section", 'return { colours = {} }', "unknown section" },
  { "a file that runs code", 'return { functions = { { at = os.time() } } }', "attempt to index" },
} do
  local got = shape_problems(item[2])
  if item[3] == "" then report(item[1], got == "", "no problem", got)
  else report(item[1], got:find(item[3], 1, true) ~= nil, item[3], got) end
end

-- --- the real atlas, broken on purpose ----------------------------------------------------------

local binary = os.getenv("WXL_WOW_EXE")
if binary and binary ~= "" and io.open(binary, "rb") then
  local function run(data)
    local p = io.popen(string.format("luajit '%s/atlas.lua' verify --data '%s' --binary '%s' 2>&1", root, data, binary))
    local out = p:read("*a")
    local ok, _, code = p:close()
    return out, (type(ok) == "number" and ok) or code or (ok and 0 or 1)
  end
  local function mutated(label, file, from, to, want)
    local dir = os.tmpname()
    os.remove(dir)
    os.execute(string.format("mkdir -p '%s' && cp '%s/data/%s' '%s/'", dir, root, file, dir))
    local path = dir .. "/" .. file:match("[^/]+$")
    local f = assert(io.open(path, "rb"))
    local text = f:read("*a")
    f:close()
    local s, e = text:find(from, 1, true)
    if not s then
      report(label, false, "the atlas to hold `" .. from .. "`", "it does not")
    else
      f = assert(io.open(path, "wb"))
      f:write(text:sub(1, s - 1) .. to .. text:sub(e + 1))
      f:close()
      local out = run(dir)
      report(label, out:find(want, 1, true) ~= nil, want, out:sub(1, 600))
    end
    os.execute("rm -rf '" .. dir .. "'")
  end
  mutated("the real atlas: a thiscall member declared cdecl", "class/CGUnit_C.lua",
    'name = "CGUnit_C::OnDeath", size = 0x1AD, conv = "thiscall", ret = "void", params = { "void* self" }',
    'name = "CGUnit_C::OnDeath", size = 0x1AD, conv = "cdecl", ret = "void", params = {}',
    "declared cdecl, but")
  mutated("the real atlas: an address moved inside its function", "class/CGUnit_C.lua",
    "{ at = 0x0071EE70,", "{ at = 0x0071EE73,", "not a function's start")
  mutated("the real atlas: a vtable slot pointing elsewhere", "class/CGxDeviceD3d.lua",
    '{ 1, "IRsSendToHw", 0x006A4C30 }', '{ 1, "IRsSendToHw", 0x006A4C40 }', "slot 1 (IRsSendToHw) holds 0x006A4C30")
  mutated("the real atlas: a site's bytes changed", "tables/sites.lua",
    'name = "OpenArchives@requiredArchiveGateJnz", fn = 0x00405DD0, bytes = "0F 85 11 01 00 00"',
    'name = "OpenArchives@requiredArchiveGateJnz", fn = 0x00405DD0, bytes = "0F 84 11 01 00 00"',
    "the bytes at 0x004060BD are 0F 85 11 01 00 00")
  mutated("the real atlas: a site outside its function", "tables/sites.lua",
    'name = "OpenArchives@requiredArchiveGateJnz", fn = 0x00405DD0,',
    'name = "OpenArchives@requiredArchiveGateJnz", fn = 0x00405D50,',
    "is not a function entry")
  mutated("the real atlas: a row size changed", "tables/client_dbs.lua",
    'row_size = 248 }', 'row_size = 244 }', "compares a row size of 244")
  mutated("the real atlas: a field flag changed", "tables/update_fields.lua",
    'name = "OBJECT_FIELD_TYPE", index = 0x2, size = 1, type = 1, value = "u32", flags = 0x1',
    'name = "OBJECT_FIELD_TYPE", index = 0x2, size = 1, type = 1, value = "u32", flags = 0x2',
    "flags 0x1, the entry 0x2")
  mutated("the real atlas: a bit field over another's bits", "class/CGxTexFlags.lua",
    'name = "m_wrapV", type = "u32", size = 0x4, bits = { 4, 1 }', 'name = "m_wrapV", type = "u32", size = 0x4, bits = { 3, 1 }',
    "m_wrapV's bits overlap another field's")
  mutated("the real atlas: a bit field past its integer", "class/CGxTexFlags.lua",
    'bits = { 15, 1 }', 'bits = { 31, 2 }', "do not fit its 32 bits")
  mutated("the real atlas: a bit field width its witness does not mask", "class/CGxTexFlags.lua",
    'bits = { 9, 5 }', 'bits = { 9, 4 }', "masks m_maxAnisotropy's 4 bits")
else
  print("skip the real atlas half: $WXL_WOW_EXE names no Wow.exe")
end

print(string.format("tests: %d passed, %d failed", passed, failed))
os.exit(failed > 0 and 1 or 0)
