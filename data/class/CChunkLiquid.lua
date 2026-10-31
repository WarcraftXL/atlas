-- CChunkLiquid in Wow.exe 3.3.5a (build 12340, x86).
return {
  functions = {
    { at = 0x007CDE10, name = "CChunkLiquid::Purge", size = 0x18, conv = "thiscall", ret = "void", params = { "void* self" } },
    { at = 0x007CDE30, name = "CChunkLiquid::UpdateResourcePurging", size = 0x42, conv = "thiscall", ret = "uint32_t", params = { "void* self" } },
    { at = 0x007CDE80, name = "CChunkLiquid::GetAaBox", size = 0x40, conv = "thiscall", ret = "void", params = { "void* self", "uint32_t arg1" } },
    { at = 0x007CDF80, name = "CChunkLiquid::CreateVertXY", size = 0x129, conv = "thiscall", ret = "void", params = { "void* self" } },
    { at = 0x007CE0B0, name = "CChunkLiquid::GetHeight", size = 0xCF, conv = "thiscall", ret = "uint32_t", params = { "void* self", "uint32_t arg1", "uint32_t arg2", "uint32_t arg3" } },
    { at = 0x007CE180, name = "CChunkLiquid::GetTileInfo", size = 0x68, conv = "thiscall", ret = "bool", params = { "void* self", "void* arg1", "void* arg2", "void* arg3", "void* arg4" } },
    { at = 0x007CE1F0, name = "CChunkLiquid::TileExists", size = 0x7F, conv = "thiscall", ret = "uint32_t", params = { "void* self", "uint32_t arg1", "uint32_t arg2" } },
    { at = 0x007CE270, name = "CChunkLiquid::BuildIndices", size = 0x11B },
    { at = 0x007CE390, name = "CChunkLiquid::BuildVertices", size = 0x18A, conv = "thiscall", ret = "void", params = { "void* chunk", "const void* mtx", "int stride", "uint8_t** pos", "uint8_t** nrm", "uint8_t** col", "uint8_t** uv0", "uint8_t** uv1" } },
    { at = 0x007CE520, name = "CChunkLiquid::GetSphere", size = 0xAC },
    { at = 0x007CE5D0, name = "CChunkLiquid::GetTris", size = 0x38B, conv = "thiscall", ret = "void", params = { "void* self", "uint32_t arg1", "uint32_t arg2", "uint32_t arg3", "uint32_t arg4" } },
    { at = 0x007CE960, name = "CChunkLiquid::GetTris", size = 0x211, conv = "thiscall", ret = "bool", params = { "void* self", "void* arg1", "void* arg2", "void* arg3" } },
    { at = 0x007CEB80, name = "CChunkLiquid::GetTris", size = 0xEE },
    { at = 0x007CEE10, name = "CChunkLiquid::CChunkLiquid", size = 0xD1, conv = "thiscall", ret = "void", params = { "void* self" } },
    { at = 0x007CEEF0, name = "CChunkLiquid::~CChunkLiquid", size = 0xD3 },
    { at = 0x007CF200, name = "CChunkLiquid::Batch", size = 0x58D, conv = "thiscall", ret = "void", params = { "void* self" } },
    { at = 0x007CF9A0, name = "CChunkLiquid::RenderPrep", size = 0x32, conv = "thiscall", ret = "void", params = { "void* self" } },
  },
  globals = {
    { at = 0x00D2DD2C, name = "CChunkLiquid::s_waveManager" },
    { at = 0x00D2DD30, name = "CChunkLiquid::s_waveManagerRefs" },
  },
  structs = {
    { name = "CChunkLiquid", size = 0x444,
      fields = {
        { off = 0x8, name = "m_vertexFormat" },
        { off = 0x34, name = "m_tileBegin.x" },
        { off = 0x38, name = "m_tileBegin.y" },
        { off = 0x3C, name = "m_tileEnd.x" },
        { off = 0x40, name = "m_tileEnd.y" },
      },
    },
  },
}
