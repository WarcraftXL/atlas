-- The C runtime's functions and the compiler's helpers in Wow.exe 3.3.5a (build 12340, x86).
return {
  functions = {
    { at = 0x004011D0, name = "crt::vector_constructor_iterator", size = 0x27 },
    { at = 0x0040BB80, name = "crt::memset", size = 0x7A, conv = "cdecl", ret = "void*", params = { "void* dst", "int32_t value", "uint32_t count" } },
    { at = 0x0040C8FA, name = "crt::atexit", size = 0x12, conv = "cdecl", ret = "int32_t", params = { "void* fn" } },
    { at = 0x0040C947, name = "crt::_isnan", size = 0x2E },
    { at = 0x0040CA10, name = "crt::alloca_probe_16", size = 0x16 },
    { at = 0x0040CB10, name = "crt::memcpy", size = 0x365, conv = "cdecl", ret = "void*", params = { "void* dst", "const void* src", "uint32_t count" } },
    { at = 0x004144A0, name = "crt::strrchr", size = 0x2D, conv = "cdecl", ret = "char*", params = { "const char* text", "int32_t ch" } },
    { at = 0x0088CE30, name = "crt::floor", size = 0x121 },
  },
}
