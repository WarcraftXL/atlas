-- CGInstanceEncounter_C in Wow.exe 3.3.5a (build 12340, x86).
return {
  functions = {
    { at = 0x005ED710, name = "CGInstanceEncounter_C::GetBoss", size = 0x2C },
    { at = 0x005ED740, name = "CGInstanceEncounter_C::GetNumBossSlots", size = 0x6 },
    { at = 0x005ED7B0, name = "CGInstanceEncounter_C::EngageUnit", size = 0xBE },
    { at = 0x005ED870, name = "CGInstanceEncounter_C::DisengageUnit", size = 0xBE },
    { at = 0x005EDB10, name = "CGInstanceEncounter_C::LeaveWorld", size = 0x57 },
    { at = 0x005EDB70, name = "CGInstanceEncounter_C::ClearExpiredTimers", size = 0x47 },
    { at = 0x005EDBC0, name = "CGInstanceEncounter_C::AddTimer", size = 0x90 },
    { at = 0x005EDC50, name = "CGInstanceEncounter_C::EnableObjective", size = 0xB6 },
    { at = 0x005EDD50, name = "CGInstanceEncounter_C::DisableObjective", size = 0x37 },
    { at = 0x005EDED0, name = "CGInstanceEncounter_C::EnterWorld", size = 0x1E },
  },
  globals = {
    { at = 0x00AD14BC, name = "CGInstanceEncounter_C::m_timers" },
    { at = 0x00AD14C8, name = "CGInstanceEncounter_C::m_objectives" },
    { at = 0x00C242F8, name = "CGInstanceEncounter_C::m_units" },
  },
}
