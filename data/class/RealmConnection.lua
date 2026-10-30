-- RealmConnection in Wow.exe 3.3.5a (build 12340, x86).
return {
  functions = {
    { at = 0x00464350, name = "RealmConnection::HandleConnect", size = 0x3B },
    { at = 0x00464390, name = "RealmConnection::HandleDisconnect", size = 0x39 },
    { at = 0x004643D0, name = "RealmConnection::HandleCantConnect", size = 0x39 },
    { at = 0x00464410, name = "RealmConnection::HandleAddonInfo", size = 0x4A },
    { at = 0x00464460, name = "RealmConnection::HandleCharacterLoginFailed", size = 0x29 },
    { at = 0x00464490, name = "RealmConnection::SetSelectedRealm", size = 0x22 },
    { at = 0x00464640, name = "RealmConnection::HandleAuthResponse", size = 0xE8, conv = "thiscall", ret = "int32_t", params = { "void* self", "uint32_t msg_id", "uint32_t time", "void* msg" } },
    { at = 0x00464730, name = "RealmConnection::HandleClientCacheVersion", size = 0x49 },
    { at = 0x00464780, name = "RealmConnection::HandleCharacterCreate", size = 0x29 },
    { at = 0x004647B0, name = "RealmConnection::HandleCharacterDelete", size = 0x29 },
    { at = 0x004647E0, name = "RealmConnection::HandleLogoutResponse", size = 0x4B },
    { at = 0x00464830, name = "RealmConnection::HandleAuthChallenge", size = 0x210 },
    { at = 0x00464A40, name = "RealmConnection::RequestCharacterEnum", size = 0x66 },
    { at = 0x00464AB0, name = "RealmConnection::RequestCharacterLogin", size = 0x78, conv = "thiscall", ret = "void", params = { "void* self", "uint64_t guid", "int32_t a2" } },
    { at = 0x00464BC0, name = "RealmConnection::PollNet", size = 0x42 },
    { at = 0x00464C10, name = "RealmConnection::HandleCharEnum", size = 0x33D, conv = "thiscall", ret = "int32_t", params = { "void* self", "uint32_t msg_id", "uint32_t time", "void* msg" } },
    { at = 0x00464F50, name = "RealmConnection::MessageHandler", size = 0x18F },
    { at = 0x004650E0, name = "RealmConnection::RealmConnection", size = 0x1B7 },
    { at = 0x00465320, name = "RealmConnection::~RealmConnection", size = 0x129 },
    { at = 0x00465450, name = "RealmConnection::~RealmConnection", size = 0x2B },
  },
  globals = {
    { at = 0x00AB953C, name = "RealmConnection::s_allRealmConnections" },
    { at = 0x00B38CA8, name = "RealmConnection::s_allRealmConnectionsCrit" },
  },
}
