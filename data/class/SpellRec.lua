-- SpellRec in Wow.exe 3.3.5a (build 12340, x86).
return {
  functions = {
    { at = 0x007FDE50, name = "SpellRec::HasAura", size = 0x28 },
    { at = 0x007FDE80, name = "SpellRec::GetClassMask", size = 0x37 },
    { at = 0x007FDEC0, name = "SpellRec::IsAffectedBy", size = 0x5C },
    { at = 0x007FE1B0, name = "SpellRec::IsHelpfulOrHarmful", size = 0x226 },
    { at = 0x007FE850, name = "SpellRec::UsableInShapeshift", size = 0x40 },
    { at = 0x007FE890, name = "SpellRec::NotUsableInShapeshiftForm", size = 0x40 },
    { at = 0x007FF180, name = "SpellRec::GetCastTime", size = 0x1F6 },
    { at = 0x007FF380, name = "SpellRec::IsMeleeRange", size = 0x3B },
    { at = 0x007FF3C0, name = "SpellRec::IsMinimumRange", size = 0x3B, conv = "cdecl", ret = "bool", params = { "const void* spell" } },
    { at = 0x007FF400, name = "SpellRec::GetMinRange", size = 0x77, conv = "cdecl", ret = "void", params = { "const void* spell", "float* range" } },
    { at = 0x00800770, name = "SpellRec::HasModifier", size = 0x27 },
    { at = 0x008A65D0, name = "SpellRec::GetFilename", size = 0x6, conv = "cdecl", ret = "uint32_t", params = {} },
    { at = 0x008A65E0, name = "SpellRec::Read", size = 0x19DD, conv = "thiscall", ret = "int", params = { "void* record", "void* file", "char* string_table" } },
  },
  structs = {
    { name = "SpellRec", size = 0x2A8,
      fields = {
        { off = 0x0, name = "m_id", type = "i32", size = 0x4 },
        { off = 0x10, name = "m_attributes", type = "u32", size = 0x4, witness = 0x007FF480 },
        { off = 0xB8, name = "m_rangeIndex", type = "i32", size = 0x4, witness = 0x007FF3C0 },
        { off = 0x110, name = "m_equippedItemClass", type = "i32", size = 0x4, witness = 0x008093D0 },
        { off = 0x114, name = "m_equippedItemSubclass", type = "i32", size = 0x4, witness = 0x008093D0 },
        { off = 0x220, name = "m_name" },
        { off = 0x224, name = "m_nameSubtext" },
        { off = 0x228, name = "m_description" },
        { off = 0x22C, name = "m_auraDescription" },
      },
    },
  },
}
