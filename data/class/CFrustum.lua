-- CFrustum in Wow.exe 3.3.5a (build 12340, x86).
return {
  functions = {
    { at = 0x00601650, name = "CFrustum::CFrustum", size = 0x185 },
    { at = 0x00790020, name = "CFrustum::operator=", size = 0x22E },
    { at = 0x007BA960, name = "CFrustum::InvertPlanes", size = 0x134 },
    { at = 0x007BAAA0, name = "CFrustum::SwapCorners", size = 0xF5 },
    { at = 0x00983990, name = "CFrustum::Extents", size = 0x43 },
    { at = 0x009839E0, name = "CFrustum::Cull", size = 0x7C, conv = "thiscall", ret = "uint32_t", params = { "void* frustum", "void* bbox" } },
    { at = 0x00983A60, name = "CFrustum::CullInv", size = 0x7C },
    { at = 0x00983AE0, name = "CFrustum::Translate", size = 0x233, conv = "thiscall", ret = "void", params = { "void* self", "void* arg1" } },
    { at = 0x00983D20, name = "CFrustum::Cull", size = 0x4F },
    { at = 0x00983D70, name = "CFrustum::Cull", size = 0xF1, conv = "thiscall", ret = "void", params = { "void* self", "void* arg1", "void* arg2" } },
    { at = 0x00983E70, name = "CFrustum::CalcPlanesFromCorners", size = 0xC9 },
    { at = 0x00983F40, name = "CFrustum::Transform", size = 0x65 },
    { at = 0x00983FB0, name = "CFrustum::Cull", size = 0x2F },
    { at = 0x00983FE0, name = "CFrustum::CFrustum", size = 0x257 },
    { at = 0x00984240, name = "CFrustum::CalcPlanesFromCorners", size = 0xD0 },
  },
}
