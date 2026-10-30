-- CGGossipInfo in Wow.exe 3.3.5a (build 12340, x86).
return {
  functions = {
    { at = 0x0058A520, name = "CGGossipInfo::ShutdownGame", size = 0x22 },
    { at = 0x0058A550, name = "CGGossipInfo::SetGossip", size = 0x80 },
    { at = 0x0058A5D0, name = "CGGossipInfo::GetNumAvailableQuests", size = 0x83 },
    { at = 0x0058A660, name = "CGGossipInfo::GetAvailableQuest", size = 0x56 },
    { at = 0x0058A6C0, name = "CGGossipInfo::GetNumActiveQuests", size = 0x83 },
    { at = 0x0058A750, name = "CGGossipInfo::GetActiveQuest", size = 0x56 },
    { at = 0x0058A7B0, name = "CGGossipInfo::ClearOptions", size = 0x85 },
    { at = 0x0058AB20, name = "CGGossipInfo::LeaveWorld", size = 0x23 },
    { at = 0x0058AC30, name = "CGGossipInfo::SetGossipText", size = 0x2DB },
    { at = 0x0058AF10, name = "CGGossipInfo::SelectGossipOption", size = 0x157 },
    { at = 0x0058B070, name = "CGGossipInfo::SelectGossipAvailableQuest", size = 0xB0 },
    { at = 0x0058B120, name = "CGGossipInfo::SelectGossipActiveQuest", size = 0x88 },
    { at = 0x0058B6E0, name = "CGGossipInfo::InitializeGame", size = 0x37 },
  },
  globals = {
    { at = 0x00BFC968, name = "CGGossipInfo::m_quests" },
    { at = 0x00C00BE8, name = "CGGossipInfo::m_textPending" },
    { at = 0x00C00BF0, name = "CGGossipInfo::m_options" },
    { at = 0x00C00EF0, name = "CGGossipInfo::m_gossipText" },
    { at = 0x00C016F0, name = "CGGossipInfo::m_gossip" },
    { at = 0x00C016F8, name = "CGGossipInfo::m_gossipID" },
    { at = 0x00C016FC, name = "CGGossipInfo::m_gossipOptionsCount" },
  },
}
