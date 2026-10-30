-- CKBSetup in Wow.exe 3.3.5a (build 12340, x86).
return {
  functions = {
    { at = 0x00550E10, name = "CKBSetup::BeginLoading", size = 0x133 },
    { at = 0x00550F50, name = "CKBSetup::GetLanguage", size = 0x5B },
    { at = 0x00550FB0, name = "CKBSetup::GetCategoryNode", size = 0x5B },
    { at = 0x00551050, name = "CKBSetup::GetArticleHeader", size = 0x5B },
    { at = 0x00551100, name = "CKBSetup::_ComputeCachedData", size = 0xDE },
    { at = 0x005511E0, name = "CKBSetup::GetCategory", size = 0x62 },
    { at = 0x005520B0, name = "CKBSetup::GetSubCategory", size = 0x44 },
    { at = 0x00552100, name = "CKBSetup::_SendSuccessEvent", size = 0x19 },
    { at = 0x00552120, name = "CKBSetup::_SendFailureEvent", size = 0x19 },
  },
}
