-- CMissileCollision in Wow.exe 3.3.5a (build 12340, x86).
return {
  functions = {
    { at = 0x006FC0A0, name = "CMissileCollision::ComputeHitSpheres", size = 0x50 },
    { at = 0x006FC0F0, name = "CMissileCollision::RemoveUnitFromSystem", size = 0x5F },
    { at = 0x006FC4A0, name = "CMissileCollision::ComputeUnitRank", size = 0x2CA },
    { at = 0x006FC920, name = "CMissileCollision::Alloc", size = 0x2F },
    { at = 0x006FC950, name = "CMissileCollision::Free", size = 0x5E },
    { at = 0x006FC9B0, name = "CMissileCollision::ComputeSegmentImpactTime", size = 0x88 },
    { at = 0x006FCA40, name = "CMissileCollision::MaybeAddUnitToSystem", size = 0x58 },
    { at = 0x006FCAA0, name = "CMissileCollision::MaybeAddUnitToWorkingList", size = 0xB2 },
    { at = 0x006FCB60, name = "CMissileCollision::Init", size = 0x1FE },
  },
  globals = {
    { at = 0x00CA0AD8, name = "CMissileCollision::s_pool" },
    { at = 0x00CA0ADC, name = "CMissileCollision::s_head" },
    { at = 0x00CA0AE0, name = "CMissileCollision::s_tail" },
  },
}
