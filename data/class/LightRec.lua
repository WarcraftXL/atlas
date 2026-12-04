-- LightRec in Wow.exe 3.3.5a (build 12340, x86).
return {
  functions = {
    { at = 0x008BDFE0, name = "LightRec::GetFilename", size = 0x6 },
    { at = 0x008BDFF0, name = "LightRec::Read", size = 0x107 },
  },
  structs = {
    { name = "LightRec", size = 0x3C,
      fields = {
        { off = 0x0, name = "m_id", type = "i32", size = 0x4 },
        { off = 0x4, name = "m_continentID", type = "i32", size = 0x4, witness = 0x008BDFF0 },
        { off = 0x8, name = "m_gameCoords", type = "f32[3]", size = 0xC, witness = 0x008BDFF0 },
        { off = 0x14, name = "m_gameFalloff", type = "f32[2]", size = 0x8, witness = 0x008BDFF0 },
        { off = 0x1C, name = "m_lightParamsID", type = "i32[8]", size = 0x20 },
      },
    },
  },
}
