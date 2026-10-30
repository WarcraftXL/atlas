-- CAaSphere in Wow.exe 3.3.5a (build 12340, x86).
return {
  functions = {
    { at = 0x006FC1E0, name = "CAaSphere::CAaSphere", size = 0x29 },
    { at = 0x007FA140, name = "CAaSphere::Box", size = 0x66 },
    { at = 0x009855F0, name = "CAaSphere::FindExtrema", size = 0x156 },
    { at = 0x00985750, name = "CAaSphere::BoundingAccurate", size = 0x153 },
  },
  structs = {
    { name = "CAaSphere", size = 0x10,
      fields = {
        { off = 0x0, name = "c", type = "rec:C3Vector", size = 0xC },
        { off = 0xC, name = "r", type = "f32", size = 0x4 },
      },
    },
  },
}
