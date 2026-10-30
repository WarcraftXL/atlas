-- CGTaxiMap in Wow.exe 3.3.5a (build 12340, x86).
return {
  functions = {
    { at = 0x00590750, name = "CGTaxiMap::RegisterScriptFunctions", size = 0x23 },
    { at = 0x00590780, name = "CGTaxiMap::UnregisterScriptFunctions", size = 0x1C },
    { at = 0x00590BA0, name = "CGTaxiMap::CloseMap", size = 0x86 },
    { at = 0x00590C70, name = "CGTaxiMap::TaxiNodeType", size = 0x99 },
    { at = 0x005914B0, name = "CGTaxiMap::TakeTaxiNode", size = 0x124 },
    { at = 0x00591A10, name = "CGTaxiMap::FreeRouteLines", size = 0xA6 },
    { at = 0x00591AC0, name = "CGTaxiMap::LeaveWorld", size = 0xA },
    { at = 0x00591AD0, name = "CGTaxiMap::TaxiNodeSetCurrent", size = 0x38D },
    { at = 0x005920D0, name = "CGTaxiMap::ShutdownGame", size = 0x11 },
    { at = 0x00592580, name = "CGTaxiMap::CalculateAccurateDistance", size = 0x138 },
    { at = 0x005926C0, name = "CGTaxiMap::RecursePath", size = 0x4E1 },
    { at = 0x00592BB0, name = "CGTaxiMap::GeneratePaths", size = 0x151 },
    { at = 0x005932E0, name = "CGTaxiMap::SetupMap", size = 0x550 },
    { at = 0x005938D0, name = "CGTaxiMap::InitializeGame", size = 0x3C3 },
  },
  globals = {
    { at = 0x00C0D7E0, name = "CGTaxiMap::m_mapTexture" },
    { at = 0x00C0D7E4, name = "CGTaxiMap::m_numNodes" },
    { at = 0x00C0DBF0, name = "CGTaxiMap::m_unit" },
    { at = 0x00C0DC30, name = "CGTaxiMap::m_nodes" },
    { at = 0x00C0DC80, name = "CGTaxiMap::m_routeLines" },
    { at = 0x00C9EA98, name = "CGTaxiMap::m_maxNodeID" },
    { at = 0x00C9EA9C, name = "CGTaxiMap::m_nodeMaskSize" },
  },
}
