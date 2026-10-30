-- SEFileSound in Wow.exe 3.3.5a (build 12340, x86).
return {
  functions = {
    { at = 0x0087A070, name = "SEFileSound::AbortNonBlockingLoad", size = 0xFE },
    { at = 0x0087B5F0, name = "SEFileSound::CompleteNonBlockingLoad", size = 0x573 },
    { at = 0x0087BDF0, name = "SEFileSound::~SEFileSound", size = 0x86 },
    { at = 0x0087BE80, name = "SEFileSound::IsReadyForRelease", size = 0x29 },
    { at = 0x0087C400, name = "SEFileSound::~SEFileSound", size = 0x2B },
    { at = 0x0087EBC0, name = "SEFileSound::SEFileSound", size = 0x123 },
  },
  globals = {
    { at = 0x00D43978, name = "SEFileSound::SEFileSound::s_seed" },
  },
}
