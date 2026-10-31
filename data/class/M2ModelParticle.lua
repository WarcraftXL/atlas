-- M2ModelParticle in Wow.exe 3.3.5a (build 12340, x86).
return {
  functions = {
    { at = 0x00824A00, name = "M2ModelParticle::M2ModelParticle", size = 0x7E, conv = "thiscall", ret = "void*", params = { "void* self" } },
  },
  structs = {
    { name = "M2ModelParticle", size = 0x88,
      fields = {
        { off = 0x44, name = "m_lifeTrack.m_currentValue" },
        { off = 0x50, name = "m_emissionRateTrack.m_currentValue" },
        { off = 0x80, name = "m_visibilityTrack.m_currentValue" },
      },
    },
  },
}
