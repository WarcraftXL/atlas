-- CGSkillInfo in Wow.exe 3.3.5a (build 12340, x86).
return {
  functions = {
    { at = 0x005CD360, name = "CGSkillInfo::GetSelectedIndex", size = 0x37 },
    { at = 0x005CD3A0, name = "CGSkillInfo::ShutdownGame", size = 0x85 },
    { at = 0x005CD5E0, name = "CGSkillInfo::UpdateSkillLines", size = 0x12B },
    { at = 0x005CD710, name = "CGSkillInfo::GetSkillTypeCollapsed", size = 0x4D },
    { at = 0x005CD760, name = "CGSkillInfo::CollapseHeader", size = 0x59 },
    { at = 0x005CD7C0, name = "CGSkillInfo::ExpandHeader", size = 0x57 },
    { at = 0x005CDBF0, name = "CGSkillInfo::AddSkillUp", size = 0x12F },
    { at = 0x005CDD20, name = "CGSkillInfo::RemoveSkillUp", size = 0xFC },
    { at = 0x005CE880, name = "CGSkillInfo::InitializeGame", size = 0x166 },
    { at = 0x00810F50, name = "CGSkillInfo::GetSkillCostField", size = 0x62 },
  },
  globals = {
    { at = 0x00C22AE8, name = "CGSkillInfo::m_numLines" },
    { at = 0x00C22AEC, name = "CGSkillInfo::m_numTypes" },
    { at = 0x00C22AF0, name = "CGSkillInfo::m_numSkillLines" },
    { at = 0x00C22AF4, name = "CGSkillInfo::m_selectedSkill" },
    { at = 0x00C22AF8, name = "CGSkillInfo::m_expandedTypes" },
    { at = 0x00C22AFC, name = "CGSkillInfo::unk_C22AFC" },
    { at = 0x00C22B00, name = "CGSkillInfo::m_skillUpPoints" },
    { at = 0x00C22B04, name = "CGSkillInfo::m_lines" },
    { at = 0x00C22B10, name = "CGSkillInfo::m_types" },
  },
}
