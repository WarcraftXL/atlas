-- GameObjectDisplayInfoRec in Wow.exe 3.3.5a (build 12340, x86).
return {
  functions = {
    { at = 0x008AFB90, name = "GameObjectDisplayInfoRec::GetFilename", size = 0x6 },
    { at = 0x008AFBA0, name = "GameObjectDisplayInfoRec::Read", size = 0x172 },
  },
  structs = {
    { name = "GameObjectDisplayInfoRec", size = 0x4C,
      fields = {
        { off = 0x0, name = "m_id", type = "i32", size = 0x4 },
        { off = 0x4, name = "m_modelName", type = "ptr", size = 0x4, witness = 0x008AFBA0 },
        { off = 0x8, name = "m_sound", type = "i32[10]", size = 0x28, witness = 0x008AFBA0 },
        { off = 0x30, name = "m_geoBoxMin", type = "f32[3]", size = 0xC, witness = 0x008AFBA0 },
        { off = 0x3C, name = "m_geoBoxMax", type = "f32[3]", size = 0xC, witness = 0x008AFBA0 },
        { off = 0x48, name = "m_objectEffectPackageID", type = "i32", size = 0x4, witness = 0x008AFBA0 },
      },
    },
  },
}
