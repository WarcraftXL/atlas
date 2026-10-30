-- Sha1 in Wow.exe 3.3.5a (build 12340, x86).
return {
  functions = {
    { at = 0x0077A560, name = "Sha1::Pump", size = 0x53A },
    { at = 0x0077AAA0, name = "Sha1::Initialize", size = 0x31, conv = "thiscall", ret = "void", params = { "void* self" } },
    { at = 0x0077AAE0, name = "Sha1::Append", size = 0xB5 },
    { at = 0x0077ABA0, name = "Sha1::Finalize", size = 0xB9, conv = "thiscall", ret = "void", params = { "void* self", "uint32_t arg1" } },
  },
}
