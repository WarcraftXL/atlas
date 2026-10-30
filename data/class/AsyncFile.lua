-- AsyncFile in Wow.exe 3.3.5a (build 12340, x86).
return {
  functions = {
    { at = 0x004B9950, name = "AsyncFile::EnterQueueLock", size = 0x14 },
    { at = 0x004B9970, name = "AsyncFile::LeaveQueueLock", size = 0x15 },
    { at = 0x004B9EA0, name = "AsyncFile::Cancel", size = 0x9F, conv = "cdecl", ret = "uint32_t", params = { "uint32_t arg1", "uint32_t arg2" } },
  },
}
