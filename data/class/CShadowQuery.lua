-- CShadowQuery in Wow.exe 3.3.5a (build 12340, x86).
return {
  functions = {
    { at = 0x007BA7D0, name = "CShadowQuery::FreeBuffers", size = 0x64 },
    { at = 0x007BA840, name = "CShadowQuery::AllocBuffers", size = 0xAC },
    { at = 0x007BA8F0, name = "CShadowQuery::GetSize", size = 0x68 },
    { at = 0x007BAC10, name = "CShadowQuery::MatrixCallback", size = 0x3BE },
    { at = 0x007BAFD0, name = "CShadowQuery::FrustumCallback", size = 0x40A },
    { at = 0x007BB570, name = "CShadowQuery::Update", size = 0xF8 },
    { at = 0x007BB830, name = "CShadowQuery::Clear", size = 0x192 },
    { at = 0x007BB9D0, name = "CShadowQuery::GatherShadowCasters", size = 0x277 },
    { at = 0x007BBC50, name = "CShadowQuery::RenderCallback", size = 0x832 },
    { at = 0x007BC490, name = "CShadowQuery::QueryMapObjDefs", size = 0x3F7 },
    { at = 0x007BC890, name = "CShadowQuery::QueryMapObjDefsBand", size = 0x36B },
    { at = 0x007BCC00, name = "CShadowQuery::QueryTerrain", size = 0x31C },
    { at = 0x007BCF20, name = "CShadowQuery::QueryTerrainBand", size = 0x2DA },
    { at = 0x007BD200, name = "CShadowQuery::QueryCallback", size = 0x192 },
    { at = 0x007BD3A0, name = "CShadowQuery::Initialize", size = 0xA2 },
  },
  globals = {
    { at = 0x00D25300, name = "CShadowQuery::s_stamp" },
    { at = 0x00D25304, name = "CShadowQuery::s_cutoffHeight" },
    { at = 0x00D25320, name = "CShadowQuery::s_bandBuffers" },
  },
}
