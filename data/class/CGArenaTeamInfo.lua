-- CGArenaTeamInfo in Wow.exe 3.3.5a (build 12340, x86).
return {
  functions = {
    { at = 0x005A1F00, name = "CGArenaTeamInfo::GetArenaTeam", size = 0x21 },
    { at = 0x005A28E0, name = "CGArenaTeamInfo::UpdateRoster", size = 0x43 },
    { at = 0x005A2B80, name = "CGArenaTeamInfo::SelectMember", size = 0x4F },
    { at = 0x005A2E10, name = "CGArenaTeamInfo::SetRosterShowOffline", size = 0x67 },
    { at = 0x005A2E80, name = "CGArenaTeamInfo::SortRoster", size = 0xB7 },
    { at = 0x005A2F40, name = "CGArenaTeamInfo::GetSelectedMemberIndex", size = 0x75 },
    { at = 0x005A3600, name = "CGArenaTeamInfo::QueryRoster", size = 0xF1 },
    { at = 0x005A3700, name = "CGArenaTeamInfo::UpdateTeams", size = 0xAF },
    { at = 0x005A37B0, name = "CGArenaTeamInfo::CheckPersonalAndTeamRating", size = 0xAD },
    { at = 0x005A3DC0, name = "CGArenaTeamInfo::EnterWorld", size = 0x9 },
    { at = 0x005A3DD0, name = "CGArenaTeamInfo::ShutdownGame", size = 0x35 },
    { at = 0x005A40E0, name = "CGArenaTeamInfo::InitializeGame", size = 0xD3 },
  },
  globals = {
    { at = 0x00ACF834, name = "CGArenaTeamInfo::m_showOffline" },
    { at = 0x00C0F7F0, name = "CGArenaTeamInfo::m_nextAllowedQuery" },
    { at = 0x00C0F7FC, name = "CGArenaTeamInfo::m_sortOrder" },
    { at = 0x00C0F838, name = "CGArenaTeamInfo::m_selectedMember" },
    { at = 0x00C0F840, name = "CGArenaTeamInfo::m_arenaTeams" },
  },
}
