-- SpellVisualKitRec in Wow.exe 3.3.5a (build 12340, x86).
return {
  functions = {
    { at = 0x008B9110, name = "SpellVisualKitRec::GetFilename", size = 0x6 },
    { at = 0x008B9120, name = "SpellVisualKitRec::Read", size = 0x2A0 },
  },
  structs = {
    { name = "SpellVisualKitRec", size = 0x98,
      fields = {
        { off = 0x0, name = "m_id", type = "i32", size = 0x4 },
        { off = 0x4, name = "m_startAnimID", type = "i32", size = 0x4, witness = 0x008B9120 },
        { off = 0x8, name = "m_animID", type = "i32", size = 0x4, witness = 0x008B9120 },
        { off = 0xC, name = "m_headEffect", type = "i32", size = 0x4, witness = 0x008B9120 },
        { off = 0x10, name = "m_chestEffect", type = "i32", size = 0x4, witness = 0x008B9120 },
        { off = 0x14, name = "m_baseEffect", type = "i32", size = 0x4, witness = 0x008B9120 },
        { off = 0x18, name = "m_leftHandEffect", type = "i32", size = 0x4, witness = 0x008B9120 },
        { off = 0x1C, name = "m_rightHandEffect", type = "i32", size = 0x4, witness = 0x008B9120 },
        { off = 0x20, name = "m_breathEffect", type = "i32", size = 0x4, witness = 0x008B9120 },
        { off = 0x24, name = "m_leftWeaponEffect", type = "i32", size = 0x4, witness = 0x008B9120 },
        { off = 0x28, name = "m_rightWeaponEffect", type = "i32", size = 0x4, witness = 0x008B9120 },
        { off = 0x2C, name = "m_specialEffect", type = "i32[3]", size = 0xC, witness = 0x008B9120 },
        { off = 0x38, name = "m_worldEffect", type = "i32", size = 0x4, witness = 0x008B9120 },
        { off = 0x3C, name = "m_soundID", type = "i32", size = 0x4, witness = 0x008B9120 },
        { off = 0x40, name = "m_shakeID", type = "i32", size = 0x4, witness = 0x008B9120 },
        { off = 0x44, name = "m_charProc", type = "i32[4]", size = 0x10, witness = 0x008B9120 },
        { off = 0x54, name = "m_charParamZero", type = "f32[4]", size = 0x10, witness = 0x008B9120 },
        { off = 0x64, name = "m_charParamOne", type = "f32[4]", size = 0x10, witness = 0x008B9120 },
        { off = 0x74, name = "m_charParamTwo", type = "f32[4]", size = 0x10, witness = 0x008B9120 },
        { off = 0x84, name = "m_charParamThree", type = "f32[4]", size = 0x10, witness = 0x008B9120 },
        { off = 0x94, name = "m_flags", type = "i32", size = 0x4 },
      },
    },
  },
}
