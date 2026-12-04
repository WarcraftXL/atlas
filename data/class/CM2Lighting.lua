-- CM2Lighting in Wow.exe 3.3.5a (build 12340, x86).
return {
  functions = {
    { at = 0x004E2730, name = "CM2Lighting::Reset", size = 0x57 },
    { at = 0x00790440, name = "CM2Lighting::CM2Lighting", size = 0xD1 },
    { at = 0x007B0F10, name = "CM2Lighting::CM2Lighting", size = 0xE8 },
    { at = 0x008248C0, name = "CM2Lighting::CM2Lighting", size = 0xBE },
    { at = 0x00834900, name = "CM2Lighting::Initialize", size = 0x3E },
    { at = 0x00834940, name = "CM2Lighting::SetFog", size = 0x4C },
    { at = 0x00834990, name = "CM2Lighting::SetFog", size = 0x4B, conv = "thiscall", ret = "void", params = { "void* self", "const void* color", "float start", "float end", "float density" } },
    { at = 0x008349E0, name = "CM2Lighting::GetPointLight", size = 0x60, conv = "thiscall", ret = "int32_t", params = { "void* self", "uint32_t arg1", "void* arg2", "void* arg3", "void* arg4" } },
    { at = 0x00834D90, name = "CM2Lighting::AddAmbient", size = 0x24, conv = "thiscall", ret = "void", params = { "void* self", "const void* color" } },
    { at = 0x00834DC0, name = "CM2Lighting::AddDiffuse", size = 0x198, conv = "thiscall", ret = "void", params = { "void* self", "uint32_t arg1", "uint32_t arg2" } },
    { at = 0x00834F60, name = "CM2Lighting::AddLight", size = 0x136, conv = "thiscall", ret = "void", params = { "void* self", "uint32_t arg1" } },
    { at = 0x008350A0, name = "CM2Lighting::CameraSpace", size = 0x1D5, conv = "thiscall", ret = "void", params = { "void* self" } },
    { at = 0x00835280, name = "CM2Lighting::SetupSunlight", size = 0x143, conv = "thiscall", ret = "void", params = { "void* self" } },
    { at = 0x008353D0, name = "CM2Lighting::SetupGxLights", size = 0x1FC, conv = "thiscall", ret = "void", params = { "void* self", "uint32_t arg1" } },
    { at = 0x008355D0, name = "CM2Lighting::GetSunLight", size = 0x68, conv = "thiscall", ret = "uint32_t", params = { "void* self", "uint32_t arg1", "uint32_t arg2", "uint32_t arg3", "uint32_t arg4" } },
    { at = 0x00835750, name = "CM2Lighting::SetupGxFog", size = 0x1FE, conv = "thiscall", ret = "void", params = { "void* self" } },
  },
}
