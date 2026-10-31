-- LiquidTypeRec in Wow.exe 3.3.5a (build 12340, x86).
return {
  functions = {
    { at = 0x008B2710, name = "LiquidTypeRec::GetFilename", size = 0x6, conv = "cdecl", ret = "const char*", params = {} },
    { at = 0x008B2720, name = "LiquidTypeRec::Read", size = 0x36A, conv = "thiscall", ret = "bool", params = { "void* self", "void* file", "const char* stringBuffer" } },
  },
  structs = {
    { name = "LiquidTypeRec", size = 0xB4,
      fields = {
        { off = 0x18, name = "m_maxDarkenDepth" },
        { off = 0x1C, name = "m_fogDarkenIntensity" },
        { off = 0x20, name = "m_ambDarkenIntensity" },
        { off = 0x24, name = "m_dirDarkenIntensity" },
        { off = 0x38, name = "m_materialID" },
      },
    },
  },
}
