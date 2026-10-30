-- SMOMaterial in Wow.exe 3.3.5a (build 12340, x86).
return {
  structs = {
    { name = "SMOMaterial", size = 0x40,
      fields = {
        { off = 0x0, name = "m_flags" },
        { off = 0x4, name = "m_shader" },
        { off = 0x8, name = "m_blendMode" },
        { off = 0xC, name = "m_texture1" },
        { off = 0x18, name = "m_texture2" },
        { off = 0x1C, name = "m_diffColor" },
        { off = 0x2C, name = "m_flags2" },
        { off = 0x38, name = "m_runTimeData[2]" },
        { off = 0x3C, name = "m_runTimeData[3]" },
      },
    },
  },
}
