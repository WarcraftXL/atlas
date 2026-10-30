-- CGContainer_C in Wow.exe 3.3.5a (build 12340, x86).
return {
  functions = {
    { at = 0x00706960, name = "CGContainer_C::SetStorage", size = 0x36 },
    { at = 0x007069A0, name = "CGContainer_C::Reenable", size = 0x3E },
    { at = 0x007069E0, name = "CGContainer_C::GetFreeSlots", size = 0x34 },
    { at = 0x00706A20, name = "CGContainer_C::CGContainer_C", size = 0xA2 },
    { at = 0x00706AD0, name = "CGContainer_C::GetBag", size = 0x7 },
    { at = 0x00706AE0, name = "CGContainer_C::~CGContainer_C", size = 0x75 },
    { at = 0x00706B60, name = "CGContainer_C::~CGContainer_C", size = 0x2B },
  },
  structs = {
    { name = "CGContainer_C", size = 0x778,
      fields = {
        { off = 0x3E0, name = "m_container" },
      },
    },
  },
}
