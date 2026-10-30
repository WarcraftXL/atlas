-- M2Vertex in Wow.exe 3.3.5a (build 12340, x86).
return {
  structs = {
    { name = "M2Vertex", size = 0x30,
      fields = {
        { off = 0x0, name = "m_position", type = "rec:C3Vector", size = 0xC },
        { off = 0xC, name = "m_weights", type = "rec:ubyte4", size = 0x4 },
        { off = 0x10, name = "m_indices", type = "rec:ubyte4", size = 0x4 },
        { off = 0x14, name = "m_normal", type = "rec:C3Vector", size = 0xC },
        { off = 0x20, name = "m_texcoord", type = "rec:C2Vector[2]", size = 0x10 },
      },
    },
  },
}
