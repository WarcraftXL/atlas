-- M2Light in Wow.exe 3.3.5a (build 12340, x86).
return {
  structs = {
    { name = "M2Light", size = 0x9C,
      fields = {
        { off = 0x0, name = "m_type", type = "u16", size = 0x2 },
        { off = 0x2, name = "m_bone", type = "u16", size = 0x2 },
        { off = 0x4, name = "m_position", type = "rec:C3Vector", size = 0xC },
        { off = 0x10, name = "m_ambientColor", type = "tmpl:M2Track<C3Vector>", size = 0x14 },
        { off = 0x24, name = "m_ambientIntensity", type = "tmpl:M2Track<float>", size = 0x14 },
        { off = 0x38, name = "m_diffuseColor", type = "tmpl:M2Track<C3Vector>", size = 0x14 },
        { off = 0x4C, name = "m_diffuseIntensity", type = "tmpl:M2Track<float>", size = 0x14 },
        { off = 0x60, name = "m_attenuationStart", type = "tmpl:M2Track<float>", size = 0x14 },
        { off = 0x74, name = "m_attenuationEnd", type = "tmpl:M2Track<float>", size = 0x14 },
        { off = 0x88, name = "m_visibility", type = "tmpl:M2Track<uint8_t>", size = 0x14 },
      },
    },
  },
}
