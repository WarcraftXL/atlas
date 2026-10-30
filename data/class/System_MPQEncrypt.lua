-- System_MPQEncrypt in Wow.exe 3.3.5a (build 12340, x86).
return {
  functions = {
    { at = 0x00426600, name = "System_MPQEncrypt::Decrypt", size = 0x62 },
    { at = 0x00426670, name = "System_MPQEncrypt::Encrypt", size = 0x64 },
    { at = 0x004266E0, name = "System_MPQEncrypt::Hash", size = 0x53 },
  },
  globals = {
    { at = 0x00AB7B90, name = "System_MPQEncrypt::s_cryptTable" },
    { at = 0x00AB8F90, name = "System_MPQEncrypt::s_hashChars" },
  },
}
