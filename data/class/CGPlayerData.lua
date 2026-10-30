-- CGPlayerData in Wow.exe 3.3.5a (build 12340, x86).
return {
  structs = {
    { name = "CGPlayerData", size = 0x2C0,
      fields = {
        { off = 0x0, name = "m_playerDuelArbiter", type = "rec:WOWGUID", size = 0x8 },
        { off = 0x8, name = "m_playerFlags", type = "u32", size = 0x4 },
        { off = 0xC, name = "m_playerGuildid", type = "u32", size = 0x4 },
        { off = 0x10, name = "m_playerGuildrank", type = "u32", size = 0x4 },
        { off = 0x14, name = "m_playerBytes", type = "u8[4]", size = 0x4 },
        { off = 0x18, name = "m_playerBytes2", type = "u8[4]", size = 0x4 },
        { off = 0x1C, name = "m_playerBytes3", type = "u8[4]", size = 0x4 },
        { off = 0x20, name = "m_playerDuelTeam", type = "u32", size = 0x4 },
        { off = 0x24, name = "m_playerGuildTimestamp", type = "u32", size = 0x4 },
        { off = 0x28, name = "m_playerQuestLog", type = "bytes", size = 0x1F4 },
        { off = 0x21C, name = "m_playerVisibleItems", type = "bytes", size = 0x98 },
        { off = 0x2B4, name = "m_playerChosenTitle", type = "u32", size = 0x4 },
        { off = 0x2B8, name = "m_playerFakeInebriation", type = "i32", size = 0x4 },
        { off = 0x2BC, name = "m_playerFieldPad0", type = "u32", size = 0x4 },
      },
    },
  },
}
