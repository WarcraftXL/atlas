-- C3Vector in Wow.exe 3.3.5a (build 12340, x86).
return {
  functions = {
    { at = 0x00408260, name = "C3Vector::Zero", size = 0xB },
    { at = 0x00482970, name = "C3Vector::operator+=", size = 0x24 },
    { at = 0x004C1D20, name = "C3Vector::operator-", size = 0x20 },
    { at = 0x004C3420, name = "C3Vector::Normalize", size = 0x35 },
    { at = 0x004C35A0, name = "C3Vector::operator*=", size = 0x22 },
    { at = 0x004C35D0, name = "C3Vector::operator/=", size = 0x22 },
    { at = 0x004C3600, name = "C3Vector::NormalizeSafe", size = 0x43, conv = "thiscall", ret = "void", params = { "float* vec3" } },
    { at = 0x00568680, name = "C3Vector::operator-=", size = 0x24 },
    { at = 0x005FEC70, name = "C3Vector::Cross", size = 0x3C },
    { at = 0x005FECF0, name = "C3Vector::Distance", size = 0x29 },
    { at = 0x00714D10, name = "C3Vector::Min", size = 0x5C },
    { at = 0x00714D70, name = "C3Vector::Max", size = 0x5C },
    { at = 0x007E2CE0, name = "C3Vector::Minimize", size = 0x31 },
    { at = 0x007E2D20, name = "C3Vector::Maximize", size = 0x31 },
    { at = 0x00978B70, name = "C3Vector::FlushDenormals", size = 0x68 },
    { at = 0x00982950, name = "C3Vector::C3Vector", size = 0x1C, conv = "thiscall", ret = "void*", params = { "void* self", "const void* source" } },
    { at = 0x00982970, name = "C3Vector::C3Vector", size = 0x3D },
    { at = 0x009829B0, name = "C3Vector::MajorAxis", size = 0x3D, conv = "thiscall", ret = "uint32_t", params = { "void* self" } },
    { at = 0x009829F0, name = "C3Vector::MinorAxis", size = 0x43 },
  },
  structs = {
    { name = "C3Vector", size = 0xC,
      fields = {
        { off = 0x0, name = "x", type = "f32", size = 0x4 },
        { off = 0x4, name = "y", type = "f32", size = 0x4 },
        { off = 0x8, name = "z", type = "f32", size = 0x4 },
      },
    },
  },
}
