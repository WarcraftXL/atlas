-- FootstepTerrainLookupRec in Wow.exe 3.3.5a (build 12340, x86).
return {
  functions = {
    { at = 0x008AF9F0, name = "FootstepTerrainLookupRec::GetFilename", size = 0x6 },
  },
  structs = {
    { name = "FootstepTerrainLookupRec", size = 0x14,
      fields = {
        { off = 0x0, name = "m_id", type = "i32", size = 0x4 },
        { off = 0x4, name = "m_creatureFootstepID", type = "i32", size = 0x4, witness = 0x008B8BA0 },
        { off = 0x8, name = "m_terrainSoundID", type = "i32", size = 0x4, witness = 0x008B8BA0 },
        { off = 0xC, name = "m_soundID", type = "i32", size = 0x4, witness = 0x008B8BA0 },
        { off = 0x10, name = "m_soundIDSplash", type = "i32", size = 0x4 },
      },
    },
  },
}
