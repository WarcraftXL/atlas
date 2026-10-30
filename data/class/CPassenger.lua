-- CPassenger in Wow.exe 3.3.5a (build 12340, x86).
return {
  functions = {
    { at = 0x004F4230, name = "CPassenger::PostInit", size = 0x44 },
    { at = 0x004F4280, name = "CPassenger::Reenable", size = 0x1E },
    { at = 0x004F42A0, name = "CPassenger::GetFacing", size = 0x32 },
    { at = 0x004F42E0, name = "CPassenger::GetRawFacing", size = 0x32 },
    { at = 0x004F4460, name = "CPassenger::GetPosition", size = 0x9D },
    { at = 0x004F4500, name = "CPassenger::GetRawPosition", size = 0xAC },
    { at = 0x004F45B0, name = "CPassenger::GetRotation", size = 0x7A },
    { at = 0x004F4630, name = "CPassenger::GetRawFacingFromRotation", size = 0xAC },
    { at = 0x004F46E0, name = "CPassenger::RemoveFromTransportFinish", size = 0xC1 },
    { at = 0x004F47B0, name = "CPassenger::AddToTransport", size = 0x12B },
    { at = 0x004F48E0, name = "CPassenger::CPassenger", size = 0x45 },
    { at = 0x004F4930, name = "CPassenger::RemoveFromTransport", size = 0x3D },
    { at = 0x004F4970, name = "CPassenger::SetTransport", size = 0x9E },
  },
  structs = {
    { name = "CPassenger", size = 0x30,
      fields = {
        { off = 0x10, name = "m_position" },
        { off = 0x20, name = "m_facing" },
      },
    },
  },
}
