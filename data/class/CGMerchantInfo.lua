-- CGMerchantInfo in Wow.exe 3.3.5a (build 12340, x86).
return {
  functions = {
    { at = 0x00584080, name = "CGMerchantInfo::GetItem", size = 0x2E },
    { at = 0x005840C0, name = "CGMerchantInfo::RefreshList", size = 0x1D },
    { at = 0x005840E0, name = "CGMerchantInfo::UpdateItemQuantity", size = 0x62 },
    { at = 0x00584150, name = "CGMerchantInfo::FindItemById", size = 0x43 },
    { at = 0x00584500, name = "CGMerchantInfo::SetMerchant", size = 0xA1 },
    { at = 0x005845B0, name = "CGMerchantInfo::CanRepair", size = 0x41 },
    { at = 0x00584600, name = "CGMerchantInfo::CloseMerchant", size = 0x80 },
    { at = 0x00584680, name = "CGMerchantInfo::GetItemStats", size = 0x4A },
    { at = 0x00584B20, name = "CGMerchantInfo::GetRepairCost", size = 0x8A },
    { at = 0x00584BB0, name = "CGMerchantInfo::SortBuybackItems", size = 0x1D6 },
    { at = 0x00584D90, name = "CGMerchantInfo::IsBuybackItem", size = 0x76 },
    { at = 0x00585F80, name = "CGMerchantInfo::EnterWorld", size = 0x5A },
    { at = 0x00585FE0, name = "CGMerchantInfo::LeaveWorld", size = 0x23 },
  },
  globals = {
    { at = 0x00BF90F8, name = "CGMerchantInfo::m_buybackSlots" },
    { at = 0x00BF9128, name = "CGMerchantInfo::m_items" },
    { at = 0x00BFA3E8, name = "CGMerchantInfo::m_merchant" },
    { at = 0x00BFA3F0, name = "CGMerchantInfo::m_numMerchantItems" },
    { at = 0x00BFA3F4, name = "CGMerchantInfo::m_numBuybackItems" },
    { at = 0x00BFA3F8, name = "CGMerchantInfo::m_pendingItemStats" },
  },
}
