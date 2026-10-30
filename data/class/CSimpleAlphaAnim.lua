-- CSimpleAlphaAnim in Wow.exe 3.3.5a (build 12340, x86).
return {
  functions = {
    { at = 0x00497700, name = "CSimpleAlphaAnim::ApplyInverse", size = 0x17, aka = { "CSimplePathAnim::ApplyInverse", "CSimpleRotationAnim::ApplyInverse", "CSimpleTranslationAnim::ApplyInverse" } },
    { at = 0x004982E0, name = "CSimpleAlphaAnim::SetChange", size = 0x42 },
    { at = 0x00498330, name = "CSimpleAlphaAnim::Apply", size = 0x3F, conv = "thiscall", ret = "void", params = { "void* self", "uint32_t arg1" } },
    { at = 0x00499670, name = "CSimpleAlphaAnim::IsA", size = 0x2D },
    { at = 0x004996A0, name = "CSimpleAlphaAnim::IsA", size = 0x59 },
    { at = 0x00499700, name = "CSimpleAlphaAnim::GetObjectTypeName", size = 0x6 },
    { at = 0x00499710, name = "CSimpleAlphaAnim::GetScriptMetaTable", size = 0x6 },
    { at = 0x004999F0, name = "CSimpleAlphaAnim::~CSimpleAlphaAnim", size = 0x2D },
    { at = 0x00499E80, name = "CSimpleAlphaAnim::CSimpleAlphaAnim", size = 0x25 },
    { at = 0x0049C170, name = "CSimpleAlphaAnim::LoadXML", size = 0x121 },
    { at = 0x004A4E50, name = "CSimpleAlphaAnim::RegisterScriptMethods", size = 0x2D },
    { at = 0x004A4E80, name = "CSimpleAlphaAnim::DestroyScriptMetaTable", size = 0x25 },
    { at = 0x004A6E80, name = "CSimpleAlphaAnim::CreateScriptMetaTable", size = 0x19 },
  },
  globals = {
    { at = 0x00AC13A4, name = "CSimpleAlphaAnim::s_objectTypeName" },
    { at = 0x00AC1AB0, name = "CSimpleAlphaAnim::s_metatable" },
    { at = 0x00B499E0, name = "CSimpleAlphaAnim::s_objectType" },
  },
}
