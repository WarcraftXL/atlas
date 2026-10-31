-- C4Vector in Wow.exe 3.3.5a (build 12340, x86).
return {
  functions = {
    { at = 0x00979110, name = "C4Vector::NormalizeSafe", size = 0x54 },
    { at = 0x00984C90, name = "C4Vector::C4Vector", size = 0x4C, conv = "thiscall", ret = "void*", params = { "void* self", "const void* color" } },
  },
  structs = {
    { name = "C4Vector", size = 0x10,
      fields = {
        { off = 0x0, name = "x", type = "f32", size = 0x4 },
        { off = 0x4, name = "y", type = "f32", size = 0x4 },
        { off = 0x8, name = "z", type = "f32", size = 0x4 },
        { off = 0xC, name = "w", type = "f32", size = 0x4 },
      },
    },
  },
}
