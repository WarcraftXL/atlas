-- HidDevice in Wow.exe 3.3.5a (build 12340, x86).
return {
  functions = {
    { at = 0x008C3000, name = "HidDevice::ReleaseHandles", size = 0x46 },
    { at = 0x008C3270, name = "HidDevice::ReadCompletion", size = 0x4E },
    { at = 0x008C32C0, name = "HidDevice::WriteCompletion", size = 0x2A },
    { at = 0x008C34B0, name = "HidDevice::Open", size = 0x1C2 },
    { at = 0x008C3680, name = "HidDevice::Write", size = 0x4B },
    { at = 0x008C36D0, name = "HidDevice::BeginRead", size = 0xF0 },
    { at = 0x008C37C0, name = "HidDevice::WriteEx", size = 0x6F },
    { at = 0x008C3830, name = "HidDevice::ReadLoop" },
    { at = 0x008C3930, name = "HidDevice::ThreadProc", size = 0x30 },
    { at = 0x008C3960, name = "HidDevice::WriteWait", size = 0x4F },
    { at = 0x008C3A10, name = "HidDevice::HidDevice", size = 0x61 },
    { at = 0x008C3A80, name = "HidDevice::HidDevice", size = 0x88 },
    { at = 0x008C3B10, name = "HidDevice::~HidDevice", size = 0x129 },
    { at = 0x008C3C40, name = "HidDevice::StartReadThread", size = 0xAE },
    { at = 0x008C3E40, name = "HidDevice::HidDevice", size = 0x1F6 },
    { at = 0x008C4040, name = "HidDevice::GetDeviceProperty", size = 0x15B },
    { at = 0x008C4250, name = "HidDevice::EnumerateInterface", size = 0x128 },
  },
}
