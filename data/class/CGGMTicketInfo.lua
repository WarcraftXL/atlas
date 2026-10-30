-- CGGMTicketInfo in Wow.exe 3.3.5a (build 12340, x86).
return {
  functions = {
    { at = 0x005AC100, name = "CGGMTicketInfo::ShutdownGame", size = 0x54 },
    { at = 0x005AC160, name = "CGGMTicketInfo::EnterWorld", size = 0xD },
    { at = 0x005AC8F0, name = "CGGMTicketInfo::CreateTicket", size = 0x259 },
    { at = 0x005AD600, name = "CGGMTicketInfo::InitializeGame", size = 0x8F },
  },
  globals = {
    { at = 0x00C1E8D0, name = "CGGMTicketInfo::m_ticketID" },
    { at = 0x00C1E8D4, name = "CGGMTicketInfo::m_responseID" },
  },
}
