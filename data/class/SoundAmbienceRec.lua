-- SoundAmbienceRec in Wow.exe 3.3.5a (build 12340, x86).
return {
  functions = {
    { at = 0x008B67C0, name = "SoundAmbienceRec::GetFilename", size = 0x6 },
    { at = 0x008B67D0, name = "SoundAmbienceRec::Read", size = 0x48 },
  },
  structs = {
    { name = "SoundAmbienceRec", size = 0xC,
      fields = {
        { off = 0x0, name = "m_id", type = "i32", size = 0x4 },
        { off = 0x4, name = "m_ambienceID", type = "i32[2]", size = 0x8 },
      },
    },
  },
}
