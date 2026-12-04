-- GroundEffectDoodadRec in Wow.exe 3.3.5a (build 12340, x86).
return {
  functions = {
    { at = 0x008AFEB0, name = "GroundEffectDoodadRec::GetFilename", size = 0x6, conv = "cdecl", ret = "const char*", params = {} },
  },
  structs = {
    { name = "GroundEffectDoodadRec", size = 0xC,
      fields = {
        { off = 0x0, name = "m_id", type = "i32", size = 0x4 },
        { off = 0x4, name = "m_doodadpath", type = "ptr", size = 0x4, witness = 0x008BCB60 },
        { off = 0x8, name = "m_flags", type = "i32", size = 0x4, witness = 0x008BCB60 },
      },
    },
  },
}
