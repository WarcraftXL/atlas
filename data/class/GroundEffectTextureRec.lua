-- GroundEffectTextureRec in Wow.exe 3.3.5a (build 12340, x86).
return {
  functions = {
    { at = 0x008AFEC0, name = "GroundEffectTextureRec::GetFilename", size = 0x6, conv = "cdecl", ret = "const char*", params = {} },
  },
  structs = {
    { name = "GroundEffectTextureRec", size = 0x2C,
      fields = {
        { off = 0x0, name = "m_id", type = "i32", size = 0x4 },
        { off = 0x4, name = "m_doodadID", type = "i32[4]", size = 0x10, witness = 0x008AFED0 },
        { off = 0x14, name = "m_doodadWeight", type = "i32[4]", size = 0x10, witness = 0x008AFED0 },
        { off = 0x24, name = "m_density", type = "i32", size = 0x4, witness = 0x008AFED0 },
        { off = 0x28, name = "m_sound", type = "i32", size = 0x4 },
      },
    },
  },
}
