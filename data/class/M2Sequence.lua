-- M2Sequence in Wow.exe 3.3.5a (build 12340, x86).
return {
  structs = {
    { name = "M2Sequence", size = 0x40,
      fields = {
        { off = 0x0, name = "m_id", type = "u16", size = 0x2 },
        { off = 0x2, name = "m_variationIndex", type = "u16", size = 0x2 },
        { off = 0x4, name = "m_duration", type = "u32", size = 0x4 },
        { off = 0x8, name = "m_moveSpeed", type = "f32", size = 0x4 },
        { off = 0xC, name = "m_flags", type = "u32", size = 0x4 },
        { off = 0x10, name = "m_frequency", type = "u32", size = 0x4 },
        { off = 0x14, name = "m_replay", type = "rec:CiRange", size = 0x8 },
        { off = 0x14, name = "m_replay.m_l" },
        { off = 0x18, name = "m_replay.m_h" },
        { off = 0x1C, name = "m_blendTime", type = "u32", size = 0x4 },
        { off = 0x20, name = "m_bounds", type = "rec:M2Bounds", size = 0x1C },
        { off = 0x20, name = "m_bounds.m_extent.b" },
        { off = 0x2C, name = "m_bounds.m_extent.t" },
        { off = 0x38, name = "m_bounds.m_radius" },
        { off = 0x3C, name = "m_variationNext", type = "u16", size = 0x2 },
        { off = 0x3E, name = "m_aliasNext", type = "u16", size = 0x2 },
      },
    },
  },
}
