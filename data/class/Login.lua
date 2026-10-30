-- Login in Wow.exe 3.3.5a (build 12340, x86).
return {
  functions = {
    { at = 0x00465520, name = "Login::OnlineIdle", size = 0x6 },
    { at = 0x00465530, name = "Login::GetCdKeys", size = 0x11 },
    { at = 0x00465550, name = "Login::GetFileStatus", size = 0xB0 },
    { at = 0x00465600, name = "Login::FileData", size = 0x11 },
    { at = 0x00465620, name = "Login::SetLogonCreds", size = 0x70 },
    { at = 0x00465690, name = "Login::SetRawAccountName", size = 0x1C },
    { at = 0x004656B0, name = "Login::~Login", size = 0x72 },
    { at = 0x00465730, name = "Login::IsReconnect", size = 0x4 },
    { at = 0x00465740, name = "Login::IsLoggedOn", size = 0x4 },
    { at = 0x00465750, name = "Login::~Login", size = 0x2B },
    { at = 0x004658D0, name = "Login::Login", size = 0x1E8 },
    { at = 0x00465F10, name = "Login::RealmListResult", size = 0x35, conv = "thiscall", ret = "void", params = { "void* self", "void* msg" } },
  },
  globals = {
    { at = 0x00B38CD4, name = "Login::s_fourCCprogramID" },
  },
}
