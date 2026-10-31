-- CPlaneParticleEmitter in Wow.exe 3.3.5a (build 12340, x86).
return {
  functions = {
    { at = 0x00981310, name = "CPlaneParticleEmitter::CPlaneParticleEmitter", size = 0x33, conv = "thiscall", ret = "void*", params = { "void* self" } },
    { at = 0x00981350, name = "CPlaneParticleEmitter::CPlaneParticleEmitter", size = 0x52 },
    { at = 0x009813B0, name = "CPlaneParticleEmitter::SetWidth", size = 0x10 },
    { at = 0x009813C0, name = "CPlaneParticleEmitter::SetHeight", size = 0x10 },
    { at = 0x009813D0, name = "CPlaneParticleEmitter::SetLatitude", size = 0x10 },
    { at = 0x009813E0, name = "CPlaneParticleEmitter::SetLongitude", size = 0x10, aka = { "CSphereParticleEmitter::SetLatitude", "CSplineParticleEmitter::SetLatitude" } },
    { at = 0x00981510, name = "CPlaneParticleEmitter::Clone", size = 0x38 },
    { at = 0x00981590, name = "CPlaneParticleEmitter::~CPlaneParticleEmitter", size = 0x2D },
    { at = 0x009815C0, name = "CPlaneParticleEmitter::CreateParticle", size = 0x35E },
  },
}
