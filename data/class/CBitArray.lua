-- CBitArray in Wow.exe 3.3.5a (build 12340, x86).
return {
  functions = {
    { at = 0x0095DA10, name = "CBitArray::CBitArray", size = 0xD },
    { at = 0x0095DA20, name = "CBitArray::Get", size = 0x2B, conv = "thiscall", ret = "int32_t", params = { "void* self", "uint32_t arg1" } },
    { at = 0x0095DA50, name = "CBitArray::Set", size = 0x2A },
    { at = 0x0095DA80, name = "CBitArray::~CBitArray", size = 0x1C },
    { at = 0x0095DAA0, name = "CBitArray::SetRawData", size = 0x37, conv = "thiscall", ret = "void", params = { "void* self", "char* arg1", "uint32_t arg2", "bool arg3" } },
  },
}
