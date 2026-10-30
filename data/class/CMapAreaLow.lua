-- CMapAreaLow in Wow.exe 3.3.5a (build 12340, x86).
return {
  functions = {
    { at = 0x007C06E0, name = "CMapAreaLow::CMapAreaLow", size = 0x64, conv = "thiscall", ret = "void", params = { "void* self" } },
  },
  structs = {
    { name = "CMapAreaLow", size = 0x5C,
      fields = {
        { off = 0x4, name = "m_bbox.b.x" },
        { off = 0x8, name = "m_bbox.b.y" },
        { off = 0xC, name = "m_bbox.b.z" },
        { off = 0x10, name = "m_bbox.t.x" },
        { off = 0x14, name = "m_bbox.t.y" },
        { off = 0x18, name = "m_bbox.t.z" },
        { off = 0x1C, name = "m_sphere.c.x" },
        { off = 0x20, name = "m_sphere.c.y" },
        { off = 0x24, name = "m_sphere.c.z" },
        { off = 0x28, name = "m_sphere.r" },
        { off = 0x2C, name = "m_topLeft.x" },
        { off = 0x30, name = "m_topLeft.y" },
        { off = 0x38, name = "m_index.x" },
        { off = 0x3C, name = "m_index.y" },
        { off = 0x40, name = "m_indexCount" },
        { off = 0x44, name = "m_heights" },
        { off = 0x48, name = "m_holes" },
      },
    },
  },
}
