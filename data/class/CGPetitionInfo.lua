-- CGPetitionInfo in Wow.exe 3.3.5a (build 12340, x86).
return {
  functions = {
    { at = 0x005CE9F0, name = "CGPetitionInfo::ShutdownGame", size = 0xC },
    { at = 0x005CEA60, name = "CGPetitionInfo::SetPetitionStats", size = 0x59 },
    { at = 0x005CEC40, name = "CGPetitionInfo::InitializeGame", size = 0x15 },
    { at = 0x005CEC60, name = "CGPetitionInfo::ClearSignatures", size = 0x79 },
    { at = 0x005CEEF0, name = "CGPetitionInfo::SetPetition", size = 0x12D },
    { at = 0x005CF580, name = "CGPetitionInfo::EnterWorld", size = 0x88 },
    { at = 0x005CF610, name = "CGPetitionInfo::LeaveWorld", size = 0x37 },
    { at = 0x005CF650, name = "CGPetitionInfo::SetSignatures", size = 0xB6 },
    { at = 0x005CF710, name = "CGPetitionInfo::AddSignature", size = 0x116 },
  },
  globals = {
    { at = 0x00C22B20, name = "CGPetitionInfo::m_petitionGUID" },
    { at = 0x00C22B28, name = "CGPetitionInfo::m_petitionItem" },
    { at = 0x00C22B30, name = "CGPetitionInfo::m_petitionId" },
    { at = 0x00C22B34, name = "CGPetitionInfo::m_signed" },
    { at = 0x00C22B38, name = "CGPetitionInfo::m_numPetitionNames" },
    { at = 0x00C22B3C, name = "CGPetitionInfo::m_pendingNameQueries" },
    { at = 0x00C22B40, name = "CGPetitionInfo::m_petition" },
    { at = 0x00C22B44, name = "CGPetitionInfo::m_signers" },
  },
}
