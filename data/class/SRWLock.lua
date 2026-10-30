-- SRWLock in Wow.exe 3.3.5a (build 12340, x86).
return {
  functions = {
    { at = 0x007741D0, name = "SRWLock::IInitialize", size = 0xF1 },
    { at = 0x007742D0, name = "SRWLock::IDestroy", size = 0x86 },
    { at = 0x00774360, name = "SRWLock::IAllocEvent", size = 0xA7 },
    { at = 0x00774410, name = "SRWLock::IFreeEvent", size = 0xDF },
    { at = 0x007744F0, name = "SRWLock::IAddWaiter", size = 0x60 },
    { at = 0x00774550, name = "SRWLock::IRemoveWaiter", size = 0x56 },
    { at = 0x007745B0, name = "SRWLock::SURWLockLeave", size = 0x6F },
    { at = 0x00774CA0, name = "SRWLock::SUNNLockEnter", size = 0xFD },
    { at = 0x00774DA0, name = "SRWLock::SURWLockEnter", size = 0xD9 },
  },
}
