# atlas

A map of the World of Warcraft 3.3.5a client, `Wow.exe` build 12340 (x86, image base `0x00400000`): where its
functions are and how they are called, how its structures are laid out, where its globals live, and the other
tables a mod hooks into. Every entry is checked against the executable itself by the verifier in this repository.

Atlas holds interoperability facts only: addresses, names, calling conventions, signatures, sizes and offsets. It
holds no code of the game and no part of `Wow.exe`; you bring your own copy of the client.

| Kind | What an entry says |
|---|---|
| functions | address, name, size; for the ones a hook relies on, the calling convention and the signature |
| globals | address and name of a static or global variable |
| structs | size, and each known field's offset (and, where known, its type and size) |
| vtables | address of a virtual table and the function in each slot |
| client_dbs | each client database: its global, its record, the `.dbc` it loads and the record's row size |
| update_fields | each object descriptor field: kind, dword index, size, type and visibility flags; the mirror lists |
| call_sites | single `call` instructions that are facts on their own |
| sites | places inside a function a mod patches or reads: an instruction, or an operand inside one |
| inlined | functions the compiler inlined, and the functions holding their copies |

## Using it

You need LuaJIT 2.1 and, for the verifier, `llvm-objdump` (any LLVM from 14 on) and a stock `Wow.exe` 12340.

```sh
luajit atlas.lua stats                     # how many entries of each kind, by name source
luajit atlas.lua verify --binary Wow.exe   # hold every entry against the executable
luajit atlas.lua export > atlas.json       # the whole atlas as one JSON document
luajit atlas.lua fmt                       # rewrite the data files in their canonical shape
luajit tests/run.lua                       # the verifier's own tests
```

`verify` reads `$WXL_WOW_EXE` when `--binary` is not given. It refuses an executable whose code section is not the
stock one (it checks the SHA-256 of `.text`); an executable whose imports were patched to load a DLL is fine.

From a tool written in another language, read `atlas.lua export`: one JSON object with an array per kind, addresses
as numbers.

## The data

`data/` holds one file per class or namespace and a few tables:

```
data/class/CGUnit_C.lua        functions, globals, structs and vtables of one class or namespace
data/free/Script.lua           free functions and globals, grouped by a common prefix (Script_, Packet_, lua_...)
data/free/S.lua                the other free ones, by first letter
data/tables/client_dbs.lua     the client databases
data/tables/update_fields.lua  the object descriptor fields
data/tables/call_sites.lua     call instructions
data/tables/sites.lua          places inside functions
```

A data file is a Lua table constructor, one entry per line:

```lua
-- CGUnit_C in Wow.exe 3.3.5a (build 12340, x86).
return {
  functions = {
    { at = 0x00556E10, name = "CGUnit_C::GetAura", size = 0x4C },
    { at = 0x00729220, name = "CGUnit_C::OnDeath", size = 0x1AD, conv = "thiscall", ret = "void", params = { "void* self" } },
  },
}
```

and a struct, in `data/class/AuraData.lua`:

```lua
  structs = {
    { name = "AuraData", size = 0x18,
      fields = {
        { off = 0x0, name = "m_creator" },
        { off = 0x8, name = "m_spellId" },
      },
    },
  },
```

### Why this format

The atlas has to be read by people, reviewed as diffs, and read by tools. A Lua table constructor does all three
with nothing to install:

- **Readable.** Addresses are written in hex (`0x0071F5B0`), as a debugger shows them; a comment can sit
  next to an entry. JSON has neither hex numbers nor comments.
- **Clean diffs.** `atlas.lua fmt` writes every file in one canonical shape: entries sorted by address, one per
  line, keys in a fixed order. Adding, renaming or correcting a function changes exactly one line.
- **Easy to read from a tool.** A data file is evaluated by LuaJIT in an empty environment: no globals, so it can
  hold data and nothing else, and no parser to maintain. Any other language reads the JSON export.
- **Small files.** One file per class keeps a change to `CGUnit_C` in `CGUnit_C.lua`, and keeps the files small
  enough to read whole.

YAML and TOML were considered: both need a parser library, TOML's arrays of tables take five lines per function
where this takes one, and YAML's implicit typing turns some names and numbers into something else.

### Entries

**functions**

