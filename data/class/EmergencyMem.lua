-- EmergencyMem in Wow.exe 3.3.5a (build 12340, x86).
return {
  functions = {
    { at = 0x00682C40, name = "EmergencyMem::Unlock", size = 0x5, conv = "thiscall", ret = "void", params = { "void* self" } },
    { at = 0x00685E90, name = "EmergencyMem::Lock", size = 0x20, conv = "thiscall", ret = "void*", params = { "void* self", "uint32_t size" } },
  },
  structs = {
    { name = "EmergencyMem", size = 0x14,
      fields = {
        { off = 0x10, name = "m_lock" },
      },
    },
  },
}
