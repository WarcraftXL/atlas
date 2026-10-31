-- CTexture in Wow.exe 3.3.5a (build 12340, x86).
return {
  functions = {
    { at = 0x004B8770, name = "CTexture::CTexture", size = 0xAF, conv = "thiscall", ret = "void*", params = { "void* self" } },
    { at = 0x004B8820, name = "CTexture::GetObjectName", size = 0x4 },
    { at = 0x004B8830, name = "CTexture::~CTexture", size = 0xD9 },
    { at = 0x004B91D0, name = "CTexture::~CTexture", size = 0x2B },
  },
  globals = {
    { at = 0x009F13B4, name = "CTexture::vftable" },
  },
  structs = {
    { name = "CTexture", size = 0x170,
      fields = {
        { off = 0x28, name = "m_flags", type = "u16", size = 0x2 },
        { off = 0x2A, name = "m_bestMip", type = "u8", size = 0x1 },
        { off = 0x2B, name = "m_alphaBits", type = "u8", size = 0x1 },
        { off = 0x2C, name = "m_status", type = "bytes", size = 0x14 },
        { off = 0x40, name = "m_asyncObject", type = "ptr", size = 0x4 },
        { off = 0x44, name = "m_gxTex", type = "ptr", size = 0x4 },
        { off = 0x48, name = "m_gxTexTarget", type = "u32", size = 0x4 },
        { off = 0x4C, name = "m_gxWidth", type = "u16", size = 0x2 },
        { off = 0x4E, name = "m_gxHeight", type = "u16", size = 0x2 },
        { off = 0x50, name = "m_gxTexFormat", type = "u32", size = 0x4 },
        { off = 0x54, name = "m_dataFormat", type = "u32", size = 0x4 },
        { off = 0x58, name = "m_gxTexFlags", type = "rec:CGxTexFlags", size = 0x4 },
        { off = 0x5C, name = "m_atlas", type = "ptr", size = 0x4 },
        { off = 0x60, name = "m_atlasBlockIndex", type = "i32", size = 0x4 },
        { off = 0x64, name = "m_link", type = "tmpl:TSLink<CTexture>", size = 0x8 },
        { off = 0x6C, name = "m_filename", type = "i8[260]", size = 0x104 },
      },
    },
  },
}
