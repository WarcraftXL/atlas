-- CMapObjDefGroup in Wow.exe 3.3.5a (build 12340, x86).
return {
  functions = {
    { at = 0x007B3BE0, name = "CMapObjDefGroup::~CMapObjDefGroup", size = 0x1F6 },
    { at = 0x007B3DE0, name = "CMapObjDefGroup::CMapObjDefGroup", size = 0x11C },
    { at = 0x007B3F00, name = "CMapObjDefGroup::~CMapObjDefGroup", size = 0x2B },
    { at = 0x007B3F30, name = "CMapObjDefGroup::SelectLights", size = 0x15C },
    { at = 0x007B4090, name = "CMapObjDefGroup::UpdateLights", size = 0x5D, conv = "thiscall", ret = "void", params = { "void* self" } },
    { at = 0x007B40F0, name = "CMapObjDefGroup::Update", size = 0x73, conv = "thiscall", ret = "void", params = { "void* self", "uint32_t arg1" } },
    { at = 0x007B4170, name = "CMapObjDefGroup::SetSequence", size = 0x7B, conv = "thiscall", ret = "void", params = { "void* self", "uint32_t arg1", "uint32_t arg2", "uint32_t arg3" } },
    { at = 0x007B41F0, name = "CMapObjDefGroup::SetSequenceFinishedCallback", size = 0x73 },
    { at = 0x007B4270, name = "CMapObjDefGroup::SetEventCallback", size = 0x73, conv = "thiscall", ret = "void", params = { "void* self", "uint32_t arg1", "uint32_t arg2", "uint32_t arg3", "uint32_t arg4" } },
    { at = 0x007B42F0, name = "CMapObjDefGroup::IsAllLoaded", size = 0x5C },
  },
  structs = {
    { name = "CMapObjDefGroup", size = 0xC0,
      fields = {
        { off = 0x20, name = "m_parentLinkList.m_terminator.m_next" },
        { off = 0x24, name = "m_bbox", type = "rec:CAaBox", size = 0x18 },
        { off = 0x50, name = "m_groupNum" },
      },
    },
  },
}
