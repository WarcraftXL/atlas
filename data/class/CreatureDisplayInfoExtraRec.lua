-- CreatureDisplayInfoExtraRec in Wow.exe 3.3.5a (build 12340, x86).
return {
  functions = {
    { at = 0x008AD010, name = "CreatureDisplayInfoExtraRec::GetFilename", size = 0x6 },
    { at = 0x008AD020, name = "CreatureDisplayInfoExtraRec::Read", size = 0x191 },
  },
  structs = {
    { name = "CreatureDisplayInfoExtraRec", size = 0x54,
      fields = {
        { off = 0x0, name = "m_id", type = "i32", size = 0x4 },
        { off = 0x4, name = "m_displayRaceID", type = "i32", size = 0x4, witness = 0x008AD020 },
        { off = 0x8, name = "m_displaySexID", type = "i32", size = 0x4, witness = 0x008AD020 },
        { off = 0xC, name = "m_skinID", type = "i32", size = 0x4, witness = 0x008AD020 },
        { off = 0x10, name = "m_faceID", type = "i32", size = 0x4, witness = 0x008AD020 },
        { off = 0x14, name = "m_hairStyleID", type = "i32", size = 0x4, witness = 0x008AD020 },
        { off = 0x18, name = "m_hairColorID", type = "i32", size = 0x4, witness = 0x008AD020 },
        { off = 0x1C, name = "m_facialHairID", type = "i32", size = 0x4, witness = 0x008AD020 },
        { off = 0x20, name = "m_npcitemDisplay", type = "i32[11]", size = 0x2C, witness = 0x008AD020 },
        { off = 0x4C, name = "m_flags", type = "i32", size = 0x4, witness = 0x008AD020 },
        { off = 0x50, name = "m_bakeName", type = "ptr", size = 0x4, witness = 0x008AD020 },
      },
    },
  },
}
