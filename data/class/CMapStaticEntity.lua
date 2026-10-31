-- CMapStaticEntity in Wow.exe 3.3.5a (build 12340, x86).
return {
  functions = {
    { at = 0x00780CD0, name = "CMapStaticEntity::ModelLightingCallback", size = 0x14F, conv = "cdecl", ret = "void", params = { "uint32_t arg1", "uint32_t arg2", "uint32_t arg3" } },
    { at = 0x007A0B50, name = "CMapStaticEntity::CMapStaticEntity", size = 0xBA },
    { at = 0x007A0C10, name = "CMapStaticEntity::~CMapStaticEntity", size = 0x52 },
    { at = 0x007A13E0, name = "CMapStaticEntity::GetMapObjAndGroup", size = 0x9D, conv = "thiscall", ret = "uint32_t", params = { "void* self", "uint32_t arg1", "uint32_t arg2", "uint32_t arg3", "uint32_t arg4", "uint32_t arg5" } },
    { at = 0x007BD5A0, name = "CMapStaticEntity::ModelEventCallback", size = 0x300 },
    { at = 0x007C10C0, name = "CMapStaticEntity::SelectUnderwater", size = 0x81 },
    { at = 0x007C1730, name = "CMapStaticEntity::SelectLights", size = 0x39A },
    { at = 0x007C1AD0, name = "CMapStaticEntity::AdjustLightmap", size = 0x16A, conv = "thiscall", ret = "void", params = { "void* self", "void* arg1", "void* arg2", "uint32_t arg3", "void* arg4", "uint8_t arg5" } },
  },
  globals = {
    { at = 0x00ADEEBC, name = "CMapStaticEntity::s_characterAmbient" },
    { at = 0x00AEEDF0, name = "CMapStaticEntity::s_interiorSunDir" },
  },
}
