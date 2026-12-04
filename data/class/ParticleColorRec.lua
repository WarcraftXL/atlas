-- ParticleColorRec in Wow.exe 3.3.5a (build 12340, x86).
return {
  functions = {
    { at = 0x008B4D70, name = "ParticleColorRec::GetFilename", size = 0x6 },
    { at = 0x008B4D80, name = "ParticleColorRec::Read", size = 0x89 },
  },
  structs = {
    { name = "ParticleColorRec", size = 0x28,
      fields = {
        { off = 0x0, name = "m_id", type = "i32", size = 0x4 },
        { off = 0x4, name = "m_start", type = "u32[3]", size = 0xC, witness = 0x008B4D80 },
        { off = 0x10, name = "m_mid", type = "u32[3]", size = 0xC, witness = 0x008B4D80 },
        { off = 0x1C, name = "m_end", type = "u32[3]", size = 0xC },
      },
    },
  },
}
