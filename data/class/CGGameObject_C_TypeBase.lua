-- CGGameObject_C_TypeBase in Wow.exe 3.3.5a (build 12340, x86).
return {
  functions = {
    { at = 0x004D5FF0, name = "CGGameObject_C_TypeBase::GetBaseAlpha", size = 0x3, aka = { "CGObject_C::GetBaseAlpha" } },
    { at = 0x006B1B80, name = "CGGameObject_C_TypeBase::HandleAnimEvent", size = 0x3, aka = { "RealmResponse::OnChangeArenaTeamRating", "RealmResponse::OnServerInfo", "WowConnectionResponse::WCDataReady", "ClientRealmResponseAdapter::GameServerResult", "ClientRealmResponseAdapter::OnAccountOnline" } },
    { at = 0x006F1700, name = "CGGameObject_C_TypeBase::GetSpeed", size = 0x7, aka = { "CGObject_C::GetSpeed", "CObjectEffectModifier::InputNone" } },
    { at = 0x0070B220, name = "CGGameObject_C_TypeBase::DebugStatus", size = 0x6 },
    { at = 0x0070BDB0, name = "CGGameObject_C_TypeBase::CanHighlight", size = 0x7 },
    { at = 0x0070BDC0, name = "CGGameObject_C_TypeBase::GetSequenceTimeFromRealTime", size = 0xA },
    { at = 0x0070BDD0, name = "CGGameObject_C_TypeBase::GetInteractDistance", size = 0x4 },
    { at = 0x0070C2B0, name = "CGGameObject_C_TypeBase::GetPosition", size = 0x21 },
    { at = 0x0070C2E0, name = "CGGameObject_C_TypeBase::GetRawPosition", size = 0x27 },
    { at = 0x0070C310, name = "CGGameObject_C_TypeBase::GetFacing", size = 0x1E },
    { at = 0x0070C330, name = "CGGameObject_C_TypeBase::GetRawFacing", size = 0x10 },
    { at = 0x0070F9B0, name = "CGGameObject_C_TypeBase::CanChangeCursor", size = 0xB5 },
    { at = 0x0070FA70, name = "CGGameObject_C_TypeBase::CheckRange", size = 0x254 },
    { at = 0x007112A0, name = "CGGameObject_C_TypeBase::CanUse", size = 0x1C3 },
    { at = 0x00711470, name = "CGGameObject_C_TypeBase::CanUseNow", size = 0x249 },
    { at = 0x007116C0, name = "CGGameObject_C_TypeBase::Use", size = 0x30F },
    { at = 0x00959DE0, name = "CGGameObject_C_TypeBase::Animate", size = 0x8, aka = { "CGObject_C::IsCollidable", "CLCDOutput::DoesBitmapNeedUpdate" } },
  },
  structs = {
    { name = "CGGameObject_C_TypeBase", size = 0x10,
      fields = {
        { off = 0x4, name = "m_owner" },
      },
    },
  },
}
