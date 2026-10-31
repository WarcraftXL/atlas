-- CShaderEffectManager in Wow.exe 3.3.5a (build 12340, x86).
return {
  functions = {
    { at = 0x008764D0, name = "CShaderEffectManager::DestroyAllEffects", size = 0x55 },
    { at = 0x00876530, name = "CShaderEffectManager::GetEffect", size = 0x13, conv = "cdecl", ret = "uint32_t", params = { "uint32_t arg1" } },
    { at = 0x00876BE0, name = "CShaderEffectManager::CreateEffect", size = 0xB7, conv = "cdecl", ret = "void*", params = { "const char* arg1" } },
    { at = 0x00876CA0, name = "CShaderEffectManager::ParseEffectCallback", size = 0xED },
    { at = 0x00876D90, name = "CShaderEffectManager::AddEffectFile", size = 0x9C },
  },
  globals = {
    { at = 0x00D43408, name = "CShaderEffectManager::m_ShaderList" },
  },
}
