-- CAsyncObject in Wow.exe 3.3.5a (build 12340, x86).
return {
  functions = {
    { at = 0x004B50A0, name = "CAsyncObject::IsPending", size = 0x1B },
  },
  structs = {
    { name = "CAsyncObject", size = 0x30,
      fields = {
        { off = 0x0, name = "m_file" },
        { off = 0x4, name = "m_buffer" },
        { off = 0x8, name = "m_size" },
        { off = 0xC, name = "m_userArg" },
        { off = 0x10, name = "m_userPostloadCallback" },
      },
    },
  },
}
