-- CWorldView in Wow.exe 3.3.5a (build 12340, x86).
return {
  functions = {
    { at = 0x0078FB60, name = "CWorldView::GetFadeLevelForDistance", size = 0x70, conv = "cdecl", ret = "int16_t", params = { "float arg1" } },
    { at = 0x007927E0, name = "CWorldView::AddOccluder", size = 0x2EC, conv = "cdecl", ret = "void", params = { "const void* start", "const void* end" } },
  },
  globals = {
    { at = 0x00ADF378, name = "CWorldView::s_fadeSize" },
    { at = 0x00ADF3B4, name = "CWorldView::s_fadeDistSqr" },
  },
}
