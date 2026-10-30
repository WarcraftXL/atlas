-- Rain in Wow.exe 3.3.5a (build 12340, x86).
return {
  functions = {
    { at = 0x007840B0, name = "Rain::SetStormIntensity", size = 0x83 },
    { at = 0x00784140, name = "Rain::GetMotionBlurMatrix", size = 0x12F },
    { at = 0x00784270, name = "Rain::GetWindTiltFactor", size = 0x56 },
    { at = 0x007842D0, name = "Rain::RealizePacket", size = 0x109 },
    { at = 0x007843E0, name = "Rain::RealizePacket", size = 0x10D },
    { at = 0x00785140, name = "Rain::InitDrop", size = 0x4F7 },
    { at = 0x00785640, name = "Rain::UpdatePacket", size = 0x235 },
    { at = 0x00786A90, name = "Rain::CountActivePackets", size = 0x73 },
    { at = 0x00787CE0, name = "Rain::UpdatePackets", size = 0x3B0 },
    { at = 0x00789110, name = "Rain::~Rain", size = 0x98 },
    { at = 0x007891B0, name = "Rain::RenderPatterPacketsSW", size = 0x6F0 },
    { at = 0x007898A0, name = "Rain::RenderDropPacketsSW", size = 0x789 },
    { at = 0x0078A030, name = "Rain::RenderPatterPackets", size = 0x60F },
    { at = 0x0078A640, name = "Rain::RenderDropPackets", size = 0x7DD },
    { at = 0x0078AE20, name = "Rain::Render", size = 0x4A },
    { at = 0x0078CA90, name = "Rain::Rain", size = 0x29A },
  },
}
