-- CGxPool in Wow.exe 3.3.5a (build 12340, x86).
return {
  functions = {
    { at = 0x00685C00, name = "CGxPool::UnlinkBuf", size = 0x53 },
    { at = 0x00687740, name = "CGxPool::~CGxPool", size = 0x7D },
    { at = 0x00688230, name = "CGxPool::Invalidate", size = 0x21, conv = "thiscall", ret = "void", params = { "void* self" } },
    { at = 0x00688260, name = "CGxPool::Discard", size = 0x24, conv = "thiscall", ret = "void", params = { "void* self" } },
  },
  structs = {
    { name = "CGxPool", size = 0x34,
      fields = {
        { off = 0x8, name = "m_target", type = "u32", size = 0x4 },
        { off = 0xC, name = "m_usage", type = "u32", size = 0x4 },
        { off = 0x10, name = "m_size", type = "i32", size = 0x4 },
        { off = 0x14, name = "m_apiSpecific", type = "ptr", size = 0x4 },
        { off = 0x18, name = "m_mem", type = "ptr", size = 0x4 },
        { off = 0x1C, name = "m_offset", type = "i32", size = 0x4 },
        { off = 0x20, name = "m_bufList", type = "tmpl:TSList<CGxBuf>", size = 0xC },
        { off = 0x2C, name = "m_hint", type = "u32", size = 0x4 },
        { off = 0x30, name = "m_name", type = "ptr", size = 0x4 },
      },
    },
  },
}
