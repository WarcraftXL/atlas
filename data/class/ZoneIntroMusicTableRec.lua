-- ZoneIntroMusicTableRec in Wow.exe 3.3.5a (build 12340, x86).
return {
  functions = {
    { at = 0x008BCDB0, name = "ZoneIntroMusicTableRec::GetFilename", size = 0x6 },
    { at = 0x008BCDC0, name = "ZoneIntroMusicTableRec::Read", size = 0xD7 },
  },
  structs = {
    { name = "ZoneIntroMusicTableRec", size = 0x14,
      fields = {
        { off = 0x0, name = "m_id", type = "i32", size = 0x4 },
        { off = 0x4, name = "m_name", type = "ptr", size = 0x4, witness = 0x008BCDC0 },
        { off = 0x8, name = "m_soundID", type = "i32", size = 0x4, witness = 0x008BCDC0 },
        { off = 0xC, name = "m_priority", type = "i32", size = 0x4, witness = 0x008BCDC0 },
        { off = 0x10, name = "m_minDelayMinutes", type = "i32", size = 0x4, witness = 0x008BCDC0 },
      },
    },
  },
}
