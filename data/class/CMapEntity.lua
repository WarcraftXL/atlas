-- CMapEntity in Wow.exe 3.3.5a (build 12340, x86).
return {
  functions = {
    { at = 0x007A0D60, name = "CMapEntity::QueryInteriorLighting", size = 0x168 },
    { at = 0x007A0FE0, name = "CMapEntity::CMapEntity", size = 0xB8 },
    { at = 0x007A10A0, name = "CMapEntity::~CMapEntity", size = 0x77 },
    { at = 0x007A1120, name = "CMapEntity::~CMapEntity", size = 0x2B },
    { at = 0x007A1150, name = "CMapEntity::QueryCameraFog", size = 0x28C },
    { at = 0x007A1480, name = "CMapEntity::QueryInterior", size = 0x77 },
    { at = 0x007A1500, name = "CMapEntity::QueryMapObjZoneName", size = 0xA1, conv = "thiscall", ret = "void", params = { "void* self", "uint32_t arg1" } },
    { at = 0x007A15B0, name = "CMapEntity::QueryMapObjSubzoneName", size = 0x90 },
    { at = 0x007A1640, name = "CMapEntity::QueryMapObjAreaTable", size = 0xEF, conv = "thiscall", ret = "void", params = { "void* self", "uint32_t arg1", "uint32_t arg2", "uint32_t arg3" } },
    { at = 0x007A1730, name = "CMapEntity::QueryMapObjFileName", size = 0xA1, conv = "thiscall", ret = "void", params = { "void* self", "uint32_t arg1" } },
    { at = 0x007A17E0, name = "CMapEntity::QueryMapObjMinimap", size = 0xE6, conv = "thiscall", ret = "void", params = { "void* self", "uint32_t arg1", "uint32_t arg2", "uint32_t arg3", "uint32_t arg4", "uint32_t arg5" } },
    { at = 0x007A18D0, name = "CMapEntity::QueryMapObjIDs", size = 0xAE, conv = "thiscall", ret = "void", params = { "void* self", "uint32_t arg1", "uint32_t arg2", "uint32_t arg3" } },
    { at = 0x007A1980, name = "CMapEntity::QueryMapObjMatrix", size = 0xA6, conv = "thiscall", ret = "void", params = { "void* self", "uint32_t arg1", "uint32_t arg2" } },
    { at = 0x007A1A30, name = "CMapEntity::UpdateMapObjLiquid", size = 0xDA, conv = "thiscall", ret = "void", params = { "void* self" } },
    { at = 0x007A1B10, name = "CMapEntity::QueryLiquidSounds", size = 0xA3 },
    { at = 0x007A1E90, name = "CMapEntity::Tick", size = 0x1D4 },
  },
  structs = {
    { name = "CMapEntity", size = 0xD0,
      fields = {
        { off = 0x7C, name = "m_staticFlags", type = "u32", size = 0x4, witness = 0x0077F1E0 },
        { off = 0xBC, name = "m_liquidType", type = "u16", size = 0x2, witness = 0x0077F1E0 },
      },
    },
  },
}
