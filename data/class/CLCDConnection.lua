-- CLCDConnection in Wow.exe 3.3.5a (build 12340, x86).
return {
  functions = {
    { at = 0x0095A3D0, name = "CLCDConnection::Shutdown", size = 0x27 },
    { at = 0x0095A400, name = "CLCDConnection::ConnectEx", size = 0x3C },
    { at = 0x0095A440, name = "CLCDConnection::Disconnect", size = 0x32 },
    { at = 0x0095A480, name = "CLCDConnection::IsConnected", size = 0xA },
    { at = 0x0095A4A0, name = "CLCDConnection::MonoOutput", size = 0x4 },
    { at = 0x0095A4B0, name = "CLCDConnection::OnDeviceRemoval", size = 0x30 },
    { at = 0x0095A4E0, name = "CLCDConnection::OnNotification", size = 0x68 },
    { at = 0x0095A550, name = "CLCDConnection::OnSoftButtonEvent", size = 0x58 },
    { at = 0x0095A5B0, name = "CLCDConnection::FreeMonoOutput", size = 0x1B },
    { at = 0x0095A5D0, name = "CLCDConnection::FreeColorOutput", size = 0x1B },
    { at = 0x0095A5F0, name = "CLCDConnection::Initialize", size = 0xCB },
    { at = 0x0095A6C0, name = "CLCDConnection::AllocColorOutput", size = 0x1E, aka = { "CLCDConnection::AllocMonoOutput" } },
    { at = 0x0095A6E0, name = "CLCDConnection::CLCDConnection", size = 0x45 },
    { at = 0x0095A730, name = "CLCDConnection::~CLCDConnection", size = 0xCF },
    { at = 0x0095A800, name = "CLCDConnection::~CLCDConnection", size = 0x2B },
    { at = 0x0095A830, name = "CLCDConnection::_OnNotificationCallback", size = 0xB8 },
    { at = 0x0095A8F0, name = "CLCDConnection::_OnSoftButtonsCallback", size = 0xB2 },
    { at = 0x0095A9B0, name = "CLCDConnection::OnDeviceArrival", size = 0x73 },
    { at = 0x0095AAB0, name = "CLCDConnection::InitializeConnection", size = 0x159 },
    { at = 0x0095AC10, name = "CLCDConnection::PopEvent", size = 0x8C },
    { at = 0x0095ACA0, name = "CLCDConnection::Update", size = 0xEB },
  },
  globals = {
    { at = 0x00DCE1A4, name = "CLCDConnection::g_lInitCount" },
  },
}
