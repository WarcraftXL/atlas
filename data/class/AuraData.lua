-- AuraData in Wow.exe 3.3.5a (build 12340, x86).
return {
  functions = {
    { at = 0x00716510, name = "AuraData::Unpack", size = 0xBC },
  },
  structs = {
    { name = "AuraData", size = 0x18,
      fields = {
        { off = 0x0, name = "m_creator" },
        { off = 0x8, name = "m_spellId" },
        { off = 0xC, name = "m_flags" },
        { off = 0xD, name = "m_level" },
        { off = 0xE, name = "m_stackCount" },
        { off = 0x10, name = "m_duration" },
        { off = 0x14, name = "m_endTime" },
      },
    },
  },
}
