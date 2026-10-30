-- StreamingManager in Wow.exe 3.3.5a (build 12340, x86).
return {
  functions = {
    { at = 0x0041E280, name = "StreamingManager::GetNextState", size = 0x40 },
    { at = 0x0041E2C0, name = "StreamingManager::AdvanceState", size = 0xF0 },
    { at = 0x0041E3B0, name = "StreamingManager::Shutdown", size = 0x55 },
    { at = 0x0041F460, name = "StreamingManager::GetBaseFraction", size = 0xCD },
    { at = 0x0041F530, name = "StreamingManager::GetLoadFraction", size = 0xEB },
    { at = 0x00420570, name = "StreamingManager::~StreamingManager", size = 0x13D },
    { at = 0x00420770, name = "StreamingManager::StreamingManager", size = 0x151 },
    { at = 0x00420D50, name = "StreamingManager::CreateEntry", size = 0x1A7 },
    { at = 0x00420F00, name = "StreamingManager::SelectEntry", size = 0x1F8 },
    { at = 0x00421100, name = "StreamingManager::Run", size = 0x29B },
    { at = 0x004213A0, name = "StreamingManager::IsBaseDataReady", size = 0xE2 },
    { at = 0x00421490, name = "StreamingManager::IsRaceDataReady", size = 0x100 },
  },
}
