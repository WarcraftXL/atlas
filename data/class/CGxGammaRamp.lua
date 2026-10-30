-- CGxGammaRamp in Wow.exe 3.3.5a (build 12340, x86).
return {
  functions = {
    { at = 0x00684070, name = "CGxGammaRamp::Set", size = 0x7D },
  },
  structs = {
    { name = "CGxGammaRamp", size = 0x600,
      fields = {
        { off = 0x0, name = "m_red", type = "u16[256]", size = 0x200 },
        { off = 0x200, name = "m_green", type = "u16[256]", size = 0x200 },
        { off = 0x400, name = "m_blue", type = "u16[256]", size = 0x200 },
      },
    },
  },
}
