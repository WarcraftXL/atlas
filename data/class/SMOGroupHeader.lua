-- SMOGroupHeader in Wow.exe 3.3.5a (build 12340, x86).
return {
  structs = {
    { name = "SMOGroupHeader", size = 0x44,
      fields = {
        { off = 0x8, name = "m_flags" },
        { off = 0xC, name = "m_boundingBox" },
        { off = 0x28, name = "m_transBatchCount" },
      },
    },
  },
}
