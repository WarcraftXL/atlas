-- M2TextureTransform in Wow.exe 3.3.5a (build 12340, x86).
return {
  structs = {
    { name = "M2TextureTransform", size = 0x3C,
      fields = {
        { off = 0x0, name = "m_translation", type = "tmpl:M2Track<C3Vector>", size = 0x14 },
        { off = 0x14, name = "m_rotation", type = "tmpl:M2Track<C4Quaternion>", size = 0x14 },
        { off = 0x28, name = "m_scaling", type = "tmpl:M2Track<C3Vector>", size = 0x14 },
      },
    },
  },
}
