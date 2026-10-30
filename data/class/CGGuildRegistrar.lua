-- CGGuildRegistrar in Wow.exe 3.3.5a (build 12340, x86).
return {
  functions = {
    { at = 0x00599DD0, name = "CGGuildRegistrar::EnterWorld", size = 0x21 },
    { at = 0x00599E00, name = "CGGuildRegistrar::SetRegistrar", size = 0x87 },
    { at = 0x00599E90, name = "CGGuildRegistrar::CloseRegistrar", size = 0x3D },
    { at = 0x00599ED0, name = "CGGuildRegistrar::ValidateAndReportGuildName", size = 0x2E },
    { at = 0x0059A050, name = "CGGuildRegistrar::BuyGuildCharter", size = 0xDA },
  },
  globals = {
    { at = 0x00C0E558, name = "CGGuildRegistrar::m_petition" },
    { at = 0x00C0E570, name = "CGGuildRegistrar::m_registrar" },
  },
}
