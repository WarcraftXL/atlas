-- CreatureDisplayInfoRec in Wow.exe 3.3.5a (build 12340, x86).
return {
  functions = {
    { at = 0x008AD1C0, name = "CreatureDisplayInfoRec::GetFilename", size = 0x6 },
    { at = 0x008AD1D0, name = "CreatureDisplayInfoRec::Read", size = 0x24E },
  },
  structs = {
    { name = "CreatureDisplayInfoRec", size = 0x40,
      fields = {
        { off = 0x0, name = "m_id", type = "i32", size = 0x4 },
        { off = 0x4, name = "m_modelID", type = "i32", size = 0x4, witness = 0x008AD1D0 },
        { off = 0x8, name = "m_soundID", type = "i32", size = 0x4, witness = 0x008AD1D0 },
        { off = 0xC, name = "m_extendedDisplayInfoID", type = "i32", size = 0x4, witness = 0x008AD1D0 },
        { off = 0x10, name = "m_creatureModelScale", type = "f32", size = 0x4, witness = 0x008AD1D0 },
        { off = 0x14, name = "m_creatureModelAlpha", type = "i32", size = 0x4, witness = 0x008AD1D0 },
        { off = 0x18, name = "m_textureVariation", type = "ptr[3]", size = 0xC, witness = 0x008AD1D0 },
        { off = 0x24, name = "m_portraitTextureName", type = "ptr", size = 0x4, witness = 0x008AD1D0 },
        { off = 0x28, name = "m_sizeClass", type = "i32", size = 0x4, witness = 0x008AD1D0 },
        { off = 0x2C, name = "m_bloodID", type = "i32", size = 0x4, witness = 0x008AD1D0 },
        { off = 0x30, name = "m_npcsoundID", type = "i32", size = 0x4, witness = 0x008AD1D0 },
        { off = 0x34, name = "m_particleColorID", type = "i32", size = 0x4, witness = 0x008AD1D0 },
        { off = 0x38, name = "m_creatureGeosetData", type = "i32", size = 0x4, witness = 0x008AD1D0 },
        { off = 0x3C, name = "m_objectEffectPackageID", type = "i32", size = 0x4, witness = 0x008AD1D0 },
      },
    },
  },
}
