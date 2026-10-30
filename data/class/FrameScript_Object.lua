-- FrameScript_Object in Wow.exe 3.3.5a (build 12340, x86).
return {
  functions = {
    { at = 0x00482AA0, name = "FrameScript_Object::GetDisplayName", size = 0x11 },
    { at = 0x00488380, name = "FrameScript_Object::GetLuaObjectRef", size = 0x15, conv = "thiscall", ret = "int", params = { "void* object" } },
    { at = 0x00816790, name = "FrameScript_Object::CreateScriptMetaTable", size = 0x43 },
    { at = 0x008167E0, name = "FrameScript_Object::FillScriptMethodTable", size = 0x42, conv = "cdecl", ret = "void", params = { "void* target", "const ScriptMethod* methods", "int count" } },
    { at = 0x00816830, name = "FrameScript_Object::GetScriptByName", size = 0x35 },
    { at = 0x00816870, name = "FrameScript_Object::GetScriptTime", size = 0x55 },
    { at = 0x00819810, name = "FrameScript_Object::ScriptIx::~ScriptIx", size = 0x1B },
    { at = 0x00819830, name = "FrameScript_Object::FrameScript_Object", size = 0x1B },
    { at = 0x00819850, name = "FrameScript_Object::~FrameScript_Object", size = 0x22 },
    { at = 0x00819880, name = "FrameScript_Object::RegisterScriptObject", size = 0x138 },
    { at = 0x008199C0, name = "FrameScript_Object::UnregisterScriptObject", size = 0x98 },
    { at = 0x00819E50, name = "FrameScript_Object::~FrameScript_Object", size = 0x43 },
    { at = 0x0081A2C0, name = "FrameScript_Object::RunScript", size = 0x27 },
    { at = 0x0081B330, name = "FrameScript_Object::IsScriptEventRegistered", size = 0x48 },
    { at = 0x0081B380, name = "FrameScript_Object::RegisterScriptEvent", size = 0x87 },
    { at = 0x0081B410, name = "FrameScript_Object::UnregisterScriptEvent", size = 0x5D },
    { at = 0x0081B470, name = "FrameScript_Object::RegisterAllScriptEvents", size = 0x41 },
    { at = 0x0081B4C0, name = "FrameScript_Object::UnregisterAllScriptEvents", size = 0x41 },
  },
  globals = {
    { at = 0x00D3F778, name = "FrameScript_Object::s_objectTypes" },
  },
}
