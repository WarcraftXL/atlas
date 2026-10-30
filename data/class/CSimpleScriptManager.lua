-- CSimpleScriptManager in Wow.exe 3.3.5a (build 12340, x86).
return {
  functions = {
    { at = 0x007581A0, name = "CSimpleScriptManager::UnregisterCallback", size = 0x4B },
    { at = 0x007581F0, name = "CSimpleScriptManager::RegisterCallback", size = 0x2A },
    { at = 0x00758220, name = "CSimpleScriptManager::CopyGlobal", size = 0x52 },
    { at = 0x00758280, name = "CSimpleScriptManager::Execute", size = 0xBB },
    { at = 0x00758340, name = "CSimpleScriptManager::FindFunction", size = 0x42 },
    { at = 0x00758390, name = "CSimpleScriptManager::GetFunction", size = 0x33 },
    { at = 0x00758480, name = "CSimpleScriptManager::CallFunction", size = 0x1A5 },
    { at = 0x007586E0, name = "CSimpleScriptManager::Uninit", size = 0xE6 },
    { at = 0x007587D0, name = "CSimpleScriptManager::CreateFunction", size = 0x3A4 },
    { at = 0x00758B80, name = "CSimpleScriptManager::Init", size = 0xC3 },
    { at = 0x00758C50, name = "CSimpleScriptManager::Create", size = 0x7B },
    { at = 0x00758CD0, name = "CSimpleScriptManager::Destroy", size = 0x55 },
  },
  globals = {
    { at = 0x00CA1610, name = "CSimpleScriptManager::s_callbacks" },
    { at = 0x00CA1650, name = "CSimpleScriptManager::s_instance" },
    { at = 0x00CA1654, name = "CSimpleScriptManager::s_callbackCount" },
  },
}
