-- SoundEntriesRec in Wow.exe 3.3.5a (build 12340, x86).
return {
  functions = {
    { at = 0x008B69B0, name = "SoundEntriesRec::GetFilename", size = 0x6 },
    { at = 0x008B69C0, name = "SoundEntriesRec::Read", size = 0x341 },
  },
  structs = {
    { name = "SoundEntriesRec", size = 0x78,
      fields = {
        { off = 0x0, name = "m_id", type = "i32", size = 0x4 },
        { off = 0x4, name = "m_soundType", type = "i32", size = 0x4, witness = 0x008B69C0 },
        { off = 0x8, name = "m_name", type = "ptr", size = 0x4, witness = 0x008B69C0 },
        { off = 0xC, name = "m_file", type = "ptr[10]", size = 0x28, witness = 0x008B69C0 },
        { off = 0x34, name = "m_freq", type = "i32[10]", size = 0x28, witness = 0x008B69C0 },
        { off = 0x5C, name = "m_directoryBase", type = "ptr", size = 0x4, witness = 0x008B69C0 },
        { off = 0x60, name = "m_volumeFloat", type = "f32", size = 0x4, witness = 0x008B69C0 },
        { off = 0x64, name = "m_flags", type = "u32", size = 0x4, witness = 0x008B69C0 },
        { off = 0x68, name = "m_minDistance", type = "f32", size = 0x4, witness = 0x008B69C0 },
        { off = 0x6C, name = "m_distanceCutoff", type = "f32", size = 0x4, witness = 0x008B69C0 },
        { off = 0x70, name = "m_eaxdef", type = "i32", size = 0x4, witness = 0x008B69C0 },
        { off = 0x74, name = "m_soundEntriesAdvancedID", type = "i32", size = 0x4, witness = 0x008B69C0 },
      },
    },
  },
}
