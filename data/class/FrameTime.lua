-- FrameTime in Wow.exe 3.3.5a (build 12340, x86).
return {
  functions = {
    { at = 0x0077ECB0, name = "FrameTime::Update", size = 0x81, conv = "cdecl", ret = "void", params = { "float delta_seconds", "uint32_t frame_time_ms" } },
  },
  globals = {
    { at = 0x00CD7698, name = "FrameTime::s_tickTimeFixed" },
    { at = 0x00CD76A0, name = "FrameTime::s_tickTimeSec" },
    { at = 0x00CD76A4, name = "FrameTime::s_curTimeSec" },
    { at = 0x00CD76A8, name = "FrameTime::s_tickTimeMs" },
    { at = 0x00CD76AC, name = "FrameTime::s_curTimeMs" },
  },
}
