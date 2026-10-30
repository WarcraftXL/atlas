-- CTerrainClickEvent in Wow.exe 3.3.5a (build 12340, x86).
return {
  structs = {
    { name = "CTerrainClickEvent", size = 0x18,
      fields = {
        { off = 0x0, name = "m_guid" },
        { off = 0x8, name = "m_point.x" },
        { off = 0xC, name = "m_point.y" },
        { off = 0x10, name = "m_point.z" },
        { off = 0x14, name = "m_button" },
      },
    },
  },
}
