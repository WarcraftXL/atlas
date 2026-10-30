-- CMapChunkLiquidBuf in Wow.exe 3.3.5a (build 12340, x86).
return {
  functions = {
    { at = 0x007CDF50, name = "CMapChunkLiquidBuf::Valid", size = 0x2F },
    { at = 0x007CED30, name = "CMapChunkLiquidBuf::~CMapChunkLiquidBuf", size = 0xDC },
    { at = 0x007CEFD0, name = "CMapChunkLiquidBuf::CreateBuf", size = 0xEF },
    { at = 0x007CF140, name = "CMapChunkLiquidBuf::Alloc", size = 0xC0, conv = "cdecl", ret = "void*", params = { "int vertex_count", "int index_count", "uint32_t tag", "uint32_t vertex_format" } },
    { at = 0x007CF790, name = "CMapChunkLiquidBuf::Free", size = 0xA7, conv = "cdecl", ret = "void", params = { "uint32_t arg1" } },
    { at = 0x007CF840, name = "CMapChunkLiquidBuf::Update", size = 0x158 },
  },
  globals = {
    { at = 0x00AF0A0C, name = "CMapChunkLiquidBuf::s_freeLists" },
  },
  structs = {
    { name = "CMapChunkLiquidBuf", size = 0x28,
      fields = {
        { off = 0x10, name = "m_vertexBuf" },
        { off = 0x14, name = "m_indexBuf" },
      },
    },
  },
}
