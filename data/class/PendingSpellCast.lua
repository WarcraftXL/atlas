-- PendingSpellCast in Wow.exe 3.3.5a (build 12340, x86).
return {
  functions = {
    { at = 0x007FD830, name = "PendingSpellCast::HasValidTransports", size = 0xC3 },
    { at = 0x007FE8D0, name = "PendingSpellCast::IsCharmedUnitCast", size = 0x68 },
    { at = 0x00806700, name = "PendingSpellCast::OnSpellStartPacket", size = 0x3D0 },
    { at = 0x0080E1B0, name = "PendingSpellCast::OnSpellGo", size = 0x1D21 },
  },
  structs = {
    { name = "PendingSpellCast", size = 0x148,
      fields = {
        { off = 0x8, name = "m_data" },
        { off = 0x10, name = "m_data.m_caster" },
        { off = 0x20, name = "m_data.m_spellId" },
        { off = 0x24, name = "m_data.m_castCount" },
      },
    },
  },
}
