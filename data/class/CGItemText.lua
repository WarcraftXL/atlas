-- CGItemText in Wow.exe 3.3.5a (build 12340, x86).
return {
  functions = {
    { at = 0x00589DC0, name = "CGItemText::InitializeGame", size = 0x89 },
    { at = 0x00589E50, name = "CGItemText::ShutdownGame", size = 0x37 },
    { at = 0x00589E90, name = "CGItemText::DisplayText", size = 0x273 },
    { at = 0x0058A1A0, name = "CGItemText::SetItem", size = 0x253 },
    { at = 0x0058A430, name = "CGItemText::LeaveWorld", size = 0x1F },
    { at = 0x0058A450, name = "CGItemText::ItemTextCallback", size = 0x2E },
  },
  globals = {
    { at = 0x00BFA9F8, name = "CGItemText::m_hasItemText" },
    { at = 0x00BFAA00, name = "CGItemText::m_text" },
    { at = 0x00BFC940, name = "CGItemText::m_currentPage" },
    { at = 0x00BFC948, name = "CGItemText::m_itemGUID" },
    { at = 0x00BFC958, name = "CGItemText::m_pages" },
  },
}
