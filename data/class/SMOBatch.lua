-- SMOBatch in Wow.exe 3.3.5a (build 12340, x86).
return {
  structs = {
    { name = "SMOBatch", size = 0x18,
      fields = {
        { off = 0x0, name = "m_bx" },
        { off = 0xA, name = "m_tz" },
        { off = 0xC, name = "m_indexStart" },
        { off = 0x10, name = "m_indexCount" },
        { off = 0x12, name = "m_vertexStart" },
        { off = 0x14, name = "m_vertexEnd" },
        { off = 0x16, name = "m_flags" },
        { off = 0x17, name = "m_texture" },
      },
    },
  },
}
