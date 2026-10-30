-- CGxBatch in Wow.exe 3.3.5a (build 12340, x86).
return {
  structs = {
    { name = "CGxBatch", size = 0x10,
      fields = {
        { off = 0x0, name = "m_primType" },
        { off = 0x4, name = "m_start" },
        { off = 0x8, name = "m_count" },
        { off = 0xC, name = "m_minIndex" },
        { off = 0xE, name = "m_maxIndex" },
      },
    },
  },
}
