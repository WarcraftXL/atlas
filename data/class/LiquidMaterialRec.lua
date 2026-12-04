-- LiquidMaterialRec in Wow.exe 3.3.5a (build 12340, x86).
return {
  functions = {
    { at = 0x008B2A90, name = "LiquidMaterialRec::GetFilename", size = 0x6, conv = "cdecl", ret = "const char*", params = {} },
  },
  structs = {
    { name = "LiquidMaterialRec", size = 0xC,
      fields = {
        { off = 0x0, name = "m_id", type = "i32", size = 0x4 },
        { off = 0x4, name = "m_lvf", type = "i32", size = 0x4, witness = 0x008B2AA0 },
        { off = 0x8, name = "m_flags", type = "i32", size = 0x4, witness = 0x008B2AA0 },
      },
    },
  },
}
