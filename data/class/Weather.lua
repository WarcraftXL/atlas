-- Weather in Wow.exe 3.3.5a (build 12340, x86).
return {
  functions = {
    { at = 0x00783B30, name = "Weather::TimeToFixed", size = 0x23 },
    { at = 0x00783B60, name = "Weather::GetType", size = 0x2C },
    { at = 0x00783B90, name = "Weather::FillInDefaultPrecipTexturePath", size = 0x3E },
    { at = 0x00784010, name = "Weather::GetPosition", size = 0x24 },
    { at = 0x007846A0, name = "Weather::SetType", size = 0x1AC },
    { at = 0x00784850, name = "Weather::SetStormIntensity", size = 0x1D4, conv = "thiscall", ret = "void", params = { "void* self", "uint32_t arg1", "uint32_t arg2" } },
    { at = 0x00784A30, name = "Weather::GetActiveEffectBounds", size = 0x76 },
    { at = 0x00787780, name = "Weather::Weather", size = 0x19A },
    { at = 0x0078C500, name = "Weather::UpdatePosDeltas", size = 0x547 },
    { at = 0x0078CA50, name = "Weather::Render", size = 0x3C, conv = "thiscall", ret = "void", params = { "void* self" } },
    { at = 0x0078D0B0, name = "Weather::Clear", size = 0x7A, conv = "thiscall", ret = "void", params = { "void* self" } },
    { at = 0x0078D130, name = "Weather::Reset", size = 0x3C },
    { at = 0x0078D170, name = "Weather::Update", size = 0x3CC, conv = "thiscall", ret = "void", params = { "void* self" } },
    { at = 0x0078D540, name = "Weather::~Weather", size = 0xC2 },
  },
  structs = {
    { name = "Weather", size = 0x198,
      fields = {
        { off = 0x8, name = "m_intensity" },
        { off = 0x13C, name = "m_rain" },
        { off = 0x140, name = "m_snow" },
        { off = 0x144, name = "m_sand" },
      },
    },
  },
}
