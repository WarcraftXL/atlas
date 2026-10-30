-- CACHEENTRY in Wow.exe 3.3.5a (build 12340, x86).
return {
  functions = {
    { at = 0x004F2BE0, name = "CACHEENTRY::LoadTexture", size = 0xFD, conv = "thiscall", ret = "void", params = { "void* self" } },
    { at = 0x004F2EF0, name = "CACHEENTRY::~CACHEENTRY", size = 0x61 },
    { at = 0x004F2F60, name = "CACHEENTRY::CACHEENTRY", size = 0x48 },
  },
  structs = {
    { name = "CACHEENTRY", size = 0xB4,
      fields = {
        { off = 0x18, name = "m_asyncObject" },
        { off = 0x1C, name = "m_info.m_width" },
        { off = 0xAC, name = "m_data" },
      },
    },
  },
}
