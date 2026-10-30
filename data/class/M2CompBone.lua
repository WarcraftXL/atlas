-- M2CompBone in Wow.exe 3.3.5a (build 12340, x86).
return {
  structs = {
    { name = "M2CompBone", size = 0x58,
      fields = {
        { off = 0x0, name = "m_boneId", type = "u32", size = 0x4 },
        { off = 0x4, name = "m_flags", type = "u32", size = 0x4 },
        { off = 0x8, name = "m_parentIndex", type = "u16", size = 0x2 },
        { off = 0xA, name = "m_uDistToParent", type = "u16", size = 0x2 },
        { off = 0xC, name = "m_boneNameCRC", type = "u32", size = 0x4 },
        { off = 0x10, name = "m_translationTrack", type = "tmpl:M2Track<C3Vector>", size = 0x14 },
        { off = 0x24, name = "m_rotationTrack", type = "tmpl:M2Track<M2CompQuat>", size = 0x14 },
        { off = 0x38, name = "m_scaleTrack", type = "tmpl:M2Track<C3Vector>", size = 0x14 },
        { off = 0x4C, name = "m_pivot", type = "rec:C3Vector", size = 0xC },
      },
    },
  },
}
