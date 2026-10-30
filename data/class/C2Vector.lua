-- C2Vector in Wow.exe 3.3.5a (build 12340, x86).
return {
  functions = {
    { at = 0x004079C0, name = "C2Vector::C2Vector", size = 0x8 },
    { at = 0x0048B820, name = "C2Vector::NormalizeSafe", size = 0x32 },
    { at = 0x004C4DF0, name = "C2Vector::C2Vector", size = 0x16 },
    { at = 0x006FF6A0, name = "C2Vector::Normalize", size = 0x20 },
  },
  structs = {
    { name = "C2Vector", size = 0x8,
      fields = {
        { off = 0x0, name = "x", type = "f32", size = 0x4 },
        { off = 0x4, name = "y", type = "f32", size = 0x4 },
      },
    },
  },
}
