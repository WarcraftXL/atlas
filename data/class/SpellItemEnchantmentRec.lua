-- SpellItemEnchantmentRec in Wow.exe 3.3.5a (build 12340, x86).
return {
  functions = {
    { at = 0x008B7DD0, name = "SpellItemEnchantmentRec::GetFilename", size = 0x6 },
    { at = 0x008B7DE0, name = "SpellItemEnchantmentRec::Read", size = 0x40F },
  },
  structs = {
    { name = "SpellItemEnchantmentRec", size = 0x58,
      fields = {
        { off = 0x0, name = "m_id", type = "i32", size = 0x4 },
        { off = 0x4, name = "m_charges", type = "i32", size = 0x4, witness = 0x008B7DE0 },
        { off = 0x8, name = "m_effect", type = "i32[3]", size = 0xC, witness = 0x008B7DE0 },
        { off = 0x14, name = "m_effectPointsMin", type = "i32[3]", size = 0xC, witness = 0x008B7DE0 },
        { off = 0x20, name = "m_effectPointsMax", type = "i32[3]", size = 0xC, witness = 0x008B7DE0 },
        { off = 0x2C, name = "m_effectArg", type = "i32[3]", size = 0xC, witness = 0x008B7DE0 },
        { off = 0x38, name = "m_name", type = "ptr", size = 0x4, witness = 0x008B7DE0 },
        { off = 0x3C, name = "m_itemVisual", type = "i32", size = 0x4, witness = 0x008B7DE0 },
        { off = 0x40, name = "m_flags", type = "i32", size = 0x4, witness = 0x008B7DE0 },
        { off = 0x44, name = "m_srcItemID", type = "i32", size = 0x4, witness = 0x008B7DE0 },
        { off = 0x48, name = "m_conditionID", type = "i32", size = 0x4, witness = 0x008B7DE0 },
        { off = 0x4C, name = "m_requiredSkillID", type = "i32", size = 0x4, witness = 0x008B7DE0 },
        { off = 0x50, name = "m_requiredSkillRank", type = "i32", size = 0x4, witness = 0x008B7DE0 },
        { off = 0x54, name = "m_minLevel", type = "i32", size = 0x4, witness = 0x008B7DE0 },
      },
    },
  },
}
