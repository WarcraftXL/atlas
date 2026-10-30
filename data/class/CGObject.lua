-- CGObject in Wow.exe 3.3.5a (build 12340, x86).
return {
  functions = {
    { at = 0x004F4A10, name = "CGObject::TotalFieldsSaved", size = 0x6 },
    { at = 0x004F4A20, name = "CGObject::GetSavedIndexFromDataIndex", size = 0x28 },
  },
  globals = {
    { at = 0x00AC47D8, name = "CGObject::s_savedFields" },
  },
  structs = {
    { name = "CGObject", size = 0x18,
      fields = {
        { off = 0x4, name = "unused_0004", type = "u32", size = 0x4 },
        { off = 0x8, name = "m_obj", type = "ptr", size = 0x4 },
        { off = 0xC, name = "m_objMirror", type = "ptr", size = 0x4 },
        { off = 0x10, name = "m_heapIndex", type = "u32", size = 0x4 },
        { off = 0x14, name = "m_typeId", type = "u32", size = 0x4 },
      },
    },
  },
}
