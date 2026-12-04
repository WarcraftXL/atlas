-- ZoneMusicRec in Wow.exe 3.3.5a (build 12340, x86).
return {
  functions = {
    { at = 0x008BCEA0, name = "ZoneMusicRec::GetFilename", size = 0x6 },
    { at = 0x008BCEB0, name = "ZoneMusicRec::Read", size = 0xD7 },
  },
  structs = {
    { name = "ZoneMusicRec", size = 0x20,
      fields = {
        { off = 0x0, name = "m_id", type = "i32", size = 0x4 },
        { off = 0x4, name = "m_setName", type = "ptr", size = 0x4, witness = 0x008BCEB0 },
        { off = 0x8, name = "m_silenceIntervalMin", type = "i32[2]", size = 0x8, witness = 0x008BCEB0 },
        { off = 0x10, name = "m_silenceIntervalMax", type = "i32[2]", size = 0x8, witness = 0x008BCEB0 },
        { off = 0x18, name = "m_sounds", type = "i32[2]", size = 0x8, witness = 0x008BCEB0 },
      },
    },
  },
}
