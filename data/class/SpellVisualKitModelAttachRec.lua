-- SpellVisualKitModelAttachRec in Wow.exe 3.3.5a (build 12340, x86).
return {
  functions = {
    { at = 0x008B93D0, name = "SpellVisualKitModelAttachRec::GetFilename", size = 0x6 },
  },
  structs = {
    { name = "SpellVisualKitModelAttachRec", size = 0x28,
      fields = {
        { off = 0x0, name = "m_id", type = "i32", size = 0x4 },
        { off = 0x4, name = "m_parentSpellVisualKitID", type = "i32", size = 0x4, witness = 0x008BBDA0 },
        { off = 0x8, name = "m_spellVisualEffectNameID", type = "i32", size = 0x4, witness = 0x008BBDA0 },
        { off = 0xC, name = "m_attachmentID", type = "i32", size = 0x4, witness = 0x008BBDA0 },
        { off = 0x10, name = "m_offset", type = "f32[3]", size = 0xC, witness = 0x008BBDA0 },
        { off = 0x1C, name = "m_yaw", type = "f32", size = 0x4, witness = 0x008BBDA0 },
        { off = 0x20, name = "m_pitch", type = "f32", size = 0x4, witness = 0x008BBDA0 },
        { off = 0x24, name = "m_roll", type = "f32", size = 0x4 },
      },
    },
  },
}
