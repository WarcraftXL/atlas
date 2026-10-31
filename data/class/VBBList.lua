-- VBBList in Wow.exe 3.3.5a (build 12340, x86).
return {
  functions = {
    { at = 0x007CB3B0, name = "VBBList::AllocBlock", size = 0x169 },
    { at = 0x007CB870, name = "VBBList::Destroy", size = 0x11A },
    { at = 0x007CB9F0, name = "VBBList::FreeVBB", size = 0x13D, conv = "thiscall", ret = "void", params = { "void* self", "void* block" } },
    { at = 0x007CBB30, name = "VBBList::AssignBlock", size = 0x8C },
    { at = 0x007CBBC0, name = "VBBList::AllocVBB", size = 0xEC, conv = "thiscall", ret = "void", params = { "void* self", "void* arg1", "uint32_t arg2", "uint32_t arg3" } },
  },
}
