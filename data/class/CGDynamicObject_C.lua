-- CGDynamicObject_C in Wow.exe 3.3.5a (build 12340, x86).
return {
  functions = {
    { at = 0x00704910, name = "CGDynamicObject_C::SetFrameOfReference", size = 0x2A },
    { at = 0x00704940, name = "CGDynamicObject_C::Disable", size = 0x4A },
    { at = 0x00704990, name = "CGDynamicObject_C::Reenable", size = 0x38 },
    { at = 0x007049D0, name = "CGDynamicObject_C::ShouldRender", size = 0x2F },
    { at = 0x00704A70, name = "CGDynamicObject_C::HandleOutOfRange", size = 0x7F },
    { at = 0x00704B30, name = "CGDynamicObject_C::GetVisualEffectNameRec", size = 0xFA },
    { at = 0x00704C30, name = "CGDynamicObject_C::HandleAnimEvent", size = 0x8C },
    { at = 0x00704CC0, name = "CGDynamicObject_C::GetMatrix", size = 0xC4 },
    { at = 0x00704D90, name = "CGDynamicObject_C::ModelLoaded", size = 0x18C },
    { at = 0x00704F60, name = "CGDynamicObject_C::ObjectVisKitProc", size = 0x17D },
    { at = 0x007050E0, name = "CGDynamicObject_C::PostReenable", size = 0x1B },
    { at = 0x00705100, name = "CGDynamicObject_C::GetModelFileName", size = 0xAE },
    { at = 0x007051B0, name = "CGDynamicObject_C::UpdateDisplay", size = 0x7E },
    { at = 0x00705230, name = "CGDynamicObject_C::PostInit", size = 0x16C },
    { at = 0x007053A0, name = "CGDynamicObject_C::CGDynamicObject_C", size = 0x12C },
    { at = 0x007054D0, name = "CGDynamicObject_C::GetScale", size = 0x7 },
    { at = 0x007054E0, name = "CGDynamicObject_C::~CGDynamicObject_C", size = 0xF4 },
    { at = 0x007055E0, name = "CGDynamicObject_C::~CGDynamicObject_C", size = 0x2B },
    { at = 0x007064E0, name = "CGDynamicObject_C::GetPosition", size = 0x1E },
    { at = 0x00706500, name = "CGDynamicObject_C::GetRawPosition", size = 0x24 },
    { at = 0x00706550, name = "CGDynamicObject_C::GetRawFacing", size = 0x7 },
    { at = 0x00706560, name = "CGDynamicObject_C::GetTransportGUID", size = 0xD, aka = { "CGGameObject_C::GetTransportGUID" } },
  },
  structs = {
    { name = "CGDynamicObject_C", size = 0x170,
      fields = {
        { off = 0xD0, name = "m_dynamicObject" },
      },
    },
  },
}
