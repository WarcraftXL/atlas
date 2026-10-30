-- CSimpleCamera in Wow.exe 3.3.5a (build 12340, x86).
return {
  functions = {
    { at = 0x005FEE70, name = "CSimpleCamera::FOV", size = 0x4 },
    { at = 0x005FEE80, name = "CSimpleCamera::Forward", size = 0x1B },
    { at = 0x005FEEA0, name = "CSimpleCamera::Right", size = 0x1B },
    { at = 0x005FEEC0, name = "CSimpleCamera::Up", size = 0x1B },
    { at = 0x00607BD0, name = "CSimpleCamera::SetFacing", size = 0x26 },
    { at = 0x00607C00, name = "CSimpleCamera::GetScene", size = 0x16 },
    { at = 0x00607C20, name = "CSimpleCamera::CSimpleCamera", size = 0x70 },
    { at = 0x00607C90, name = "CSimpleCamera::SetScreenAspect", size = 0x1A },
    { at = 0x00607CB0, name = "CSimpleCamera::SetGxProjectionAndView", size = 0x132 },
    { at = 0x006080F0, name = "CSimpleCamera::SetFacing", size = 0x16 },
    { at = 0x00608110, name = "CSimpleCamera::SetFacing", size = 0x19 },
  },
  globals = {
    { at = 0x00A1E864, name = "CSimpleCamera::vftable" },
  },
  structs = {
    { name = "CSimpleCamera", size = 0x48,
      fields = {
        { off = 0x0, name = "vfptr", type = "vfptr", size = 0x4, witness = 0x00607C20 },
        { off = 0x8, name = "m_position", type = "f32[3]", size = 0xC, witness = 0x00607C20 },
        { off = 0x14, name = "m_facing", type = "f32[9]", size = 0x24, witness = 0x005FEE80 },
        { off = 0x14, name = "m_facing.a0" },
        { off = 0x20, name = "m_facing.b0" },
        { off = 0x2C, name = "m_facing.c0" },
        { off = 0x38, name = "m_nearZ" },
        { off = 0x3C, name = "m_farZ" },
        { off = 0x40, name = "m_fov", type = "f32", size = 0x4, witness = 0x005FEE70 },
        { off = 0x44, name = "m_aspect" },
      },
    },
  },
}
