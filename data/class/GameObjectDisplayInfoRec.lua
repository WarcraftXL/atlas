-- GameObjectDisplayInfoRec in Wow.exe 3.3.5a (build 12340, x86).
return {
  functions = {
    { at = 0x008AFB90, name = "GameObjectDisplayInfoRec::GetFilename", size = 0x6 },
    { at = 0x008AFBA0, name = "GameObjectDisplayInfoRec::Read", size = 0x172 },
  },
  structs = {
    { name = "GameObjectDisplayInfoRec", size = 0x4C,
      fields = {
        { off = 0x4, name = "m_modelName" },
      },
    },
  },
}
