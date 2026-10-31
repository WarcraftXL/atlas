-- CGxTexFlags in Wow.exe 3.3.5a (build 12340, x86).
return {
  functions = {
    { at = 0x004B5820, name = "CGxTexFlags::operator==", size = 0xA3 },
    { at = 0x00681BE0, name = "CGxTexFlags::CGxTexFlags", size = 0xCB, conv = "thiscall", ret = "void*", params = { "void* self", "uint32_t arg1", "uint32_t arg2", "uint32_t arg3", "uint32_t arg4", "uint32_t arg5", "uint32_t arg6", "uint32_t arg7", "uint32_t arg8", "uint32_t arg9", "uint32_t arg10" } },
    { at = 0x00683AE0, name = "CGxTexFlags::operator!=", size = 0xA3 },
  },
  structs = {
    { name = "CGxTexFlags", size = 0x4,
      fields = {
        { off = 0x0, name = "m_filter", type = "u32", size = 0x4, bits = { 0, 3 }, witness = 0x00681BE0 },
        { off = 0x0, name = "m_wrapU", type = "u32", size = 0x4, bits = { 3, 1 }, witness = 0x00681BE0 },
        { off = 0x0, name = "m_wrapV", type = "u32", size = 0x4, bits = { 4, 1 }, witness = 0x00681BE0 },
        { off = 0x0, name = "m_forceMipTracking", type = "u32", size = 0x4, bits = { 5, 1 }, witness = 0x00681BE0 },
        { off = 0x0, name = "m_generateMipMaps", type = "u32", size = 0x4, bits = { 6, 1 }, witness = 0x00681BE0 },
        { off = 0x0, name = "m_renderTarget", type = "u32", size = 0x4, bits = { 7, 1 }, witness = 0x00681BE0 },
        { off = 0x0, name = "m_bit8", type = "u32", size = 0x4, bits = { 8, 1 }, witness = 0x00681BE0 },
        { off = 0x0, name = "m_maxAnisotropy", type = "u32", size = 0x4, bits = { 9, 5 }, witness = 0x00681BE0 },
        { off = 0x0, name = "m_bit14", type = "u32", size = 0x4, bits = { 14, 1 }, witness = 0x00681BE0 },
        { off = 0x0, name = "m_bit15", type = "u32", size = 0x4, bits = { 15, 1 }, witness = 0x00681BE0 },
      },
    },
  },
}
