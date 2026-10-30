-- CObjectEffectModifier in Wow.exe 3.3.5a (build 12340, x86).
return {
  functions = {
    { at = 0x006F1710, name = "CObjectEffectModifier::MapNone", size = 0x8 },
    { at = 0x006F1720, name = "CObjectEffectModifier::MapLinear", size = 0x44 },
    { at = 0x006F1770, name = "CObjectEffectModifier::OutputPitch", size = 0x1B },
    { at = 0x006F1790, name = "CObjectEffectModifier::Apply", size = 0x51 },
    { at = 0x006F1D50, name = "CObjectEffectModifier::InputSpeed", size = 0x14 },
  },
  globals = {
    { at = 0x00ADA37C, name = "CObjectEffectModifier::s_inputFuncs" },
    { at = 0x00ADA384, name = "CObjectEffectModifier::s_mapFuncs" },
    { at = 0x00ADA38C, name = "CObjectEffectModifier::s_outputFuncs" },
  },
}
