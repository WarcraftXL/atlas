-- SMChunk in Wow.exe 3.3.5a (build 12340, x86).
return {
  structs = {
    { name = "SMChunk", size = 0x80,
      fields = {
        { off = 0xC, name = "m_nLayers" },
        { off = 0x3C, name = "m_holes" },
      },
    },
  },
}
