-- CImVector in Wow.exe 3.3.5a (build 12340, x86).
return {
  functions = {
    { at = 0x0048BD20, name = "CImVector::Set", size = 0xBA },
    { at = 0x0057E480, name = "CImVector::InterpColorRGB", size = 0x69 },
    { at = 0x006ACC50, name = "CImVector::InterpColor", size = 0x86 },
    { at = 0x009851A0, name = "CImVector::operator=", size = 0x5B },
  },
  structs = {
    { name = "CImVector", size = 0x4,
      fields = {
        { off = 0x0, name = "b", type = "u8", size = 0x1 },
        { off = 0x1, name = "g", type = "u8", size = 0x1 },
        { off = 0x2, name = "r", type = "u8", size = 0x1 },
        { off = 0x3, name = "a", type = "u8", size = 0x1 },
      },
    },
  },
}
