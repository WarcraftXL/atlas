-- TEXTLINETEXTURE in Wow.exe 3.3.5a (build 12340, x86).
return {
  functions = {
    { at = 0x006C4440, name = "TEXTLINETEXTURE::WriteGeometry", size = 0x36D },
    { at = 0x006C4CD0, name = "TEXTLINETEXTURE::~TEXTLINETEXTURE", size = 0xAC },
    { at = 0x006C4D80, name = "TEXTLINETEXTURE::NewTextLineTexture", size = 0x9C },
    { at = 0x006C5930, name = "TEXTLINETEXTURE::Recycle", size = 0x7C },
    { at = 0x006C59B0, name = "TEXTLINETEXTURE::Shutdown", size = 0x14 },
  },
  globals = {
    { at = 0x00AD9BCC, name = "TEXTLINETEXTURE::s_freeTextLineTextures" },
    { at = 0x00C7D2D8, name = "TEXTLINETEXTURE::s_recycledBytes" },
  },
}
