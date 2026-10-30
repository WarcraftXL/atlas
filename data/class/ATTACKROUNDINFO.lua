-- ATTACKROUNDINFO in Wow.exe 3.3.5a (build 12340, x86).
return {
  functions = {
    { at = 0x007161C0, name = "ATTACKROUNDINFO::ATTACKROUNDINFO", size = 0x96 },
    { at = 0x00755050, name = "ATTACKROUNDINFO::operator=", size = 0xDB },
    { at = 0x00755630, name = "ATTACKROUNDINFO::Unpack", size = 0x21D },
  },
  structs = {
    { name = "ATTACKROUNDINFO", size = 0xA0,
      fields = {
        { off = 0x0, name = "m_attacker", type = "u64", size = 0x8, witness = 0x00755050 },
        { off = 0x8, name = "m_target", type = "u64", size = 0x8, witness = 0x00755050 },
        { off = 0x10, name = "m_hitInfo", type = "u32", size = 0x4, witness = 0x00755050 },
        { off = 0x14, name = "m_damage", type = "i32", size = 0x4, witness = 0x007512B0 },
        { off = 0x18, name = "m_overkill", type = "i32", size = 0x4, witness = 0x007512B0 },
        { off = 0x1C, name = "m_schoolMask", type = "u32[2]", size = 0x8, witness = 0x007512B0 },
        { off = 0x44, name = "m_absorbed", type = "u32[2]", size = 0x8, witness = 0x007512B0 },
        { off = 0x4C, name = "m_resisted", type = "u32[2]", size = 0x8, witness = 0x007512B0 },
        { off = 0x54, name = "m_victimState", type = "u32", size = 0x4, witness = 0x00755050 },
        { off = 0x60, name = "m_blocked", type = "u32", size = 0x4, witness = 0x00755050 },
      },
    },
  },
}
