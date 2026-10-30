-- M2Batch in Wow.exe 3.3.5a (build 12340, x86).
return {
  structs = {
    { name = "M2Batch", size = 0x18,
      fields = {
        { off = 0x0, name = "m_flags", type = "u8", size = 0x1 },
        { off = 0x1, name = "m_priorityPlane", type = "i8", size = 0x1 },
        { off = 0x2, name = "m_shader", type = "u16", size = 0x2 },
        { off = 0x4, name = "m_skinSectionIndex", type = "u16", size = 0x2 },
        { off = 0x6, name = "m_geosetIndex", type = "u16", size = 0x2 },
        { off = 0x8, name = "m_colorIndex", type = "u16", size = 0x2 },
        { off = 0xA, name = "m_materialIndex", type = "u16", size = 0x2 },
        { off = 0xC, name = "m_materialLayer", type = "u16", size = 0x2 },
        { off = 0xE, name = "m_textureCount", type = "u16", size = 0x2 },
        { off = 0x10, name = "m_textureComboIndex", type = "u16", size = 0x2 },
        { off = 0x12, name = "m_textureCoordComboIndex", type = "u16", size = 0x2 },
        { off = 0x14, name = "m_textureWeightComboIndex", type = "u16", size = 0x2 },
        { off = 0x16, name = "m_textureTransformComboIndex", type = "u16", size = 0x2 },
      },
    },
  },
}
