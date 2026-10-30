-- PENDINGCHAT in Wow.exe 3.3.5a (build 12340, x86).
return {
  functions = {
    { at = 0x00501710, name = "PENDINGCHAT::~PENDINGCHAT", size = 0x85, conv = "thiscall", ret = "void", params = { "void* self" } },
  },
  structs = {
    { name = "PENDINGCHAT", size = 0xD8,
      fields = {
        { off = 0x1C, name = "m_text" },
      },
    },
  },
}
