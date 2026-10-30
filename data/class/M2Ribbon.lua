-- M2Ribbon in Wow.exe 3.3.5a (build 12340, x86).
return {
  structs = {
    { name = "M2Ribbon", size = 0xB0,
      fields = {
        { off = 0x0, name = "m_ribbonId", type = "u32", size = 0x4 },
        { off = 0x4, name = "m_boneIndex", type = "u16", size = 0x2 },
        { off = 0x6, name = "unused_0006", type = "u16", size = 0x2 },
        { off = 0x8, name = "m_position", type = "rec:C3Vector", size = 0xC },
        { off = 0x14, name = "m_textureIndices", type = "tmpl:M2Array<uint16_t>", size = 0x8 },
        { off = 0x1C, name = "m_materialIndices", type = "tmpl:M2Array<uint16_t>", size = 0x8 },
        { off = 0x24, name = "m_colorTrack", type = "tmpl:M2Track<C3Vector>", size = 0x14 },
        { off = 0x38, name = "m_alphaTrack", type = "tmpl:M2Track<fixed16>", size = 0x14 },
        { off = 0x4C, name = "m_heightAboveTrack", type = "tmpl:M2Track<float>", size = 0x14 },
        { off = 0x60, name = "m_heightBelowTrack", type = "tmpl:M2Track<float>", size = 0x14 },
        { off = 0x74, name = "m_edgesPerSecond", type = "f32", size = 0x4 },
        { off = 0x78, name = "m_edgeLifetime", type = "f32", size = 0x4 },
        { off = 0x7C, name = "m_gravity", type = "f32", size = 0x4 },
        { off = 0x80, name = "m_textureRows", type = "u16", size = 0x2 },
        { off = 0x82, name = "m_textureCols", type = "u16", size = 0x2 },
        { off = 0x84, name = "m_textureSlotTrack", type = "tmpl:M2Track<uint16_t>", size = 0x14 },
        { off = 0x98, name = "m_visibilityTrack", type = "tmpl:M2Track<uint8_t>", size = 0x14 },
        { off = 0xAC, name = "m_priorityPlane", type = "i16", size = 0x2 },
        { off = 0xAE, name = "unused_00AE", type = "u16", size = 0x2 },
      },
    },
  },
}
