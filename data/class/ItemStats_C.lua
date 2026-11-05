-- ItemStats_C in Wow.exe 3.3.5a (build 12340, x86).
return {
  functions = {
    { at = 0x004FD200, name = "ItemStats_C::GetName", size = 0x20 },
    { at = 0x00668020, name = "ItemStats_C::~ItemStats_C", size = 0x50 },
    { at = 0x00668860, name = "ItemStats_C::~ItemStats_C", size = 0x2B },
    { at = 0x0098D910, name = "ItemStats_C::Unpack", size = 0x49A, conv = "thiscall", ret = "void", params = { "void* self", "void* msg" } },
    { at = 0x0098DDB0, name = "ItemStats_C::Pack", size = 0x43A },
  },
  structs = {
    { name = "ItemStats_C", size = 0x204,
      fields = {
        { off = 0x4, name = "m_class" },
        { off = 0x8, name = "m_subClass" },
        { off = 0xC, name = "m_soundOverrideSubclass", type = "i32", size = 0x4, witness = 0x00758FD0 },
        { off = 0x10, name = "m_displayId", type = "u32", size = 0x4, witness = 0x00758E50 },
        { off = 0x14, name = "m_quality" },
        { off = 0x18, name = "m_flags", type = "u32[2]", size = 0x8, witness = 0x006277F0 },
        { off = 0x24, name = "m_sellPrice" },
        { off = 0x28, name = "m_inventoryType" },
        { off = 0x34, name = "m_itemLevel" },
        { off = 0x38, name = "m_requiredLevel" },
        { off = 0x5C, name = "m_stackable" },
        { off = 0x194, name = "m_material", type = "u32", size = 0x4, witness = 0x00758ED0 },
        { off = 0x198, name = "m_sheatheType", type = "u32", size = 0x4, witness = 0x00758F50 },
      },
    },
  },
}
