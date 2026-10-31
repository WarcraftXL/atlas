-- CSplineParticleEmitter in Wow.exe 3.3.5a (build 12340, x86).
return {
  functions = {
    { at = 0x009814E0, name = "CSplineParticleEmitter::SetEmissionRate", size = 0x1C },
    { at = 0x00981500, name = "CSplineParticleEmitter::SetSpline", size = 0xF, conv = "thiscall", ret = "void", params = { "void* self", "void* arg1", "uint32_t arg2" } },
    { at = 0x00981C90, name = "CSplineParticleEmitter::SetWidth", size = 0x36 },
    { at = 0x00981CD0, name = "CSplineParticleEmitter::SetHeight", size = 0x61 },
    { at = 0x00981D40, name = "CSplineParticleEmitter::CreateParticle", size = 0x3A8 },
    { at = 0x009820F0, name = "CSplineParticleEmitter::CSplineParticleEmitter", size = 0x58, conv = "thiscall", ret = "void*", params = { "void* self" } },
    { at = 0x00982150, name = "CSplineParticleEmitter::~CSplineParticleEmitter", size = 0x61 },
    { at = 0x009821C0, name = "CSplineParticleEmitter::CSplineParticleEmitter", size = 0x7E },
    { at = 0x00982240, name = "CSplineParticleEmitter::Clone", size = 0x38 },
  },
}
