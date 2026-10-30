-- CGNamePlateFrame in Wow.exe 3.3.5a (build 12340, x86).
return {
  functions = {
    { at = 0x00715C30, name = "CGNamePlateFrame::GetNamePlateFocus", size = 0x6 },
    { at = 0x007254E0, name = "CGNamePlateFrame::GetNewNameplateFrame", size = 0x4B },
    { at = 0x0098E580, name = "CGNamePlateFrame::UpdateNameDisplay", size = 0x25 },
    { at = 0x0098E5B0, name = "CGNamePlateFrame::TriggerDamageFeedback", size = 0x31 },
    { at = 0x0098E6E0, name = "CGNamePlateFrame::UpdateEliteIcon", size = 0x5B },
    { at = 0x0098E740, name = "CGNamePlateFrame::UpdateRaidTargetDisplay", size = 0x98 },
    { at = 0x0098E7E0, name = "CGNamePlateFrame::HideCastBar", size = 0x64 },
    { at = 0x0098E910, name = "CGNamePlateFrame::OnGainFocus", size = 0x64 },
    { at = 0x0098E980, name = "CGNamePlateFrame::OnLoseFocus", size = 0x62 },
    { at = 0x0098E9F0, name = "CGNamePlateFrame::OnLayerUpdate", size = 0x433 },
    { at = 0x0098EE30, name = "CGNamePlateFrame::UpdateColorDisplay", size = 0xDA },
    { at = 0x0098EF10, name = "CGNamePlateFrame::UpdateLevelDisplay", size = 0x130 },
    { at = 0x0098F040, name = "CGNamePlateFrame::SetCastBarValues", size = 0x342 },
    { at = 0x0098F390, name = "CGNamePlateFrame::Initialize", size = 0x3F6 },
    { at = 0x0098F790, name = "CGNamePlateFrame::CGNamePlateFrame", size = 0x839 },
    { at = 0x00990030, name = "CGNamePlateFrame::~CGNamePlateFrame", size = 0x2B },
  },
  globals = {
    { at = 0x00DCEC44, name = "CGNamePlateFrame::s_namePlateHeap" },
  },
  structs = {
    { name = "CGNamePlateFrame", size = 0x300,
      fields = {
        { off = 0x2A8, name = "m_guid" },
      },
    },
  },
}
