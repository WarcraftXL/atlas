-- CGxMatrixStack in Wow.exe 3.3.5a (build 12340, x86).
return {
  functions = {
    { at = 0x0057C340, name = "CGxMatrixStack::Identity", size = 0x57, conv = "thiscall", ret = "void", params = { "void* self" } },
    { at = 0x00683B90, name = "CGxMatrixStack::CGxMatrixStack", size = 0x150 },
  },
  structs = {
    { name = "CGxMatrixStack", size = 0x118,
      fields = {
        { off = 0x0, name = "m_level", type = "u32", size = 0x4 },
        { off = 0x4, name = "m_dirty", type = "i8", size = 0x1 },
        { off = 0x5, name = "unused_0005", type = "u8[3]", size = 0x3 },
        { off = 0x8, name = "m_mtx", type = "rec:C44Matrix[4]", size = 0x100 },
        { off = 0x108, name = "m_flags", type = "u32[4]", size = 0x10 },
      },
    },
  },
}
