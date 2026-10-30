-- CGTutorial in Wow.exe 3.3.5a (build 12340, x86).
return {
  functions = {
    { at = 0x00530140, name = "CGTutorial::GetNextCompletedTutorial", size = 0x46 },
    { at = 0x00530190, name = "CGTutorial::GetPrevCompletedTutorial", size = 0x40 },
    { at = 0x00530300, name = "CGTutorial::SaveFlaggedTutorials", size = 0x93 },
    { at = 0x005303A0, name = "CGTutorial::LoadFlaggedTutorials", size = 0xA9 },
    { at = 0x00530450, name = "CGTutorial::FlagTutorial", size = 0xB3 },
    { at = 0x00530510, name = "CGTutorial::ClearTutorials", size = 0x112 },
    { at = 0x00530630, name = "CGTutorial::ResetTutorials", size = 0xC3 },
    { at = 0x00530840, name = "CGTutorial::TriggerTutorial", size = 0x8D },
    { at = 0x00530920, name = "CGTutorial::OnTutorialFlags", size = 0x96 },
  },
  globals = {
    { at = 0x00BD1AE0, name = "CGTutorial::m_tutorialShown" },
    { at = 0x00BD1AF0, name = "CGTutorial::m_tutorialFlags" },
  },
}
