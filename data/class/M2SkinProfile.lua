-- M2SkinProfile in Wow.exe 3.3.5a (build 12340, x86).
return {
  structs = {
    { name = "M2SkinProfile", size = 0x30,
      fields = {
        { off = 0x0, name = "m_magic", type = "u32", size = 0x4 },
        { off = 0x4, name = "m_vertices", type = "tmpl:M2Array<uint16_t>", size = 0x8 },
        { off = 0xC, name = "m_indices", type = "tmpl:M2Array<uint16_t>", size = 0x8 },
        { off = 0x14, name = "m_bones", type = "tmpl:M2Array<ubyte4>", size = 0x8 },
        { off = 0x1C, name = "m_skinSections", type = "tmpl:M2Array<M2SkinSection>", size = 0x8 },
        { off = 0x24, name = "m_batches", type = "tmpl:M2Array<M2Batch>", size = 0x8 },
        { off = 0x2C, name = "m_boneCountMax", type = "u32", size = 0x4 },
      },
    },
  },
}
