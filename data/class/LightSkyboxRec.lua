-- LightSkyboxRec in Wow.exe 3.3.5a (build 12340, x86).
return {
  functions = {
    { at = 0x008BDFC0, name = "LightSkyboxRec::GetFilename", size = 0x6 },
  },
  structs = {
    { name = "LightSkyboxRec", size = 0xC,
      fields = {
        { off = 0x0, name = "m_id", type = "i32", size = 0x4 },
        { off = 0x4, name = "m_name", type = "ptr", size = 0x4, witness = 0x008BCB60 },
        { off = 0x8, name = "m_flags", type = "i32", size = 0x4, witness = 0x008BCB60 },
      },
    },
  },
}
