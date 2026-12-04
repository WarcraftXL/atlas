-- ChrRacesRec in Wow.exe 3.3.5a (build 12340, x86).
return {
  functions = {
    { at = 0x008AC3C0, name = "ChrRacesRec::GetFilename", size = 0x6 },
    { at = 0x008AC3D0, name = "ChrRacesRec::Read", size = 0xA89 },
  },
  structs = {
    { name = "ChrRacesRec", size = 0x54,
      fields = {
        { off = 0x0, name = "m_id", type = "i32", size = 0x4 },
        { off = 0x4, name = "m_flags", type = "i32", size = 0x4, witness = 0x008AC3D0 },
        { off = 0x8, name = "m_factionID", type = "i32", size = 0x4, witness = 0x008AC3D0 },
        { off = 0xC, name = "m_explorationSoundID", type = "i32", size = 0x4, witness = 0x008AC3D0 },
        { off = 0x10, name = "m_maleDisplayID", type = "i32", size = 0x4, witness = 0x008AC3D0 },
        { off = 0x14, name = "m_femaleDisplayID", type = "i32", size = 0x4, witness = 0x008AC3D0 },
        { off = 0x18, name = "m_clientPrefix", type = "ptr", size = 0x4, witness = 0x008AC3D0 },
        { off = 0x1C, name = "m_baseLanguage", type = "i32", size = 0x4, witness = 0x008AC3D0 },
        { off = 0x20, name = "m_creatureType", type = "i32", size = 0x4, witness = 0x008AC3D0 },
        { off = 0x24, name = "m_resSicknessSpellID", type = "i32", size = 0x4, witness = 0x008AC3D0 },
        { off = 0x28, name = "m_splashSoundID", type = "i32", size = 0x4, witness = 0x008AC3D0 },
        { off = 0x2C, name = "m_clientFileString", type = "ptr", size = 0x4, witness = 0x008AC3D0 },
        { off = 0x30, name = "m_cinematicSequenceID", type = "i32", size = 0x4, witness = 0x008AC3D0 },
        { off = 0x34, name = "m_alliance", type = "i32", size = 0x4, witness = 0x008AC3D0 },
        { off = 0x38, name = "m_name", type = "ptr", size = 0x4, witness = 0x008AC3D0 },
        { off = 0x3C, name = "m_nameFemale", type = "ptr", size = 0x4, witness = 0x008AC3D0 },
        { off = 0x40, name = "m_nameMale", type = "ptr", size = 0x4, witness = 0x008AC3D0 },
        { off = 0x44, name = "m_facialHairCustomization", type = "ptr[2]", size = 0x8, witness = 0x008AC3D0 },
        { off = 0x4C, name = "m_hairCustomization", type = "ptr", size = 0x4, witness = 0x008AC3D0 },
        { off = 0x50, name = "m_requiredExpansion", type = "i32", size = 0x4, witness = 0x008AC3D0 },
      },
    },
  },
}
