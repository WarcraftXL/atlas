-- CM2Light in Wow.exe 3.3.5a (build 12340, x86).
return {
  functions = {
    { at = 0x008348D0, name = "CM2Light::Initialize", size = 0x22, conv = "thiscall", ret = "void", params = { "void* self", "void* arg1" } },
    { at = 0x00834A40, name = "CM2Light::CM2Light", size = 0x67 },
    { at = 0x00834AB0, name = "CM2Light::Unlink", size = 0x24 },
    { at = 0x00834AE0, name = "CM2Light::SetDirection", size = 0x63, conv = "thiscall", ret = "void", params = { "void* self", "void* arg1" } },
    { at = 0x00834B50, name = "CM2Light::GxLightSet", size = 0x114 },
    { at = 0x00834C70, name = "CM2Light::Link", size = 0x114, conv = "thiscall", ret = "void", params = { "void* self" } },
    { at = 0x00835640, name = "CM2Light::SetLightType", size = 0x43, conv = "thiscall", ret = "void", params = { "void* self", "uint32_t arg1" } },
    { at = 0x00835690, name = "CM2Light::SetPosition", size = 0x52, conv = "thiscall", ret = "void", params = { "void* self", "void* arg1" } },
    { at = 0x008356F0, name = "CM2Light::SetVisible", size = 0x5C, conv = "thiscall", ret = "void", params = { "void* self", "int32_t arg1" } },
  },
}
