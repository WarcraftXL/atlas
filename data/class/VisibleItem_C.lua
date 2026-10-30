-- VisibleItem_C in Wow.exe 3.3.5a (build 12340, x86).
return {
  functions = {
    { at = 0x00758D30, name = "VisibleItem_C::GetClassID", size = 0x44 },
    { at = 0x00758D80, name = "VisibleItem_C::GetSubtypeID", size = 0x44 },
    { at = 0x00758DD0, name = "VisibleItem_C::GetInventoryType", size = 0x79 },
    { at = 0x00758E50, name = "VisibleItem_C::GetDisplayID", size = 0x79 },
    { at = 0x00758ED0, name = "VisibleItem_C::GetMaterial", size = 0x7C },
    { at = 0x00758F50, name = "VisibleItem_C::GetSheatheType", size = 0x7C },
    { at = 0x00758FD0, name = "VisibleItem_C::GetSoundOverrideSubclassID", size = 0x71 },
    { at = 0x00759050, name = "VisibleItem_C::GetItemEnchantmentVisualID", size = 0xDB },
  },
  structs = {
    { name = "VisibleItem_C", size = 0x8,
      fields = {
        { off = 0x0, name = "m_itemId" },
      },
    },
  },
}
