-- EnvironmentalDamageRec in Wow.exe 3.3.5a (build 12340, x86).
return {
  functions = {
    { at = 0x008AEEC0, name = "EnvironmentalDamageRec::GetFilename", size = 0x6 },
    { at = 0x008B2AA0, name = "EnvironmentalDamageRec::Read", size = 0x67, aka = { "LiquidMaterialRec::Read" }, conv = "thiscall", ret = "bool", params = { "void* self", "void* file", "const char* stringBuffer" } },
  },
}
