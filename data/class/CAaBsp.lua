-- CAaBsp in Wow.exe 3.3.5a (build 12340, x86).
return {
  functions = {
    { at = 0x0079ADC0, name = "CAaBsp::Set", size = 0x4E, conv = "thiscall", ret = "void", params = { "void* bsp", "void* mobn", "uint32_t node_count", "void* mobr", "uint32_t ref_count", "float* bbox" } },
    { at = 0x0079B070, name = "CAaBsp::CAaBsp", size = 0x58, conv = "thiscall", ret = "void", params = { "void* self" } },
    { at = 0x0079B0D0, name = "CAaBsp::Free", size = 0x8D, conv = "thiscall", ret = "void", params = { "void* self" } },
    { at = 0x0079B2B0, name = "CAaBsp::~CAaBsp", size = 0x5 },
    { at = 0x0079B2C0, name = "CAaBsp::Clear", size = 0x48, conv = "thiscall", ret = "void", params = { "void* self" } },
  },
  structs = {
    { name = "CAaBsp", size = 0x68,
      fields = {
        { off = 0x0, name = "m_rootNode" },
        { off = 0x8, name = "m_nodeFaceIndices" },
        { off = 0x10, name = "m_nNodeFaceIndices" },
        { off = 0x58, name = "m_aaBox.t" },
      },
    },
  },
}
