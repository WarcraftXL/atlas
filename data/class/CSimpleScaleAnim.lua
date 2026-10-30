-- CSimpleScaleAnim in Wow.exe 3.3.5a (build 12340, x86).
return {
  functions = {
    { at = 0x00497720, name = "CSimpleScaleAnim::SetScale", size = 0x46 },
    { at = 0x004980D0, name = "CSimpleScaleAnim::GetScale", size = 0x1F },
    { at = 0x004980F0, name = "CSimpleScaleAnim::Apply", size = 0x54, conv = "thiscall", ret = "void", params = { "void* self", "uint32_t arg1" } },
    { at = 0x00498150, name = "CSimpleScaleAnim::ApplyInverse", size = 0x98 },
    { at = 0x00498F70, name = "CSimpleScaleAnim::IsA", size = 0x2D },
    { at = 0x00498FA0, name = "CSimpleScaleAnim::IsA", size = 0x59 },
    { at = 0x00499000, name = "CSimpleScaleAnim::GetObjectTypeName", size = 0x6 },
    { at = 0x00499010, name = "CSimpleScaleAnim::GetScriptMetaTable", size = 0x6 },
    { at = 0x00499810, name = "CSimpleScaleAnim::~CSimpleScaleAnim", size = 0x2D },
    { at = 0x00499CC0, name = "CSimpleScaleAnim::CSimpleScaleAnim", size = 0x40 },
    { at = 0x0049BD20, name = "CSimpleScaleAnim::LoadXML", size = 0x1D3 },
    { at = 0x004A4D40, name = "CSimpleScaleAnim::RegisterScriptMethods", size = 0x2D },
    { at = 0x004A4D70, name = "CSimpleScaleAnim::DestroyScriptMetaTable", size = 0x25 },
    { at = 0x004A6770, name = "CSimpleScaleAnim::CreateScriptMetaTable", size = 0x19 },
  },
  globals = {
    { at = 0x00AC1398, name = "CSimpleScaleAnim::s_objectTypeName" },
    { at = 0x00AC1A44, name = "CSimpleScaleAnim::s_metatable" },
    { at = 0x00B499EC, name = "CSimpleScaleAnim::s_objectType" },
  },
}
