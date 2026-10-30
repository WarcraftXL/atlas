-- CGDuelInfo in Wow.exe 3.3.5a (build 12340, x86).
return {
  functions = {
    { at = 0x005CF830, name = "CGDuelInfo::ShutdownGame", size = 0x40 },
    { at = 0x005CF870, name = "CGDuelInfo::ProcessCountdown", size = 0x9B },
    { at = 0x005CFA10, name = "CGDuelInfo::LeaveWorld", size = 0x3B },
    { at = 0x005CFBD0, name = "CGDuelInfo::AcceptDuel", size = 0x7B },
    { at = 0x005CFC50, name = "CGDuelInfo::CancelDuel", size = 0x7B },
    { at = 0x005CFDD0, name = "CGDuelInfo::InitializeGame", size = 0x6A },
  },
  globals = {
    { at = 0x00C22B60, name = "CGDuelInfo::m_dueler" },
  },
}
