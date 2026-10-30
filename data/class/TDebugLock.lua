-- TDebugLock in Wow.exe 3.3.5a (build 12340, x86).
return {
  functions = {
    { at = 0x007749A0, name = "TDebugLock<T>::LockEntries", size = 0x4E },
    { at = 0x007749F0, name = "TDebugLock<T>::DumpEntries", size = 0xD4 },
    { at = 0x00774AD0, name = "TDebugLock<T>::LockEntries", size = 0x4E },
    { at = 0x00774B20, name = "TDebugLock<T>::DumpEntries", size = 0xD4 },
  },
  globals = {
    { at = 0x00CB49C8, name = "TDebugLock<T>::s_entries" },
    { at = 0x00CB5DC8, name = "TDebugLock<T>::s_entries" },
    { at = 0x00CB71C8, name = "TDebugLock<T>::s_freeEntry" },
    { at = 0x00CB71CC, name = "TDebugLock<T>::s_critsect" },
    { at = 0x00CB71EC, name = "TDebugLock<T>::s_lockList" },
    { at = 0x00CB71F0, name = "TDebugLock<T>::s_freeEntry" },
    { at = 0x00CB71F4, name = "TDebugLock<T>::s_critsect" },
    { at = 0x00CB7214, name = "TDebugLock<T>::s_lockList" },
  },
}
