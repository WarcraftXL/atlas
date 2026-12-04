-- MINIMAPTILE in Wow.exe 3.3.5a (build 12340, x86).
return {
  functions = {
    { at = 0x0057D5F0, name = "MINIMAPTILE::BuildQuad", size = 0x26E },
    { at = 0x0057E540, name = "MINIMAPTILE::Render", size = 0xE7 },
    { at = 0x0057E630, name = "MINIMAPTILE::UpdateQuad", size = 0x14E },
  },
  structs = {
    { name = "MINIMAPTILE", size = 0xA4,
      fields = {
        { off = 0x90, name = "m_texture", type = "ptr", size = 0x4 },
        { off = 0x94, name = "m_flags", type = "u32", size = 0x4 },
      },
    },
  },
}
