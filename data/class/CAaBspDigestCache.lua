-- CAaBspDigestCache in Wow.exe 3.3.5a (build 12340, x86).
return {
  functions = {
    { at = 0x0079AE10, name = "CAaBspDigestCache::RemoveEntry", size = 0x62 },
    { at = 0x0079AE80, name = "CAaBspDigestCache::GenerateDigest", size = 0x1E9, conv = "thiscall", ret = "void", params = { "void* self", "void* arg1", "void* arg2", "void* arg3", "void* arg4", "void* arg5", "void* arg6" } },
    { at = 0x0079B160, name = "CAaBspDigestCache::CAaBspDigestCache", size = 0x56 },
    { at = 0x0079B1C0, name = "CAaBspDigestCache::Reset", size = 0x28, conv = "thiscall", ret = "uint32_t", params = { "void* self" } },
    { at = 0x0079B1F0, name = "CAaBspDigestCache::GetDigest", size = 0xB3, conv = "thiscall", ret = "void*", params = { "void* self", "void* arg1", "void* arg2", "void* arg3", "void* arg4", "void* arg5" } },
  },
  globals = {
    { at = 0x00CDF7BC, name = "CAaBspDigestCache::s_digestReplaceIndex" },
  },
}
