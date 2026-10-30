-- CLCDOutput in Wow.exe 3.3.5a (build 12340, x86).
return {
  functions = {
    { at = 0x00959C80, name = "CLCDOutput::CLCDOutput", size = 0x44 },
    { at = 0x00959D10, name = "CLCDOutput::SetGfx", size = 0xD },
    { at = 0x00959D20, name = "CLCDOutput::Close", size = 0x28, aka = { "CLCDOutput::Shutdown" } },
    { at = 0x00959D50, name = "CLCDOutput::SetGlobalPage", size = 0xD },
    { at = 0x00959D60, name = "CLCDOutput::IsOpened", size = 0xA },
    { at = 0x00959D70, name = "CLCDOutput::HandleErrorFromAPI", size = 0x68 },
    { at = 0x00959DF0, name = "CLCDOutput::OnLCDButtonDown", size = 0x1B },
    { at = 0x00959E10, name = "CLCDOutput::OnLCDButtonUp", size = 0x1B },
    { at = 0x00959E30, name = "CLCDOutput::GetDeviceId", size = 0x4 },
    { at = 0x00959E40, name = "CLCDOutput::ResetDeviceType", size = 0x8 },
    { at = 0x00959E50, name = "CLCDOutput::HasDeviceType", size = 0x9 },
    { at = 0x00959E60, name = "CLCDOutput::OpenByType", size = 0x95 },
    { at = 0x00959F00, name = "CLCDOutput::ReOpenDeviceType", size = 0x13 },
    { at = 0x00959F20, name = "CLCDOutput::ShowPage", size = 0x5D },
    { at = 0x00959F80, name = "CLCDOutput::Draw", size = 0xA5 },
    { at = 0x0095A030, name = "CLCDOutput::OnSoftButtonEvent", size = 0x253 },
    { at = 0x0095A290, name = "CLCDOutput::~CLCDOutput", size = 0x4E },
    { at = 0x0095A2E0, name = "CLCDOutput::OnUpdate", size = 0xE2 },
  },
}
