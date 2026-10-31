-- CWorldOcclusion in Wow.exe 3.3.5a (build 12340, x86).
return {
  functions = {
    { at = 0x0078F6A0, name = "CWorldOcclusion::UpdateBufferChunk", size = 0x259, conv = "cdecl", ret = "void", params = { "void* arg1", "void* arg2", "void* arg3", "int32_t arg4", "void* arg5", "int32_t arg6" } },
    { at = 0x0078F900, name = "CWorldOcclusion::UpdateBuffer", size = 0x1DD, conv = "cdecl", ret = "void", params = { "const float* points", "int count", "uint8_t mode" } },
    { at = 0x0078FC40, name = "CWorldOcclusion::QueryBuffer", size = 0x171 },
    { at = 0x0078FDC0, name = "CWorldOcclusion::QueryBuffer", size = 0x1D9, conv = "cdecl", ret = "uint32_t", params = { "void* bbox", "uint32_t mode" } },
    { at = 0x007CCDF0, name = "CWorldOcclusion::GetClipVolumeCount", size = 0x6 },
    { at = 0x007CCE00, name = "CWorldOcclusion::QueryVolumes", size = 0x193, conv = "cdecl", ret = "uint32_t", params = { "void* arg1" } },
    { at = 0x007CCFA0, name = "CWorldOcclusion::QueryVolumes", size = 0x194 },
    { at = 0x007CD4E0, name = "CWorldOcclusion::AddVolume", size = 0x361 },
    { at = 0x007CD910, name = "CWorldOcclusion::ClearVolumes", size = 0x19 },
  },
  globals = {
    { at = 0x00D2DCD8, name = "CWorldOcclusion::planeArray" },
    { at = 0x00D2DCE8, name = "CWorldOcclusion::clipVolumeArray" },
  },
}
