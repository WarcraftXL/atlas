-- CGGameObject_C_Type_WorldObj in Wow.exe 3.3.5a (build 12340, x86).
return {
  functions = {
    { at = 0x0070B270, name = "CGGameObject_C_Type_WorldObj::PostInitWithStats", size = 0xA, aka = { "CGGameObject_C_Type_WorldObj::PostReenable" } },
    { at = 0x0070B280, name = "CGGameObject_C_Type_WorldObj::Disable", size = 0xA },
    { at = 0x0070B290, name = "CGGameObject_C_Type_WorldObj::DestroyWorldObj", size = 0x1C },
    { at = 0x0070B2B0, name = "CGGameObject_C_Type_WorldObj::SequenceFinishedHandler", size = 0x7F },
    { at = 0x0070D900, name = "CGGameObject_C_Type_WorldObj::~CGGameObject_C_Type_WorldObj", size = 0x45 },
    { at = 0x00711A10, name = "CGGameObject_C_Type_WorldObj::CreateWorldObj", size = 0x99 },
    { at = 0x0095CB40, name = "CGGameObject_C_Type_WorldObj::GetMapObjectTransportID", size = 0x4, aka = { "CLCDGfxBase::GetBitmapInfo" } },
  },
  structs = {
    { name = "CGGameObject_C_Type_WorldObj", size = 0x14,
      fields = {
        { off = 0x10, name = "m_worldObject" },
      },
    },
  },
}
