-- CStatus in Wow.exe 3.3.5a (build 12340, x86).
return {
  functions = {
    { at = 0x0047C0A0, name = "CStatus::Add", size = 0x4C },
    { at = 0x0047C0F0, name = "CStatus::IsEmpty", size = 0x17 },
    { at = 0x0047C110, name = "CStatus::GetErrorStr", size = 0xB4 },
    { at = 0x0047C1D0, name = "CStatus::GetErrorStrLen", size = 0x64 },
    { at = 0x0047C240, name = "CStatus::GetErrorStrAlloc", size = 0x4E },
    { at = 0x0047C290, name = "CStatus::Prepend", size = 0xCA },
    { at = 0x0047C360, name = "CStatus::Add", size = 0x108 },
    { at = 0x0047C500, name = "CStatus::~CStatus", size = 0x5E },
    { at = 0x0055F830, name = "CStatus::~CStatus", size = 0x2B },
  },
  globals = {
    { at = 0x009E2F6C, name = "CStatus::vftable" },
  },
}
