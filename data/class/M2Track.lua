-- M2Track in Wow.exe 3.3.5a (build 12340, x86).
return {
  structs = {
    { name = "M2Track<C3Vector>", size = 0x14,
      fields = {
        { off = 0x4, name = "m_sequenceTimes.m_count" },
        { off = 0x8, name = "m_sequenceTimes.m_offset" },
        { off = 0xC, name = "m_sequenceKeys.m_count" },
        { off = 0x10, name = "m_sequenceKeys.m_offset" },
      },
    },
  },
}
