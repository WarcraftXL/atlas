-- WaterRipple in Wow.exe 3.3.5a (build 12340, x86).
return {
  functions = {
    { at = 0x0079D180, name = "WaterRipple::Create", size = 0x9F },
    { at = 0x0079E1A0, name = "WaterRipple::Initialize", size = 0x123 },
    { at = 0x0079E460, name = "WaterRipple::Destroy", size = 0xA },
  },
  globals = {
    { at = 0x00CDF7C8, name = "WaterRipple::s_nextUnitRipple" },
    { at = 0x00CDF7CC, name = "WaterRipple::s_nextPlayerRipple" },
    { at = 0x00CDFFD4, name = "WaterRipple::s_vsWaterRipples" },
    { at = 0x00CDFFD8, name = "WaterRipple::s_psWaterRipples" },
  },
}
