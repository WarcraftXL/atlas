-- HMAC in Wow.exe 3.3.5a (build 12340, x86).
return {
  functions = {
    { at = 0x00465780, name = "HMAC<T>::Finish", size = 0x4C },
    { at = 0x004668A0, name = "HMAC<T>::Init", size = 0x64 },
  },
}
