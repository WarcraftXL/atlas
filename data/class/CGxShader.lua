-- CGxShader in Wow.exe 3.3.5a (build 12340, x86).
return {
  functions = {
    { at = 0x00689A50, name = "CGxShader::Valid", size = 0x1F, conv = "thiscall", ret = "int32_t", params = { "void* self" } },
    { at = 0x00689A70, name = "CGxShader::Load", size = 0xE5 },
    { at = 0x00689B60, name = "CGxShader::~CGxShader", size = 0x28 },
  },
  structs = {
    { name = "CGxShader", size = 0x58,
      fields = {
        { off = 0x18, name = "m_key.m_str" },
        { off = 0x1C, name = "m_refCount" },
        { off = 0x20, name = "m_apiSpecific" },
        { off = 0x24, name = "m_target" },
        { off = 0x2C, name = "m_valid" },
        { off = 0x30, name = "m_loaded" },
        { off = 0x48, name = "m_code" },
        { off = 0x4C, name = "m_code.m_count" },
        { off = 0x50, name = "m_code.m_data" },
      },
    },
  },
}
