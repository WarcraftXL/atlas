-- CGxBuf in Wow.exe 3.3.5a (build 12340, x86).
return {
  structs = {
    { name = "CGxBuf", size = 0x20,
      fields = {
        { off = 0x8, name = "m_pool", type = "ptr", size = 0x4 },
        { off = 0xC, name = "m_itemSize", type = "u32", size = 0x4 },
        { off = 0x10, name = "m_itemCount", type = "u32", size = 0x4 },
        { off = 0x14, name = "m_size", type = "u32", size = 0x4 },
        { off = 0x18, name = "m_index", type = "u32", size = 0x4 },
        { off = 0x1C, name = "m_hasData", type = "u8", size = 0x1 },
        { off = 0x1D, name = "m_valid", type = "u8", size = 0x1 },
        { off = 0x1E, name = "m_dirty", type = "u8", size = 0x1 },
        { off = 0x1F, name = "unk_001F", type = "u8", size = 0x1 },
      },
    },
  },
}
