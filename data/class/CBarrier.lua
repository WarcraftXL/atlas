-- CBarrier in Wow.exe 3.3.5a (build 12340, x86).
return {
  functions = {
    { at = 0x0077F9A0, name = "CBarrier::SetViewerPos", size = 0x21 },
    { at = 0x0078F510, name = "CBarrier::Destroy", size = 0x5C },
    { at = 0x00792360, name = "CBarrier::AddBarrierConvexPoly", size = 0x476 },
    { at = 0x007944C0, name = "CBarrier::AddAxisAlignedWall", size = 0x201 },
    { at = 0x007946D0, name = "CBarrier::AddBarrier", size = 0x3F1, conv = "thiscall", ret = "void", params = { "void* self", "const void* box", "float radius" } },
    { at = 0x00794AD0, name = "CBarrier::AddBarrierMapObjDefGroup", size = 0x72, conv = "thiscall", ret = "void", params = { "void* self", "void* def_group", "float radius" } },
    { at = 0x00794B50, name = "CBarrier::Render", size = 0x8A6 },
    { at = 0x00799730, name = "CBarrier::Initialize", size = 0x95 },
  },
  globals = {
    { at = 0x00CD85F8, name = "CBarrier::s_sparkles" },
    { at = 0x00CD8608, name = "CBarrier::s_pattern" },
    { at = 0x00CD860C, name = "CBarrier::s_mask" },
  },
}
