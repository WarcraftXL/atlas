-- BattlenetFileDownload in Wow.exe 3.3.5a (build 12340, x86).
return {
  functions = {
    { at = 0x006BAA50, name = "BattlenetFileDownload::GetStatus", size = 0xD3 },
    { at = 0x006BAB30, name = "BattlenetFileDownload::GetProgress", size = 0xB2 },
    { at = 0x006BABF0, name = "BattlenetFileDownload::StopDownload", size = 0x3C },
    { at = 0x006BAC30, name = "BattlenetFileDownload::CompleteDownload", size = 0x13C },
    { at = 0x006BAE80, name = "BattlenetFileDownload::BattlenetFileDownload", size = 0x5F },
    { at = 0x006BAEE0, name = "BattlenetFileDownload::GetReason", size = 0x1C, aka = { "GruntFileDownload::GetReason" } },
    { at = 0x006BAF00, name = "BattlenetFileDownload::Accepted", size = 0x7, aka = { "GruntFileDownload::Accepted" } },
    { at = 0x006BAF10, name = "BattlenetFileDownload::Initialize", size = 0x239 },
    { at = 0x006BB150, name = "BattlenetFileDownload::Destroy", size = 0x93 },
    { at = 0x006BB1F0, name = "BattlenetFileDownload::~BattlenetFileDownload", size = 0x4E },
  },
}
