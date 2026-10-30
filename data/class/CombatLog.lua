-- CombatLog in Wow.exe 3.3.5a (build 12340, x86).
return {
  functions = {
    { at = 0x0050EBE0, name = "CombatLog::GetSpellLogLinkInfo", size = 0x117 },
    { at = 0x006CE2B0, name = "CombatLog::HandleSpellRemoveLog", size = 0x100 },
    { at = 0x006D3090, name = "CombatLog::HandleSpellLogMiss", size = 0x16E, conv = "regparm", regs = { "edi" }, ret = "int32_t", params = { "void* msg", "int32_t time_offset" } },
    { at = 0x006D3220, name = "CombatLog::HandleSpellLogExecute", size = 0x502 },
    { at = 0x006D3840, name = "CombatLog::HandleSpellNonMeleeDamageLog", size = 0x3C4, conv = "regparm", regs = { "eax" }, ret = "int32_t", params = { "void* msg", "int32_t time_offset" } },
    { at = 0x006D3C30, name = "CombatLog::HandleSpellHealLog", size = 0x195, conv = "regparm", regs = { "eax" }, ret = "int32_t", params = { "void* msg", "int32_t time_offset" } },
    { at = 0x006D3DF0, name = "CombatLog::HandleSpellLogEnergizeLog", size = 0xF7, conv = "regparm", regs = { "eax" }, ret = "int32_t", params = { "void* msg", "int32_t time_offset" } },
    { at = 0x00750500, name = "CombatLog::QueueMissedSpellText", size = 0x15C },
    { at = 0x007522A0, name = "CombatLog::AddSpellCastEntry", size = 0xA0 },
    { at = 0x00752340, name = "CombatLog::AddSpellResurrectEntry", size = 0x86 },
    { at = 0x00752520, name = "CombatLog::AddSpellDamageEntry", size = 0xB8 },
    { at = 0x007525E0, name = "CombatLog::AddSpellExecuteEntry", size = 0x94 },
    { at = 0x00752680, name = "CombatLog::AddSpellEnergizeEntry", size = 0x86 },
    { at = 0x00752930, name = "CombatLog::AddAuraReplacedEntry", size = 0x106 },
    { at = 0x00752A40, name = "CombatLog::AddSpellRemoveEntry", size = 0x15C },
    { at = 0x007531F0, name = "CombatLog::HandlePeriodicAuraLog", size = 0x513, conv = "cdecl", ret = "int32_t", params = { "void* msg", "int32_t time_offset" } },
  },
}
