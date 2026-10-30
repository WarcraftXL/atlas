-- CRect in Wow.exe 3.3.5a (build 12340, x86).
return {
  functions = {
    { at = 0x0047FC40, name = "CRect::ContainsPoint", size = 0x46 },
    { at = 0x00488D40, name = "CRect::IsPointInside", size = 0x46 },
    { at = 0x0048EDE0, name = "CRect::operator&=", size = 0x52 },
  },
  structs = {
    { name = "CRect", size = 0x10,
      fields = {
        { off = 0x0, name = "minY", type = "f32", size = 0x4 },
        { off = 0x4, name = "minX", type = "f32", size = 0x4 },
        { off = 0x8, name = "maxY", type = "f32", size = 0x4 },
        { off = 0xC, name = "maxX", type = "f32", size = 0x4 },
      },
    },
  },
}
