-- PassFogCombine in Wow.exe 3.3.5a (build 12340, x86).
return {
  functions = {
    { at = 0x007E8180, name = "PassFogCombine::Valid", size = 0x24, aka = { "PassPropagateFog::Valid" } },
    { at = 0x007E81B0, name = "PassFogCombine::PassFogCombine", size = 0xE4 },
    { at = 0x007E82A0, name = "PassFogCombine::~PassFogCombine", size = 0xD8 },
    { at = 0x007E8410, name = "PassFogCombine::BuildVertices", size = 0x1E5 },
    { at = 0x007E8600, name = "PassFogCombine::BuildIndices", size = 0x9E },
    { at = 0x007E9640, name = "PassFogCombine::~PassFogCombine", size = 0x2B },
    { at = 0x007E9670, name = "PassFogCombine::Execute", size = 0x2AE },
  },
}
