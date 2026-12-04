-- ItemVisualEffectsRec in Wow.exe 3.3.5a (build 12340, x86).
return {
  functions = {
    { at = 0x008B1930, name = "ItemVisualEffectsRec::GetFilename", size = 0x6 },
  },
  structs = {
    { name = "ItemVisualEffectsRec", size = 0x8,
      fields = {
        { off = 0x0, name = "m_id", type = "i32", size = 0x4 },
        { off = 0x4, name = "m_model", type = "ptr", size = 0x4, witness = 0x008B98D0 },
      },
    },
  },
}
