-- CAaBox in Wow.exe 3.3.5a (build 12340, x86).
return {
  functions = {
    { at = 0x004F5DE0, name = "CAaBox::Center", size = 0x33 },
    { at = 0x005FECB0, name = "CAaBox::operator*=", size = 0x3A },
    { at = 0x006CB900, name = "CAaBox::CAaBox", size = 0x2D },
    { at = 0x006CB930, name = "CAaBox::ContainsPointExclusive", size = 0x60 },
    { at = 0x006FC150, name = "CAaBox::Expand", size = 0x3C },
    { at = 0x00705630, name = "CAaBox::operator+=", size = 0x3C },
    { at = 0x0070BCF0, name = "CAaBox::IsValid", size = 0x2F },
    { at = 0x0070BD20, name = "CAaBox::IsEmpty", size = 0x41 },
    { at = 0x0070BD70, name = "CAaBox::Expand", size = 0x38 },
    { at = 0x00715080, name = "CAaBox::Set", size = 0x47 },
    { at = 0x00715130, name = "CAaBox::operator|=", size = 0x6A },
    { at = 0x0075B5B0, name = "CAaBox::ContainsPoint", size = 0x60 },
    { at = 0x0078F370, name = "CAaBox::Intersects", size = 0x61, conv = "thiscall", ret = "bool", params = { "void* self", "void* arg1" } },
    { at = 0x0078F480, name = "CAaBox::CAaBox", size = 0x43 },
    { at = 0x007AE2B0, name = "CAaBox::IntersectsXY", size = 0x47 },
    { at = 0x007BD450, name = "CAaBox::IsInverted", size = 0x2F },
    { at = 0x00984860, name = "CAaBox::Transform", size = 0xC6 },
    { at = 0x00984930, name = "CAaBox::Bounding", size = 0x33D, conv = "cdecl", ret = "void*", params = { "void* out", "void* arg1", "uint32_t arg2" } },
  },
  structs = {
    { name = "CAaBox", size = 0x18,
      fields = {
        { off = 0x0, name = "b", type = "rec:C3Vector", size = 0xC },
        { off = 0xC, name = "t", type = "rec:C3Vector", size = 0xC },
      },
    },
  },
}
