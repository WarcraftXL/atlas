-- WowClientDB_RLE in Wow.exe 3.3.5a (build 12340, x86).
return {
  functions = {
    { at = 0x004CFD20, name = "WowClientDB_RLE<SpellRec>::GetRecord", size = 0x65, conv = "thiscall", ret = "int", params = { "void* store", "int id", "void* out" } },
    { at = 0x004CFD90, name = "WowClientDB_RLE<ItemDisplayInfoRec>::GetRecord", size = 0x62, conv = "thiscall", ret = "uint32_t", params = { "void* storage_obj", "uint32_t display_id", "void* out_buf" } },
    { at = 0x0061DC30, name = "WowClientDB_RLE<SpellRec>::GetRecordByIndex", size = 0x5C },
    { at = 0x006363E0, name = "WowClientDB_RLE<T>::Reset", size = 0x23 },
    { at = 0x0065C9A0, name = "WowClientDB_RLE<ItemDisplayInfoRec>::LoadRecords", size = 0x1C8 },
    { at = 0x0065CB70, name = "WowClientDB_RLE<ItemDisplayInfoRec>::GetRecordByIndex", size = 0x59 },
    { at = 0x0065CBD0, name = "WowClientDB_RLE<ItemDisplayInfoRec>::GetRecordByIndex", size = 0x9 },
    { at = 0x006608B0, name = "WowClientDB_RLE<SpellRec>::LoadRecords", size = 0x205, conv = "thiscall", ret = "void", params = { "void* store", "void* file", "const char* alloc_file", "int alloc_line" } },
    { at = 0x00660AC0, name = "WowClientDB_RLE<SpellRec>::GetRecordByIndex", size = 0x9 },
    { at = 0x006653A0, name = "WowClientDB_RLE<ItemDisplayInfoRec>::~WowClientDB_RLE", size = 0x39 },
    { at = 0x00666D30, name = "WowClientDB_RLE<SpellRec>::~WowClientDB_RLE", size = 0x39 },
    { at = 0x007EB1B0, name = "WowClientDB_RLE<T>::Free", size = 0x5F },
    { at = 0x007EB210, name = "WowClientDB_RLE<T>::GetRecord", size = 0x65 },
    { at = 0x007EC520, name = "WowClientDB_RLE<T>::LoadRecords", size = 0x205 },
    { at = 0x007EC730, name = "WowClientDB_RLE<T>::GetRecordByIndex", size = 0x5C },
    { at = 0x007EC790, name = "WowClientDB_RLE<T>::GetRecordByIndex", size = 0x9 },
    { at = 0x007ECA10, name = "WowClientDB_RLE<LightIntBandRec>::~WowClientDB_RLE", size = 0x39 },
    { at = 0x007ECA50, name = "WowClientDB_RLE<LightFloatBandRec>::~WowClientDB_RLE", size = 0x39 },
  },
  globals = {
    { at = 0x00A28C50, name = "WowClientDB_RLE<SpellRec>::vftable" },
  },
  structs = {
    { name = "WowClientDB_RLE<SpellRec>", size = 0x24,
      fields = {
        { off = 0x18, name = "m_data" },
        { off = 0x1C, name = "m_records" },
      },
    },
  },
}
