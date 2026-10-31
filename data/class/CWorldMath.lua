-- CWorldMath in Wow.exe 3.3.5a (build 12340, x86).
return {
  functions = {
    { at = 0x0079F6F0, name = "CWorldMath::MakeAaBox", size = 0x67 },
    { at = 0x007A61D0, name = "CWorldMath::ComputeAaBoxOutcode", size = 0x90, conv = "cdecl", ret = "int32_t", params = { "void* arg1", "void* arg2" } },
    { at = 0x007F9320, name = "CWorldMath::TransformAABoxInner", size = 0xAB },
    { at = 0x007F93D0, name = "CWorldMath::TransformAABox", size = 0x5B },
    { at = 0x007F9430, name = "CWorldMath::TransformAABox", size = 0x42, conv = "cdecl", ret = "void", params = { "void* arg1", "void* arg2", "void* arg3" } },
    { at = 0x007F9480, name = "CWorldMath::VectorIntersectAABox2", size = 0x1D0 },
    { at = 0x007F9650, name = "CWorldMath::ClipVertexListToPlane", size = 0x59D },
    { at = 0x007F9BF0, name = "CWorldMath::DistanceSquaredFromEdge", size = 0x9A },
    { at = 0x007F9C90, name = "CWorldMath::PointInPolygon", size = 0xED },
  },
}
