-- CGStableInfo in Wow.exe 3.3.5a (build 12340, x86).
return {
  functions = {
    { at = 0x0050F500, name = "CGStableInfo::GetPet", size = 0x1F },
    { at = 0x005A0E00, name = "CGStableInfo::SelectPet", size = 0x3A },
    { at = 0x005A0E40, name = "CGStableInfo::GetSelectedPetIndex", size = 0x3A },
    { at = 0x005A0EC0, name = "CGStableInfo::EnterWorld", size = 0x2C },
    { at = 0x005A0EF0, name = "CGStableInfo::ShutdownGame", size = 0x18 },
    { at = 0x005A0F10, name = "CGStableInfo::CloseStables", size = 0x46 },
    { at = 0x005A1160, name = "CGStableInfo::LeaveWorld", size = 0x3D },
    { at = 0x005A1ED0, name = "CGStableInfo::InitializeGame", size = 0x26 },
  },
  globals = {
    { at = 0x00C0F480, name = "CGStableInfo::m_pets" },
    { at = 0x00C0F6C0, name = "CGStableInfo::m_stableMaster" },
    { at = 0x00C0F6C8, name = "CGStableInfo::m_numPets" },
    { at = 0x00C0F6CC, name = "CGStableInfo::m_numSlots" },
    { at = 0x00C0F6D0, name = "CGStableInfo::m_selectedPet" },
  },
}
