-- M2Color in Wow.exe 3.3.5a (build 12340, x86).
return {
  structs = {
    { name = "M2Color", size = 0x28,
      fields = {
        { off = 0x0, name = "m_color", type = "tmpl:M2Track<C3Vector>", size = 0x14 },
        { off = 0x14, name = "m_alpha", type = "tmpl:M2Track<fixed16>", size = 0x14 },
      },
    },
  },
}