| Key | |
|---|---|
| `at` | the function's first byte |
| `name` | its name, `Class::Method` for a member |
| `size` | its code in bytes, padding excluded (absent when it is not known) |
| `aka` | the other names at the same address: functions whose identical bodies the linker folded into one |
| `conv` | `cdecl`, `stdcall`, `thiscall`, `fastcall` or `regparm` (a register convention of the compiler's own) |
| `regs` | for `regparm`: the registers holding the first parameters, in parameter order; the rest are on the stack |
| `ret`, `params` | the signature as C sees it; for `thiscall`, `this` is the first parameter |
| `witness` | for a `cdecl` function nothing calls directly: call instructions that prove how many arguments it gets |

A function has `conv` only when its signature has been established; the others are located and sized.

**globals**: `at`, `name`, `aka`. **vtables**: `at`, `name`, `factory` (the function that builds the
object), and `slots`: `{ index, name, address }`, with `ret` and `params` for a slot whose function has no entry
(an empty body). **structs**: `name`, `size`, `fields`: `{ off, name, type, size, witness }`, where `type`
is `u8`...`u64`, `i8`...`i64`, `f32`, `ptr`, `rec:<Struct>` for an embedded struct, `tmpl:<Template>`, `bytes`, or
an array of one (`u32[4]`), `bits` (`{ first, count }`) for a bit field of an integer field, which shares its
bytes with the bit fields beside it, and `witness` a function whose code addresses the field.

**sites**: `at`, `name` (`Function@what`), `fn` (the function holding it) and `bytes`, the bytes found there, in
hex: an instruction, or the operand inside one a patch rewrites.

### Names

Names are the C++ names of the client's own classes and functions, `Class::Method` for a member, with a template's
arguments written out (`TSFixedArray<QuestPOIBlob>::~TSFixedArray`). An address that several names share (bodies
the linker folded together) carries one as `name` and the others in `aka`.

## The verifier

`atlas.lua verify` reads `Wow.exe` from disk and holds every entry to it:

- **functions**: the address is inside `.text` and is a function's start: something calls it, points at it from
  data or from an immediate, or it follows the padding between functions. Its size ends on an instruction boundary,
  after a `ret`, a `jmp` or a call that does not return, before any `int3` padding, where padding, another function or
  a 16-byte boundary follows; and it overlaps no other function.
- **conventions** (functions with `conv`): the code is decoded by `llvm-objdump` from the function's start and read
  for the registers it uses before writing them (`ECX` alone: `thiscall`; others: `regparm`, which must be the
  `regs` declared), the stack slots it reaches and what its `ret` pops (nothing: `cdecl`; something: `stdcall` or
  `thiscall`). Its callers are read too: the pushes before each call and the stack cleanup after it. The declared
  convention and parameter count must agree with both. An MSVC SEH frame entry (two pushed immediates, then a call
  to a prolog that pushes the `fs:[0]` chain) counts as an EBP frame, so its `[ebp + N]` reads are its stack
  parameters. A switch table after a function's code is not read as code; a body that ends by jumping to another
  function is read through it; a `cdecl` function that ignores its last
  arguments is accepted when a caller pushes and cleans exactly the declared count; a `witness` call is read the
  same way for a function only reached through a pointer.
- **globals**: inside a data section. One that nothing addresses directly is reported as a warning (an array
  indexed from a register, a constant the compiler folded).
- **vtables**: each slot holds the function named; a slot without a function entry is an empty body whose `ret`
  pops what its parameters fill; a slot's function is `thiscall`; the factory, or a function it calls or jumps to,
  stores the vtable.
- **structs**: fields in order, inside the size, not overlapping; an array's or embedded struct's size matches its
  type; an embedded struct has its own entry; a field's witness function addresses it at its offset. Bit fields fit
  their integer, do not share a bit, and their witness masks their width with an `and`.
- **client_dbs**: the global is loaded by `mov ecx, <global>`; the `.dbc` name is a string that a
  `GetFilename` (`mov eax, <string>; ret`) answers; a function calling that getter compares the declared row size.
- **update_fields**: every field matches its descriptor record in `Wow.exe` (name, index, size, type, flags); the
  dword counts match each kind's range; the watch ranges are the ones the mirror lists name.
- **call_sites**, **inlined**: the call is a five-byte `call` to the callee inside the caller; the functions an
  inlined one sits in are entries.
- **sites**: the place lies inside its function's extent and holds the declared bytes.

It exits 0 when every entry agrees, 1 when one does not (each failure is printed with the addresses it was read
from), 2 when the executable cannot be used. `-v` prints what the binary says about every function with a
convention, and the warnings; `--json` prints the result as JSON; `--only functions,structs` narrows the run.

## Contributing

Add or correct an entry in the file of its class, then run `luajit atlas.lua fmt` and
`luajit atlas.lua verify`. A new signature needs the evidence the verifier reads: if it fails, the failure names the
instructions it disagrees with. Run `luajit tests/run.lua` after changing the verifier.

## License

MIT, see [LICENSE](LICENSE). World of Warcraft and `Wow.exe` are Blizzard Entertainment's; this repository contains
none of their code or data.
