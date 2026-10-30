-- CGxApiLight in Wow.exe 3.3.5a (build 12340, x86).
return {
  functions = {
    { at = 0x00684620, name = "CGxApiLight::operator=", size = 0x1A8 },
  },
  structs = {
    { name = "CGxApiLight", size = 0x48,
      fields = {
        { off = 0x0, name = "m_dir" },
        { off = 0x10, name = "m_ambColor" },
        { off = 0x1C, name = "m_dirColor" },
        { off = 0x28, name = "m_specColor" },
        { off = 0x34, name = "m_constantAttenuation" },
        { off = 0x40, name = "m_enable" },
      },
    },
  },
}
