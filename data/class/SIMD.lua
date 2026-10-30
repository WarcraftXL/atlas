-- SIMD in Wow.exe 3.3.5a (build 12340, x86).
return {
  functions = {
    { at = 0x0083DE50, name = "SIMD::AllocA16", size = 0x32, conv = "cdecl", ret = "void*", params = { "uint32_t size", "const char* tag", "int line" } },
    { at = 0x0083DE90, name = "SIMD::FreeA16", size = 0x23, conv = "cdecl", ret = "void", params = { "void* ptr" } },
  },
}
