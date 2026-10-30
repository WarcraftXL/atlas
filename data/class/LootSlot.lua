-- LootSlot in Wow.exe 3.3.5a (build 12340, x86).
return {
  structs = {
    { name = "LootSlot", size = 0x20,
      fields = {
        { off = 0x4, name = "m_itemID" },
        { off = 0x8, name = "m_displayId" },
        { off = 0xC, name = "m_count" },
        { off = 0x10, name = "m_randomSuffix" },
        { off = 0x14, name = "m_randomPropertyId" },
        { off = 0x18, name = "m_slot" },
        { off = 0x1C, name = "m_slotType" },
      },
    },
  },
}
