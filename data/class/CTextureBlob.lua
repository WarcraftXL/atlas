-- CTextureBlob in Wow.exe 3.3.5a (build 12340, x86).
return {
  functions = {
    { at = 0x004BFF30, name = "CTextureBlob::~CTextureBlob", size = 0x88 },
    { at = 0x004C0210, name = "CTextureBlob::FindBlob", size = 0x50 },
    { at = 0x004C02F0, name = "CTextureBlob::GetTexture", size = 0x38, conv = "cdecl", ret = "void*", params = { "const char* file_name" } },
    { at = 0x004C0330, name = "CTextureBlob::RemoveTextures", size = 0x83 },
    { at = 0x004C06C0, name = "CTextureBlob::UnloadAll", size = 0x49 },
    { at = 0x004C0710, name = "CTextureBlob::CreateTexture", size = 0x174, conv = "cdecl", ret = "int32_t", params = { "void* texture", "void* blob_texture" } },
    { at = 0x004C0E60, name = "CTextureBlob::HashTexture", size = 0xBD },
    { at = 0x004C0F20, name = "CTextureBlob::HashTextures", size = 0x2F },
    { at = 0x004C0F50, name = "CTextureBlob::Load", size = 0xD7 },
    { at = 0x004C1030, name = "CTextureBlob::RebuildHashTable", size = 0x86 },
    { at = 0x004C10C0, name = "CTextureBlob::Unload", size = 0x79 },
  },
  structs = {
    { name = "CTextureBlob", size = 0x120,
      fields = {
        { off = 0x0, name = "m_filename", type = "i8[260]", size = 0x104, witness = 0x004BFF30 },
        { off = 0x104, name = "m_fileData", type = "ptr", size = 0x4, witness = 0x004C0F50 },
        { off = 0x108, name = "m_textures", type = "ptr", size = 0x4, witness = 0x004C0F50 },
        { off = 0x10C, name = "m_textureCount", type = "u32", size = 0x4, witness = 0x004C0F50 },
        { off = 0x110, name = "m_names", type = "ptr", size = 0x4, witness = 0x004C0F50 },
        { off = 0x114, name = "m_levelData", type = "ptr", size = 0x4, witness = 0x004C0F50 },
      },
    },
  },
}
