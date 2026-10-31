-- IOMpqArchiveUnit in Wow.exe 3.3.5a (build 12340, x86).
return {
  functions = {
    { at = 0x00431EB0, name = "IOMpqArchiveUnit::GetFileSize", size = 0x1B },
    { at = 0x00431ED0, name = "IOMpqArchiveUnit::GetCompressedSize", size = 0x1B },
    { at = 0x00431EF0, name = "IOMpqArchiveUnit::GetPath", size = 0x7 },
    { at = 0x00431F00, name = "IOMpqArchiveUnit::GetBaseUnit", size = 0x7 },
    { at = 0x00431F10, name = "IOMpqArchiveUnit::GetOffset", size = 0xD },
    { at = 0x00431F20, name = "IOMpqArchiveUnit::GetFileTime", size = 0xD },
    { at = 0x00431F30, name = "IOMpqArchiveUnit::GetCrc", size = 0x7, aka = { "CMapObjGroup::GetLiquidType" }, conv = "thiscall", ret = "int32_t", params = { "void* self" } },
    { at = 0x00431F40, name = "IOMpqArchiveUnit::GetMd5", size = 0x7 },
    { at = 0x00431F50, name = "IOMpqArchiveUnit::HasMd5Check", size = 0x7 },
    { at = 0x00431F60, name = "IOMpqArchiveUnit::GetFlags", size = 0x7 },
    { at = 0x00431F70, name = "IOMpqArchiveUnit::IsEncrypted", size = 0xE },
    { at = 0x00431F80, name = "IOMpqArchiveUnit::DisableMd5Check", size = 0x1D },
    { at = 0x00431FA0, name = "IOMpqArchiveUnit::MarkDeleted", size = 0x23 },
    { at = 0x00432010, name = "IOMpqArchiveUnit::~IOMpqArchiveUnit", size = 0x3B },
    { at = 0x00437640, name = "IOMpqArchiveUnit::IOMpqArchiveUnit", size = 0xD2 },
  },
}
