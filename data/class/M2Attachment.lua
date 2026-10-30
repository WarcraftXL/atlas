-- M2Attachment in Wow.exe 3.3.5a (build 12340, x86).
return {
  structs = {
    { name = "M2Attachment", size = 0x28,
      fields = {
        { off = 0x0, name = "m_id", type = "u32", size = 0x4 },
        { off = 0x4, name = "m_bone", type = "u16", size = 0x2 },
        { off = 0x6, name = "unused_0006", type = "u16", size = 0x2 },
        { off = 0x8, name = "m_position", type = "rec:C3Vector", size = 0xC },
        { off = 0x14, name = "m_animateAttached", type = "tmpl:M2Track<uint8_t>", size = 0x14 },
      },
    },
  },
}
