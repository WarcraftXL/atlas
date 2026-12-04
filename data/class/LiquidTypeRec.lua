-- LiquidTypeRec in Wow.exe 3.3.5a (build 12340, x86).
return {
  functions = {
    { at = 0x008B2710, name = "LiquidTypeRec::GetFilename", size = 0x6, conv = "cdecl", ret = "const char*", params = {} },
    { at = 0x008B2720, name = "LiquidTypeRec::Read", size = 0x36A, conv = "thiscall", ret = "bool", params = { "void* self", "void* file", "const char* stringBuffer" } },
  },
  structs = {
    { name = "LiquidTypeRec", size = 0xB4,
      fields = {
        { off = 0x0, name = "m_id", type = "i32", size = 0x4 },
        { off = 0x4, name = "m_name", type = "ptr", size = 0x4, witness = 0x008B2720 },
        { off = 0x8, name = "m_flags", type = "i32", size = 0x4, witness = 0x008B2720 },
        { off = 0xC, name = "m_basicType", type = "i32", size = 0x4, witness = 0x008B2720 },
        { off = 0x10, name = "m_soundID", type = "i32", size = 0x4, witness = 0x008B2720 },
        { off = 0x14, name = "m_spellID", type = "i32", size = 0x4, witness = 0x008B2720 },
        { off = 0x18, name = "m_maxDarkenDepth", type = "f32", size = 0x4, witness = 0x008B2720 },
        { off = 0x1C, name = "m_fogDarkenIntensity", type = "f32", size = 0x4, witness = 0x008B2720 },
        { off = 0x20, name = "m_ambDarkenIntensity", type = "f32", size = 0x4, witness = 0x008B2720 },
        { off = 0x24, name = "m_dirDarkenIntensity", type = "f32", size = 0x4, witness = 0x008B2720 },
        { off = 0x28, name = "m_lightID", type = "i32", size = 0x4, witness = 0x008B2720 },
        { off = 0x2C, name = "m_particleScale", type = "f32", size = 0x4, witness = 0x008B2720 },
        { off = 0x30, name = "m_particleMovement", type = "i32", size = 0x4, witness = 0x008B2720 },
        { off = 0x34, name = "m_particleTexSlots", type = "i32", size = 0x4, witness = 0x008B2720 },
        { off = 0x38, name = "m_materialID", type = "i32", size = 0x4, witness = 0x008B2720 },
        { off = 0x3C, name = "m_texture", type = "ptr[6]", size = 0x18, witness = 0x008B2720 },
        { off = 0x54, name = "m_color", type = "u32[2]", size = 0x8, witness = 0x008B2720 },
        { off = 0x5C, name = "m_float", type = "f32[18]", size = 0x48, witness = 0x008B2720 },
        { off = 0xA4, name = "m_int", type = "i32[4]", size = 0x10, witness = 0x008B2720 },
      },
    },
  },
}
