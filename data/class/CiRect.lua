-- CiRect in Wow.exe 3.3.5a (build 12340, x86).
return {
  functions = {
    { at = 0x00683A80, name = "CiRect::operator&=", size = 0x52, conv = "thiscall", ret = "void*", params = { "void* self", "void* out", "void* arg1" } },
  },
  structs = {
    { name = "CiRect", size = 0x10,
      fields = {
        { off = 0x0, name = "minY", type = "i32", size = 0x4 },
        { off = 0x4, name = "minX", type = "i32", size = 0x4 },
        { off = 0x8, name = "maxY", type = "i32", size = 0x4 },
        { off = 0xC, name = "maxX", type = "i32", size = 0x4 },
      },
    },
  },
}
