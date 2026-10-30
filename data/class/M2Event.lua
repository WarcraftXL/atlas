-- M2Event in Wow.exe 3.3.5a (build 12340, x86).
return {
  structs = {
    { name = "M2Event", size = 0x24,
      fields = {
        { off = 0x0, name = "m_eventId", type = "u32", size = 0x4 },
        { off = 0x4, name = "m_data", type = "u32", size = 0x4 },
        { off = 0x8, name = "m_bone", type = "u16", size = 0x2 },
        { off = 0xA, name = "unused_000A", type = "u16", size = 0x2 },
        { off = 0xC, name = "m_position", type = "rec:C3Vector", size = 0xC },
        { off = 0x18, name = "m_enabled", type = "rec:M2TrackBase", size = 0xC },
      },
    },
  },
}
