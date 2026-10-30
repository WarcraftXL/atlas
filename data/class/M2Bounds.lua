-- M2Bounds in Wow.exe 3.3.5a (build 12340, x86).
return {
  structs = {
    { name = "M2Bounds", size = 0x1C,
      fields = {
        { off = 0x0, name = "m_extent", type = "rec:CAaBox", size = 0x18 },
        { off = 0x18, name = "m_radius", type = "f32", size = 0x4 },
      },
    },
  },
}
