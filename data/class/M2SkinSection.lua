-- M2SkinSection in Wow.exe 3.3.5a (build 12340, x86).
return {
  structs = {
    { name = "M2SkinSection", size = 0x30,
      fields = {
        { off = 0x0, name = "m_skinSectionId", type = "u32", size = 0x4 },
        { off = 0x4, name = "m_vertexStart", type = "u16", size = 0x2 },
        { off = 0x6, name = "m_vertexCount", type = "u16", size = 0x2 },
        { off = 0x8, name = "m_indexStart", type = "u16", size = 0x2 },
        { off = 0xA, name = "m_indexCount", type = "u16", size = 0x2 },
        { off = 0xC, name = "m_boneCount", type = "u16", size = 0x2 },
        { off = 0xE, name = "m_boneComboIndex", type = "u16", size = 0x2 },
        { off = 0x10, name = "m_boneInfluences", type = "u16", size = 0x2 },
        { off = 0x12, name = "m_centerBoneIndex", type = "u16", size = 0x2 },
        { off = 0x14, name = "m_centerPosition", type = "rec:C3Vector", size = 0xC },
        { off = 0x20, name = "m_sortCenterPosition", type = "rec:C3Vector", size = 0xC },
        { off = 0x2C, name = "m_sortRadius", type = "f32", size = 0x4 },
      },
    },
  },
}
