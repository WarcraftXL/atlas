-- C4Quaternion in Wow.exe 3.3.5a (build 12340, x86).
return {
  functions = {
    { at = 0x00982340, name = "C4Quaternion::C4Quaternion", size = 0xBB },
    { at = 0x00982400, name = "C4Quaternion::FromAngleAxis", size = 0x55 },
    { at = 0x00982460, name = "C4Quaternion::Slerp", size = 0x10C },
    { at = 0x00982570, name = "C4Quaternion::NormalizeApprox", size = 0xBF },
    { at = 0x00982630, name = "C4Quaternion::Nlerp", size = 0x6F },
    { at = 0x009828B0, name = "C4Quaternion::FromRotationMatrix", size = 0x58 },
    { at = 0x00982910, name = "C4Quaternion::FromRotationMatrix", size = 0x33 },
  },
  structs = {
    { name = "C4Quaternion", size = 0x10,
      fields = {
        { off = 0x0, name = "x", type = "f32", size = 0x4 },
        { off = 0x4, name = "y", type = "f32", size = 0x4 },
        { off = 0x8, name = "z", type = "f32", size = 0x4 },
        { off = 0xC, name = "w", type = "f32", size = 0x4 },
      },
    },
  },
}
