-- IOUnit in Wow.exe 3.3.5a (build 12340, x86).
return {
  functions = {
    { at = 0x00426550, name = "IOUnit::Read", size = 0x25 },
    { at = 0x00426580, name = "IOUnit::Write", size = 0x21 },
    { at = 0x004265B0, name = "IOUnit::Flush", size = 0xA },
    { at = 0x004265C0, name = "IOUnit::GetFileSize", size = 0xE },
    { at = 0x004265D0, name = "IOUnit::SetFileSize", size = 0x19 },
    { at = 0x004265F0, name = "IOUnit::Win32Handle", size = 0xA },
    { at = 0x00430BE0, name = "IOUnit::~IOUnit", size = 0x22 },
    { at = 0x00430C10, name = "IOUnit::Release", size = 0x75 },
  },
}
