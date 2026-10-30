-- FactionStanding in Wow.exe 3.3.5a (build 12340, x86).
return {
  structs = {
    { name = "FactionStanding", size = 0x10,
      fields = {
        { off = 0x0, name = "m_factionId" },
        { off = 0x8, name = "m_base" },
        { off = 0xC, name = "m_standing" },
      },
    },
  },
}
