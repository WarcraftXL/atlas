-- Sand in Wow.exe 3.3.5a (build 12340, x86).
return {
  functions = {
    { at = 0x00783FE0, name = "Sand::GetBoundingBox", size = 0x2D },
    { at = 0x00784580, name = "Sand::SetStormIntensity", size = 0x62 },
    { at = 0x00785EA0, name = "Sand::InitGrain", size = 0x36E },
    { at = 0x00786210, name = "Sand::UpdatePacket", size = 0x120 },
    { at = 0x00786B10, name = "Sand::CountActivePackets", size = 0x73, aka = { "Snow::CountActivePackets" } },
    { at = 0x00788660, name = "Sand::UpdatePackets", size = 0x2C7 },
    { at = 0x0078BAA0, name = "Sand::~Sand", size = 0x56 },
    { at = 0x0078BB00, name = "Sand::RenderPackets", size = 0x3D3 },
    { at = 0x0078BEE0, name = "Sand::RenderPacketsShader", size = 0x4F3 },
    { at = 0x0078C3E0, name = "Sand::Render", size = 0x3C },
    { at = 0x0078CF20, name = "Sand::Sand", size = 0x188 },
  },
}
