-- ParticleSystemManager in Wow.exe 3.3.5a (build 12340, x86).
return {
  functions = {
    { at = 0x00980ED0, name = "ParticleSystemManager::GetScaler", size = 0x7 },
    { at = 0x00980F70, name = "ParticleSystemManager::SetScaler", size = 0x32 },
    { at = 0x00981000, name = "ParticleSystemManager::Flush", size = 0x8A, conv = "thiscall", ret = "void", params = { "void* self" } },
    { at = 0x00981090, name = "ParticleSystemManager::DuplicateEmitter", size = 0x42 },
    { at = 0x00981130, name = "ParticleSystemManager::GetInstance", size = 0xC8 },
    { at = 0x00981200, name = "ParticleSystemManager::~ParticleSystemManager", size = 0x62 },
    { at = 0x00981270, name = "ParticleSystemManager::Destroy", size = 0x3B },
  },
  globals = {
    { at = 0x00DCE8C4, name = "ParticleSystemManager::sm_projectParam" },
    { at = 0x00DCE8C8, name = "ParticleSystemManager::sm_projectCallback" },
    { at = 0x00DCE8CC, name = "ParticleSystemManager::s_instance" },
  },
}
