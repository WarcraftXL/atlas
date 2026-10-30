-- M2Camera in Wow.exe 3.3.5a (build 12340, x86).
return {
  structs = {
    { name = "M2Camera", size = 0x64,
      fields = {
        { off = 0x0, name = "m_type", type = "u32", size = 0x4 },
        { off = 0x4, name = "m_fieldOfView", type = "f32", size = 0x4 },
        { off = 0x8, name = "m_farClip", type = "f32", size = 0x4 },
        { off = 0xC, name = "m_nearClip", type = "f32", size = 0x4 },
        { off = 0x10, name = "m_positions", type = "tmpl:M2Track<M2SplineKey<C3Vector>>", size = 0x14 },
        { off = 0x24, name = "m_positionBase", type = "rec:C3Vector", size = 0xC },
        { off = 0x30, name = "m_targetPositions", type = "tmpl:M2Track<M2SplineKey<C3Vector>>", size = 0x14 },
        { off = 0x44, name = "m_targetPositionBase", type = "rec:C3Vector", size = 0xC },
        { off = 0x50, name = "m_roll", type = "tmpl:M2Track<M2SplineKey<float>>", size = 0x14 },
      },
    },
  },
}
