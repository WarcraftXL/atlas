-- CharBaseInfoRec in Wow.exe 3.3.5a (build 12340, x86).
return {
  functions = {
    { at = 0x008AADA0, name = "CharBaseInfoRec::GetFilename", size = 0x6 },
    { at = 0x008AADB0, name = "CharBaseInfoRec::Read", size = 0x48 },
  },
  structs = {
    { name = "CharBaseInfoRec", size = 0x8,
      fields = {
        { off = 0x0, name = "m_raceID", type = "u8", size = 0x1 },
        { off = 0x1, name = "m_classID", type = "u8", size = 0x1 },
        { off = 0x2, name = "m_unused", type = "u8[2]", size = 0x2 },
        { off = 0x4, name = "m_generatedID", type = "i32", size = 0x4 },
      },
    },
  },
}
