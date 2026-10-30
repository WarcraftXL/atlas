-- CharSectionsRec in Wow.exe 3.3.5a (build 12340, x86).
return {
  functions = {
    { at = 0x008BCC10, name = "CharSectionsRec::GetFilename", size = 0x6 },
    { at = 0x008BCC20, name = "CharSectionsRec::Read", size = 0x189 },
  },
  structs = {
    { name = "CharSectionsRec", size = 0x28,
      fields = {
        { off = 0x10, name = "m_textureName" },
        { off = 0x1C, name = "m_flags" },
      },
    },
  },
}
