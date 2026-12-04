-- CDetailDoodadData in Wow.exe 3.3.5a (build 12340, x86).
return {
  functions = {
    { at = 0x007B1B10, name = "CDetailDoodadData::ModelLoadedCallback", size = 0x39 },
    { at = 0x007B3050, name = "CDetailDoodadData::Load", size = 0x77, conv = "thiscall", ret = "int32_t", params = { "void* self" } },
  },
  structs = {
    { name = "CDetailDoodadData", size = 0xC,
      fields = {
        { off = 0x0, name = "groundEffectDoodad", type = "ptr", size = 0x4, witness = 0x007B3050 },
        { off = 0x4, name = "model", type = "ptr", size = 0x4, witness = 0x007B1B10 },
        { off = 0x8, name = "texture", type = "ptr", size = 0x4, witness = 0x007B1B10 },
      },
    },
  },
}
