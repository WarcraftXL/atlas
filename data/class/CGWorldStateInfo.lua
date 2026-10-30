-- CGWorldStateInfo in Wow.exe 3.3.5a (build 12340, x86).
return {
  functions = {
    { at = 0x00548570, name = "CGWorldStateInfo::InitializeGame", size = 0x33 },
    { at = 0x005486E0, name = "CGWorldStateInfo::OnUITime", size = 0x1A },
    { at = 0x00548700, name = "CGWorldStateInfo::GetUITime", size = 0x13 },
    { at = 0x005487D0, name = "CGWorldStateInfo::ResetWorldStateUI", size = 0x11C },
    { at = 0x00548970, name = "CGWorldStateInfo::InitWorldStates", size = 0x42 },
    { at = 0x00548B20, name = "CGWorldStateInfo::ShutdownGame", size = 0x43 },
    { at = 0x00549440, name = "CGWorldStateInfo::SetWorldState", size = 0xB6 },
  },
  globals = {
    { at = 0x00BE8F40, name = "CGWorldStateInfo::m_nextUITimeUpdate" },
    { at = 0x00BE8F44, name = "CGWorldStateInfo::m_UITimeOffset" },
    { at = 0x00BE8F48, name = "CGWorldStateInfo::m_nextUpdateTime" },
    { at = 0x00BE8F4C, name = "CGWorldStateInfo::m_subAreaID" },
    { at = 0x00BE8F50, name = "CGWorldStateInfo::m_areaID" },
    { at = 0x00BE8F54, name = "CGWorldStateInfo::m_mapID" },
    { at = 0x00BE8F58, name = "CGWorldStateInfo::m_worldStates" },
    { at = 0x00BE8F80, name = "CGWorldStateInfo::m_worldStateUI" },
  },
}
