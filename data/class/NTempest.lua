-- NTempest in Wow.exe 3.3.5a (build 12340, x86).
return {
  functions = {
    { at = 0x0078F3E0, name = "NTempest::Distance", size = 0x99 },
    { at = 0x007B4830, name = "NTempest::DistanceSquared", size = 0x87 },
    { at = 0x007B48C0, name = "NTempest::DistanceSquared", size = 0x99, conv = "cdecl", ret = "float", params = { "const void* box", "const void* point" } },
    { at = 0x00982A40, name = "NTempest::HitBoundingBox", size = 0x1CB },
    { at = 0x00982C10, name = "NTempest::Intersect2dBoxSphere", size = 0x320 },
    { at = 0x00982F30, name = "NTempest::Intersect", size = 0x43 },
    { at = 0x00982F80, name = "NTempest::Intersect2d", size = 0x24 },
    { at = 0x00982FB0, name = "NTempest::Intersect", size = 0x11B, conv = "cdecl", ret = "bool", params = { "void* arg1", "void* arg2", "void* arg3", "void* arg4", "float arg5" } },
    { at = 0x009830D0, name = "NTempest::Intersect", size = 0x3BD, conv = "cdecl", ret = "bool", params = { "void* arg1", "void* arg2", "uint32_t arg3", "uint32_t arg4" } },
    { at = 0x00983490, name = "NTempest::Intersect", size = 0x219, conv = "cdecl", ret = "bool", params = { "void* arg1", "void* arg2", "void* arg3", "void* arg4", "void* arg5", "float arg6" } },
    { at = 0x009836B0, name = "NTempest::Intersect", size = 0x217, conv = "cdecl", ret = "bool", params = { "void* arg1", "void* arg2", "void* arg3", "void* arg4", "void* arg5", "float arg6" } },
    { at = 0x00984CE0, name = "NTempest::DistanceSquared", size = 0xC9 },
    { at = 0x00984DB0, name = "NTempest::DistanceFromPolygonEdge", size = 0x91, conv = "cdecl", ret = "float", params = { "void* arg1", "void* arg2", "uint32_t arg3" } },
    { at = 0x00984E50, name = "NTempest::DistanceFromPolygon", size = 0x106 },
  },
}
