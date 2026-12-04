-- CMapBaseObj in Wow.exe 3.3.5a (build 12340, x86).
return {
  functions = {
    { at = 0x007D71D0, name = "CMapBaseObj::~CMapBaseObj", size = 0x88, conv = "thiscall", ret = "void", params = { "void* self" } },
    { at = 0x007D7260, name = "CMapBaseObj::CMapBaseObj", size = 0x33 },
    { at = 0x007D72A0, name = "CMapBaseObj::~CMapBaseObj", size = 0x2B },
  },
  structs = {
    { name = "CMapBaseObj", size = 0x24,
      fields = {
        { off = 0xC, name = "m_flags" },
        { off = 0x18, name = "m_parentLinkList" },
      },
    },
  },
}
