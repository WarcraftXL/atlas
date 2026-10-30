-- CRealmList in Wow.exe 3.3.5a (build 12340, x86).
return {
  functions = {
    { at = 0x004DE860, name = "CRealmList::SortRealms", size = 0xAB },
    { at = 0x004DE960, name = "CRealmList::SetPreferredInfo", size = 0x18B },
    { at = 0x004DF580, name = "CRealmList::Initialize", size = 0xEC },
    { at = 0x004DF670, name = "CRealmList::Shutdown", size = 0xA0 },
    { at = 0x004DF710, name = "CRealmList::UpdateList", size = 0x33A },
  },
  globals = {
    { at = 0x00AC4188, name = "CRealmList::m_selectedCategory" },
    { at = 0x00AC418C, name = "CRealmList::m_preferredCategory" },
    { at = 0x00B6B09C, name = "CRealmList::m_sortCriteria" },
    { at = 0x00B6B0BC, name = "CRealmList::m_avgLoad" },
    { at = 0x00B6B0C0, name = "CRealmList::m_stdDevLoad" },
    { at = 0x00B6B0C4, name = "CRealmList::m_categories" },
  },
}
