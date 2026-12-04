-- LightParamsRec in Wow.exe 3.3.5a (build 12340, x86).
return {
  functions = {
    { at = 0x008BD0C0, name = "LightParamsRec::Read", size = 0x126 },
    { at = 0x008BDFD0, name = "LightParamsRec::GetFilename", size = 0x6 },
  },
  structs = {
    { name = "LightParamsRec", size = 0x24,
      fields = {
        { off = 0x0, name = "m_id", type = "i32", size = 0x4 },
        { off = 0x4, name = "m_highlightSky", type = "i32", size = 0x4, witness = 0x008BD0C0 },
        { off = 0x8, name = "m_lightSkyboxID", type = "i32", size = 0x4, witness = 0x008BD0C0 },
        { off = 0xC, name = "m_cloudTypeID", type = "i32", size = 0x4, witness = 0x008BD0C0 },
        { off = 0x10, name = "m_glow", type = "f32", size = 0x4, witness = 0x008BD0C0 },
        { off = 0x14, name = "m_waterShallowAlpha", type = "f32", size = 0x4, witness = 0x008BD0C0 },
        { off = 0x18, name = "m_waterDeepAlpha", type = "f32", size = 0x4, witness = 0x008BD0C0 },
        { off = 0x1C, name = "m_oceanShallowAlpha", type = "f32", size = 0x4, witness = 0x008BD0C0 },
        { off = 0x20, name = "m_oceanDeepAlpha", type = "f32", size = 0x4 },
      },
    },
  },
}
