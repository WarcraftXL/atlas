-- M2ModelBone in Wow.exe 3.3.5a (build 12340, x86).
return {
  functions = {
    { at = 0x0082BD60, name = "M2ModelBone::M2ModelBone", size = 0xFA, conv = "thiscall", ret = "void*", params = { "void* self" } },
  },
  structs = {
    { name = "M2ModelBone", size = 0xAC,
      fields = {
        { off = 0x8, name = "m_translation.m_currentValue" },
        { off = 0x1C, name = "m_rotation.m_currentValue" },
        { off = 0x34, name = "m_scale.m_currentValue" },
        { off = 0x44, name = "m_sequence.m_animIndex" },
        { off = 0x48, name = "m_sequence.m_sequenceIndex" },
        { off = 0x4C, name = "m_sequence.m_startTime" },
        { off = 0x50, name = "m_sequence.m_endTime" },
        { off = 0x54, name = "m_sequence.m_speed" },
        { off = 0x5C, name = "m_sequence.m_startOffset" },
        { off = 0x6C, name = "m_secondarySequence.m_sequenceIndex" },
        { off = 0x88, name = "m_proceduralTransform" },
        { off = 0x8C, name = "m_flags" },
        { off = 0x90, name = "m_sequenceId" },
        { off = 0x94, name = "m_variationIndex" },
        { off = 0xA8, name = "m_blendFactor" },
      },
    },
  },
}
