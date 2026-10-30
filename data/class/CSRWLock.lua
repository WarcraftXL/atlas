-- CSRWLock in Wow.exe 3.3.5a (build 12340, x86).
return {
  functions = {
    { at = 0x00774660, name = "CSRWLock::Leave", size = 0x15 },
    { at = 0x00774820, name = "CSRWLock::CSRWLock", size = 0x44 },
    { at = 0x00774870, name = "CSRWLock::~CSRWLock", size = 0x61 },
    { at = 0x00774E80, name = "CSRWLock::Enter", size = 0x14 },
  },
}
