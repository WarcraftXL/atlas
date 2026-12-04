-- SkillLineAbilityRec in Wow.exe 3.3.5a (build 12340, x86).
return {
  functions = {
    { at = 0x008B5CF0, name = "SkillLineAbilityRec::GetFilename", size = 0x6 },
    { at = 0x008B5D00, name = "SkillLineAbilityRec::Read", size = 0x1A2 },
  },
  structs = {
    { name = "SkillLineAbilityRec", size = 0x38,
      fields = {
        { off = 0x0, name = "m_id", type = "i32", size = 0x4 },
        { off = 0x4, name = "m_skillLine", type = "i32", size = 0x4 },
        { off = 0x8, name = "m_spell", type = "i32", size = 0x4 },
      },
    },
  },
}
