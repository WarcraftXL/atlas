-- CGAchievementInfo in Wow.exe 3.3.5a (build 12340, x86).
return {
  functions = {
    { at = 0x005B0D50, name = "CGAchievementInfo::IsRealAchievement", size = 0x8A },
    { at = 0x005B0DE0, name = "CGAchievementInfo::IsCriteriaStat", size = 0xBA },
    { at = 0x005B0EA0, name = "CGAchievementInfo::BuildOutputString", size = 0x4E7 },
    { at = 0x005B1FA0, name = "CGAchievementInfo::SaveTrackedAchievements", size = 0x9F },
    { at = 0x005B24D0, name = "CGAchievementInfo::RemoveTrackedAchievement", size = 0x4C },
    { at = 0x005B2520, name = "CGAchievementInfo::UpdateCriteria", size = 0x3A9 },
    { at = 0x005B28D0, name = "CGAchievementInfo::UpdateAchievement", size = 0x1DB },
    { at = 0x005B2AB0, name = "CGAchievementInfo::UpdateInspectAchievement", size = 0x1FA },
    { at = 0x005B2CB0, name = "CGAchievementInfo::UpdateInspectCriteria", size = 0x2F1 },
    { at = 0x005B2FB0, name = "CGAchievementInfo::ReleaseInspect", size = 0x6E },
    { at = 0x005B37C0, name = "CGAchievementInfo::IsSupersededByCompleted", size = 0x7A },
    { at = 0x005B3840, name = "CGAchievementInfo::LoadTrackedAchievements", size = 0x98 },
    { at = 0x005B4F00, name = "CGAchievementInfo::ShutdownGame", size = 0x289 },
    { at = 0x005B6DF0, name = "CGAchievementInfo::InitializeGame", size = 0x3ED },
  },
  globals = {
    { at = 0x00C1F454, name = "CGAchievementInfo::m_showAchievementUI" },
    { at = 0x00C1F458, name = "CGAchievementInfo::m_inspect" },
  },
}
