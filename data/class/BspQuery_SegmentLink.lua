-- BspQuery_SegmentLink in Wow.exe 3.3.5a (build 12340, x86).
return {
  functions = {
    { at = 0x007C6600, name = "BspQuery_SegmentLink::operator()", size = 0x102, conv = "thiscall", ret = "void", params = { "void* self", "uint16_t arg1" } },
    { at = 0x007C6710, name = "BspQuery_SegmentLink::GetHits", size = 0x7B, conv = "thiscall", ret = "bool", params = { "void* self", "void* arg1", "void* arg2", "void* arg3", "void* arg4" } },
    { at = 0x007C6790, name = "BspQuery_SegmentLink::GetFaceIndicesUsingCache", size = 0x495, conv = "thiscall", ret = "bool", params = { "void* self", "void* arg1", "void* arg2" } },
    { at = 0x007C77D0, name = "BspQuery_SegmentLink::BspQuery_SegmentLink", size = 0x10F, conv = "thiscall", ret = "void*", params = { "void* self", "void* arg1", "void* arg2", "void* arg3", "void* arg4", "float arg5", "float arg6" } },
  },
}
