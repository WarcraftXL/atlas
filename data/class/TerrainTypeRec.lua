-- TerrainTypeRec in Wow.exe 3.3.5a (build 12340, x86).
return {
  functions = {
    { at = 0x008BA1A0, name = "TerrainTypeRec::GetFilename", size = 0x6 },
    { at = 0x008BA1B0, name = "TerrainTypeRec::Read", size = 0xF6 },
  },
  structs = {
    { name = "TerrainTypeRec", size = 0x1C,
      fields = {
        { off = 0x0, name = "m_terrainID", type = "i32", size = 0x4 },
        { off = 0x4, name = "m_terrainDesc", type = "ptr", size = 0x4, witness = 0x008BA1B0 },
        { off = 0x8, name = "m_footstepSprayRun", type = "i32", size = 0x4, witness = 0x008BA1B0 },
        { off = 0xC, name = "m_footstepSprayWalk", type = "i32", size = 0x4, witness = 0x008BA1B0 },
        { off = 0x10, name = "m_soundID", type = "i32", size = 0x4, witness = 0x008BA1B0 },
        { off = 0x14, name = "m_flags", type = "i32", size = 0x4, witness = 0x008BA1B0 },
        { off = 0x18, name = "m_generatedID", type = "i32", size = 0x4 },
      },
    },
  },
}
