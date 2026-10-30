-- CreatureDisplayInfoRec in Wow.exe 3.3.5a (build 12340, x86).
return {
  functions = {
    { at = 0x008AD1C0, name = "CreatureDisplayInfoRec::GetFilename", size = 0x6 },
    { at = 0x008AD1D0, name = "CreatureDisplayInfoRec::Read", size = 0x24E },
  },
  structs = {
    { name = "CreatureDisplayInfoRec", size = 0x40,
      fields = {
        { off = 0x4, name = "m_modelID" },
      },
    },
  },
}
