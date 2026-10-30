-- CGObjectData in Wow.exe 3.3.5a (build 12340, x86).
return {
  structs = {
    { name = "CGObjectData", size = 0x18,
      fields = {
        { off = 0x0, name = "m_guid", type = "rec:WOWGUID", size = 0x8 },
        { off = 0x8, name = "m_type", type = "u32", size = 0x4 },
        { off = 0xC, name = "m_entryID", type = "u32", size = 0x4 },
        { off = 0x10, name = "m_scale", type = "f32", size = 0x4 },
        { off = 0x14, name = "m_pad", type = "u32", size = 0x4 },
      },
    },
  },
}
