-- ItemVisualsRec in Wow.exe 3.3.5a (build 12340, x86).
return {
  functions = {
    { at = 0x008B1940, name = "ItemVisualsRec::GetFilename", size = 0x6 },
    { at = 0x008B1950, name = "ItemVisualsRec::Read", size = 0x48 },
  },
  structs = {
    { name = "ItemVisualsRec", size = 0x18,
      fields = {
        { off = 0x0, name = "m_id", type = "i32", size = 0x4 },
        { off = 0x4, name = "m_slot", type = "i32[5]", size = 0x14 },
      },
    },
  },
}
