-- ShipPath in Wow.exe 3.3.5a (build 12340, x86).
return {
  functions = {
    { at = 0x007F7660, name = "ShipPath::GetDecelDistance", size = 0x82 },
    { at = 0x007F76F0, name = "ShipPath::GetAccelDecelDistance", size = 0xD1 },
    { at = 0x007F77D0, name = "ShipPath::TimeInRange", size = 0x3F },
    { at = 0x007F7810, name = "ShipPath::GetPathTime", size = 0x2C },
    { at = 0x007F7840, name = "ShipPath::UpdatePathTime", size = 0x71 },
    { at = 0x007F78C0, name = "ShipPath::SetTimeOffsetToPoint", size = 0x2B },
    { at = 0x007F7A60, name = "ShipPath::LegTimeAccel", size = 0x6C },
    { at = 0x007F7B30, name = "ShipPath::GetRollAndPitch", size = 0x200 },
    { at = 0x007F7D30, name = "ShipPath::FindLegAndSegment", size = 0x9E },
    { at = 0x007F7DD0, name = "ShipPath::ComputeRollAndPitch", size = 0x1E9 },
    { at = 0x007F7FC0, name = "ShipPath::SetTotalPathTime", size = 0x3C },
    { at = 0x007F8000, name = "ShipPath::WaitAtNextPausePoint", size = 0x9F },
    { at = 0x007F80A0, name = "ShipPath::WaitAtCurrentLocation", size = 0x71 },
    { at = 0x007F8120, name = "ShipPath::SetTimeOffset", size = 0x51 },
    { at = 0x007F82B0, name = "ShipPath::GetPosition", size = 0x3AB },
    { at = 0x007F8660, name = "ShipPath::BuildLeg", size = 0x673 },
    { at = 0x007F90F0, name = "ShipPath::BuildLegs", size = 0x1FB },
    { at = 0x007F92F0, name = "ShipPath::Init", size = 0x2E },
  },
}
