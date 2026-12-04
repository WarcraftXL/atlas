-- EmotesRec in Wow.exe 3.3.5a (build 12340, x86).
return {
  functions = {
    { at = 0x008AEDC0, name = "EmotesRec::GetFilename", size = 0x6 },
  },
  structs = {
    { name = "EmotesRec", size = 0x1C,
      fields = {
        { off = 0x0, name = "m_id", type = "i32", size = 0x4 },
        { off = 0x4, name = "m_emoteSlashCommand", type = "ptr", size = 0x4, witness = 0x008ACE70 },
        { off = 0x8, name = "m_animID", type = "i32", size = 0x4, witness = 0x008ACE70 },
        { off = 0xC, name = "m_emoteFlags", type = "i32", size = 0x4, witness = 0x008ACE70 },
        { off = 0x10, name = "m_emoteSpecProc", type = "i32", size = 0x4, witness = 0x008ACE70 },
        { off = 0x14, name = "m_emoteSpecProcParam", type = "i32", size = 0x4, witness = 0x008ACE70 },
        { off = 0x18, name = "m_eventSoundID", type = "i32", size = 0x4, witness = 0x008ACE70 },
      },
    },
  },
}
