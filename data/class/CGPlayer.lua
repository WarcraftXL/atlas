-- CGPlayer in Wow.exe 3.3.5a (build 12340, x86).
return {
  functions = {
    { at = 0x004D4200, name = "CGPlayer::DescriptorToMirrorOffset", size = 0x3A },
    { at = 0x004F5530, name = "CGPlayer::TotalFields", size = 0xB },
    { at = 0x004F5540, name = "CGPlayer::TotalRemoteFields", size = 0xB },
    { at = 0x004F5550, name = "CGPlayer::GetSavedIndexFromDataIndex", size = 0x51 },
    { at = 0x004F7290, name = "CGPlayer::GetDrunknessTurnValue", size = 0x4E },
    { at = 0x004F72E0, name = "CGPlayer::HasAuraVision", size = 0x28 },
    { at = 0x004FFD80, name = "CGPlayer::IsDrunk", size = 0x1A },
    { at = 0x00546100, name = "CGPlayer::HasZoneExplored", size = 0x4B },
    { at = 0x00584B00, name = "CGPlayer::GetBuybackPrice", size = 0x1E },
    { at = 0x005E0870, name = "CGPlayer::GetQuestLogEntry", size = 0x22 },
    { at = 0x0061DCB0, name = "CGPlayer::HasPvpMedal", size = 0x24 },
  },
  globals = {
    { at = 0x00AC4BC8, name = "CGPlayer::s_mirrorFields" },
    { at = 0x00AC4E80, name = "CGPlayer::s_localMirrorFields" },
  },
  structs = {
    { name = "CGPlayer", size = 0x8,
      fields = {
        { off = 0x0, name = "m_player", type = "ptr", size = 0x4 },
        { off = 0x4, name = "m_playerMirror", type = "ptr", size = 0x4 },
      },
    },
  },
}
