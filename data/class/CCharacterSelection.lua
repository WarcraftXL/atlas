-- CCharacterSelection in Wow.exe 3.3.5a (build 12340, x86).
return {
  functions = {
    { at = 0x004E0110, name = "CCharacterSelection::ModelLoadedCallback", size = 0x41 },
    { at = 0x004E27C0, name = "CCharacterSelection::GuildCallback", size = 0xAD },
    { at = 0x004E2870, name = "CCharacterSelection::UpdateCharacterName", size = 0x161 },
    { at = 0x004E29E0, name = "CCharacterSelection::UpdateCharacterInfo", size = 0x1E6 },
    { at = 0x004E2BD0, name = "CCharacterSelection::UpdateCharacterNameDeclension", size = 0x5D },
    { at = 0x004E2EF0, name = "CCharacterSelection::GetCharacterDisplay", size = 0x20 },
    { at = 0x004E2F10, name = "CCharacterSelection::Idle", size = 0x43 },
    { at = 0x004E3120, name = "CCharacterSelection::OnHide", size = 0x14 },
    { at = 0x004E38F0, name = "CCharacterSelection::Shutdown", size = 0x12D },
    { at = 0x004E3A20, name = "CCharacterSelection::GenericLightingCallback", size = 0x1E5 },
    { at = 0x004E3C10, name = "CCharacterSelection::SetBackgroundModel", size = 0x87 },
    { at = 0x004E3CA0, name = "CCharacterSelection::EnumerateCharactersCallback", size = 0x2D },
    { at = 0x004E3CD0, name = "CCharacterSelection::ShowCharacter", size = 0x80A },
    { at = 0x004E4610, name = "CCharacterSelection::UpdateCharacterList", size = 0x1DA },
    { at = 0x004E47F0, name = "CCharacterSelection::ClearCharacterList", size = 0x87 },
  },
  globals = {
    { at = 0x00AC436C, name = "CCharacterSelection::s_selectionIndex" },
    { at = 0x00B6B1FC, name = "CCharacterSelection::m_modelFrame" },
    { at = 0x00B6B200, name = "CCharacterSelection::s_characterCount" },
    { at = 0x00B6B204, name = "CCharacterSelection::s_charFacing" },
    { at = 0x00B6B208, name = "CCharacterSelection::s_raceRestrictions" },
    { at = 0x00B6B238, name = "CCharacterSelection::s_characterList" },
  },
}
