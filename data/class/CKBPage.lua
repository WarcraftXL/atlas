-- CKBPage in Wow.exe 3.3.5a (build 12340, x86).
return {
  functions = {
    { at = 0x00550A80, name = "CKBPage::UpdateLoadingQueue", size = 0x5A },
    { at = 0x00550AE0, name = "CKBPage::CKBPage", size = 0x26 },
    { at = 0x00550B10, name = "CKBPage::~CKBPage", size = 0x46 },
    { at = 0x00550B60, name = "CKBPage::_BeginLoading", size = 0x1B },
    { at = 0x00550B80, name = "CKBPage::LoadingCallback", size = 0x18F },
    { at = 0x00550D10, name = "CKBPage::_GetRoot", size = 0x27 },
    { at = 0x00550D40, name = "CKBPage::_GetInt", size = 0x36 },
    { at = 0x00550D80, name = "CKBPage::_GetBodyString", size = 0x1F },
    { at = 0x00550DA0, name = "CKBPage::_GetBodyBool", size = 0x63 },
    { at = 0x00551010, name = "CKBPage::_GetInt", size = 0x37 },
    { at = 0x005510B0, name = "CKBPage::_GetBool", size = 0x45 },
    { at = 0x005512B0, name = "CKBPage::_GetBool", size = 0x45 },
    { at = 0x00551300, name = "CKBPage::_GetInt", size = 0x47 },
    { at = 0x00551550, name = "CKBPage::_GetBodyInt", size = 0x4E },
    { at = 0x005515A0, name = "CKBPage::_GetBodyInt", size = 0x4E },
    { at = 0x005526D0, name = "CKBPage::~CKBPage", size = 0x64 },
    { at = 0x00552740, name = "CKBPage::Shutdown", size = 0x102 },
  },
  globals = {
    { at = 0x00BEA7F8, name = "CKBPage::s_pLoadingQueue_Head" },
  },
}
