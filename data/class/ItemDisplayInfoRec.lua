-- ItemDisplayInfoRec in Wow.exe 3.3.5a (build 12340, x86).
return {
  functions = {
    { at = 0x008A7FC0, name = "ItemDisplayInfoRec::GetFilename", size = 0x6 },
    { at = 0x008A7FD0, name = "ItemDisplayInfoRec::Read", size = 0x37F },
    { at = 0x008B7DA0, name = "ItemDisplayInfoRec::ItemDisplayInfoRec", size = 0x3, aka = { "LiquidTypeRec::LiquidTypeRec", "LiquidMaterialRec::LiquidMaterialRec" }, conv = "thiscall", ret = "void*", params = { "void* self" } },
  },
  structs = {
    { name = "ItemDisplayInfoRec", size = 0x64,
      fields = {
        { off = 0x4, name = "m_modelName[0]" },
        { off = 0x8, name = "m_modelName[1]" },
        { off = 0xC, name = "m_modelTexture[0]" },
        { off = 0x10, name = "m_modelTexture[1]" },
        { off = 0x14, name = "m_inventoryIcon[0]" },
        { off = 0x18, name = "m_inventoryIcon[1]" },
        { off = 0x1C, name = "m_geosetGroup" },
        { off = 0x28, name = "m_flags" },
        { off = 0x2C, name = "m_spellVisualID" },
        { off = 0x30, name = "m_groupSoundIndex" },
        { off = 0x34, name = "m_helmetGeosetVisID" },
        { off = 0x3C, name = "m_texture" },
        { off = 0x5C, name = "m_itemVisual" },
        { off = 0x60, name = "m_particleColorID" },
      },
    },
  },
}
