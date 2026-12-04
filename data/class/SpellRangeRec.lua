-- SpellRangeRec in Wow.exe 3.3.5a (build 12340, x86).
return {
  functions = {
    { at = 0x008B8600, name = "SpellRangeRec::GetFilename", size = 0x6 },
    { at = 0x008B8610, name = "SpellRangeRec::Read", size = 0x571 },
  },
  structs = {
    { name = "SpellRangeRec", size = 0x20,
      fields = {
        { off = 0x0, name = "m_id", type = "i32", size = 0x4 },
        { off = 0x4, name = "m_rangeMin", type = "f32[2]", size = 0x8, witness = 0x007FF400 },
        { off = 0xC, name = "m_rangeMax", type = "f32[2]", size = 0x8 },
        { off = 0x14, name = "m_flags", type = "i32", size = 0x4, witness = 0x007FF3C0 },
        { off = 0x18, name = "m_displayName", type = "ptr", size = 0x4 },
        { off = 0x1C, name = "m_displayNameShort", type = "ptr", size = 0x4 },
      },
    },
  },
}
