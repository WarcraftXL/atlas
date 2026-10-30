-- CGRuneInfo in Wow.exe 3.3.5a (build 12340, x86).
return {
  functions = {
    { at = 0x005EDEF0, name = "CGRuneInfo::InitializeGame", size = 0xAD },
    { at = 0x005EDFA0, name = "CGRuneInfo::SetRuneLastUsedTime", size = 0x12 },
    { at = 0x005EDFC0, name = "CGRuneInfo::IsRuneIndexValid", size = 0x30 },
    { at = 0x005EDFF0, name = "CGRuneInfo::GetRuneTypeByIndex", size = 0x21 },
    { at = 0x005EE020, name = "CGRuneInfo::ConvertRune", size = 0x2C },
    { at = 0x005EE110, name = "CGRuneInfo::GetRuneLastUsedTime", size = 0x30 },
    { at = 0x005EE140, name = "CGRuneInfo::ComputeRuneRechargeTime", size = 0xA1 },
    { at = 0x005EE1F0, name = "CGRuneInfo::GetRuneRechargeTime", size = 0x41 },
    { at = 0x005EE240, name = "CGRuneInfo::SetPredictedRunes", size = 0x18E },
    { at = 0x005EE3D0, name = "CGRuneInfo::CountPredictedRunesOfType", size = 0x63 },
    { at = 0x005EE440, name = "CGRuneInfo::ResyncRunes", size = 0xDE },
    { at = 0x005EE520, name = "CGRuneInfo::AddRunePower", size = 0x8A },
    { at = 0x005EE5B0, name = "CGRuneInfo::HasRunesForSpell", size = 0x222 },
    { at = 0x005EE7E0, name = "CGRuneInfo::ComputeRuneSpellCooldown", size = 0x255 },
  },
  globals = {
    { at = 0x00C24304, name = "CGRuneInfo::m_runes" },
    { at = 0x00C24324, name = "CGRuneInfo::m_baseRunes" },
    { at = 0x00C24344, name = "CGRuneInfo::m_runeCooldowns" },
    { at = 0x00C24364, name = "CGRuneInfo::m_runeLastUsed" },
    { at = 0x00C24384, name = "CGRuneInfo::m_numRunes" },
    { at = 0x00C24388, name = "CGRuneInfo::m_predictedRunes" },
  },
}
