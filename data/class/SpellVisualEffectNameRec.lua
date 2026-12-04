-- SpellVisualEffectNameRec in Wow.exe 3.3.5a (build 12340, x86).
return {
  functions = {
    { at = 0x008B8FD0, name = "SpellVisualEffectNameRec::GetFilename", size = 0x6 },
    { at = 0x008B8FE0, name = "SpellVisualEffectNameRec::Read", size = 0x121 },
  },
  structs = {
    { name = "SpellVisualEffectNameRec", size = 0x1C,
      fields = {
        { off = 0x0, name = "m_id", type = "i32", size = 0x4 },
        { off = 0x4, name = "m_name", type = "ptr", size = 0x4, witness = 0x008B8FE0 },
        { off = 0x8, name = "m_fileName", type = "ptr", size = 0x4, witness = 0x008B8FE0 },
        { off = 0xC, name = "m_areaEffectSize", type = "f32", size = 0x4, witness = 0x008B8FE0 },
        { off = 0x10, name = "m_scale", type = "f32", size = 0x4, witness = 0x008B8FE0 },
        { off = 0x14, name = "m_minAllowedScale", type = "f32", size = 0x4, witness = 0x008B8FE0 },
        { off = 0x18, name = "m_maxAllowedScale", type = "f32", size = 0x4, witness = 0x008B8FE0 },
      },
    },
  },
}
