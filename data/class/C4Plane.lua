-- C4Plane in Wow.exe 3.3.5a (build 12340, x86).
return {
  functions = {
    { at = 0x005FEE40, name = "C4Plane::C4Plane", size = 0x2B },
    { at = 0x007912C0, name = "C4Plane::From3Pos", size = 0xB8, conv = "thiscall", ret = "void", params = { "void* self", "void* arg1", "void* arg2", "void* arg3" } },
  },
  structs = {
    { name = "C4Plane", size = 0x10,
      fields = {
        { off = 0x0, name = "n", type = "rec:C3Vector", size = 0xC },
        { off = 0xC, name = "d", type = "f32", size = 0x4 },
      },
    },
  },
}
