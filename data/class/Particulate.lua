-- Particulate in Wow.exe 3.3.5a (build 12340, x86).
return {
  functions = {
    { at = 0x0079B340, name = "Particulate::~Particulate", size = 0x12 },
    { at = 0x0079B360, name = "Particulate::SetScale", size = 0x10, conv = "thiscall", ret = "void", params = { "void* self", "float arg1" } },
    { at = 0x0079B8E0, name = "Particulate::InitParticles", size = 0x142, conv = "thiscall", ret = "void", params = { "void* self", "uint32_t arg1" } },
    { at = 0x0079BCC0, name = "Particulate::InitMovement", size = 0x184 },
    { at = 0x0079BE50, name = "Particulate::ComputeMovement", size = 0xEB },
    { at = 0x0079BF40, name = "Particulate::Update", size = 0x1C6 },
    { at = 0x0079CA70, name = "Particulate::Render", size = 0x4CC },
    { at = 0x0079DFF0, name = "Particulate::SetTexture", size = 0x90 },
    { at = 0x0079E100, name = "Particulate::Particulate", size = 0x91 },
  },
}
