-- CMapLowDetail in Wow.exe 3.3.5a (build 12340, x86).
return {
  functions = {
    { at = 0x007CBFE0, name = "CMapLowDetail::Purge", size = 0x3C },
    { at = 0x007CC0B0, name = "CMapLowDetail::CullHorizonAreas", size = 0x1E5 },
    { at = 0x007CC2C0, name = "CMapLowDetail::CMapLowDetail", size = 0x44 },
    { at = 0x007CC310, name = "CMapLowDetail::Load", size = 0x451, conv = "thiscall", ret = "void", params = { "void* self", "const char* map_path", "const char* map_name" } },
    { at = 0x007CC770, name = "CMapLowDetail::Unload", size = 0x99 },
  },
  structs = {
    { name = "CMapLowDetail", size = 0x4028,
      fields = {
        { off = 0x0, name = "m_data" },
        { off = 0x4, name = "m_mapObjNames" },
        { off = 0x8, name = "m_mapObjNameOffsets" },
        { off = 0xC, name = "m_mapObjDefs" },
        { off = 0x10, name = "m_mapObjDefCount" },
        { off = 0x14, name = "m_areaOffsets" },
        { off = 0x18, name = "m_areas" },
      },
    },
  },
}
