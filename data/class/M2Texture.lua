-- M2Texture in Wow.exe 3.3.5a (build 12340, x86).
return {
  structs = {
    { name = "M2Texture", size = 0x10,
      fields = {
        { off = 0x0, name = "m_type", type = "u32", size = 0x4 },
        { off = 0x4, name = "m_flags", type = "u32", size = 0x4 },
        { off = 0x8, name = "m_filename", type = "tmpl:M2Array<char>", size = 0x8 },
        { off = 0x8, name = "m_filename.m_count", witness = 0x0083CC80 },
        { off = 0xC, name = "m_filename.m_offset", witness = 0x0083CC80 },
      },
    },
  },
}
