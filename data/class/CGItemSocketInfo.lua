-- CGItemSocketInfo in Wow.exe 3.3.5a (build 12340, x86).
return {
  functions = {
    { at = 0x005C4470, name = "CGItemSocketInfo::GetGemItemForSlot", size = 0x5D },
    { at = 0x005C44F0, name = "CGItemSocketInfo::EnterWorld", size = 0x59 },
    { at = 0x005C4680, name = "CGItemSocketInfo::SetItem", size = 0xFC },
    { at = 0x005C4780, name = "CGItemSocketInfo::SetGem", size = 0x144 },
    { at = 0x005C48D0, name = "CGItemSocketInfo::GemMatchesSocket", size = 0x94 },
    { at = 0x005C4970, name = "CGItemSocketInfo::IsSocketItemBoundTradeable", size = 0x4D },
    { at = 0x005C4EE0, name = "CGItemSocketInfo::LeaveWorld", size = 0xD },
    { at = 0x005C4EF0, name = "CGItemSocketInfo::UpdateItem", size = 0x50 },
    { at = 0x005C4F40, name = "CGItemSocketInfo::RemoveItem", size = 0xAD },
    { at = 0x005C4FF0, name = "CGItemSocketInfo::Accept", size = 0xEC },
    { at = 0x005C50E0, name = "CGItemSocketInfo::IsSocketItemRefundable", size = 0x75 },
  },
  globals = {
    { at = 0x00C20FA8, name = "CGItemSocketInfo::m_gemContainerSlot" },
    { at = 0x00C20FB0, name = "CGItemSocketInfo::m_gemItemContainer" },
    { at = 0x00C20FC8, name = "CGItemSocketInfo::m_gemItems" },
    { at = 0x00C20FE0, name = "CGItemSocketInfo::m_socketItem" },
    { at = 0x00C20FE8, name = "CGItemSocketInfo::m_socketItemStats" },
  },
}
