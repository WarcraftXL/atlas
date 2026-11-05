-- ItemRec in Wow.exe 3.3.5a (build 12340, x86).
return {
  functions = {
    { at = 0x008B02C0, name = "ItemRec::GetFilename", size = 0x6 },
  },
  structs = {
    { name = "ItemRec", size = 0x20,
      fields = {
        { off = 0x0, name = "m_id", type = "i32", size = 0x4 },
        { off = 0x4, name = "m_classID", type = "i32", size = 0x4, witness = 0x00707220 },
        { off = 0x8, name = "m_subclassID", type = "i32", size = 0x4, witness = 0x00707250 },
        { off = 0xC, name = "m_soundOverrideSubclassID", type = "i32", size = 0x4, witness = 0x00758FD0 },
        { off = 0x10, name = "m_material", type = "i32", size = 0x4, witness = 0x00758ED0 },
        { off = 0x14, name = "m_displayInfoID", type = "i32", size = 0x4, witness = 0x00707300 },
        { off = 0x18, name = "m_inventoryType", type = "i32", size = 0x4, witness = 0x00707280 },
        { off = 0x1C, name = "m_sheatheType", type = "i32", size = 0x4, witness = 0x00707330 },
      },
    },
  },
}
