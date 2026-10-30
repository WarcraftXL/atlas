-- CGlueLoading in Wow.exe 3.3.5a (build 12340, x86).
return {
  functions = {
    { at = 0x004E68E0, name = "CGlueLoading::ComputeLoadProgress", size = 0x5B },
    { at = 0x004E6940, name = "CGlueLoading::Idle", size = 0x19E },
    { at = 0x004E6AE0, name = "CGlueLoading::StartLoad", size = 0xDA },
  },
  globals = {
    { at = 0x00B6B4A0, name = "CGlueLoading::m_loadStartTime" },
    { at = 0x00B6B4A4, name = "CGlueLoading::m_loadCompleteTime" },
    { at = 0x00B6B4A8, name = "CGlueLoading::m_loadState" },
    { at = 0x00B6B4AC, name = "CGlueLoading::m_startProgress" },
    { at = 0x00B6B4B0, name = "CGlueLoading::m_loadProgress" },
  },
}
