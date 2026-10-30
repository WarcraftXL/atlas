-- IOMpqReadUnit in Wow.exe 3.3.5a (build 12340, x86).
return {
  functions = {
    { at = 0x00426890, name = "IOMpqReadUnit::GetFileSize", size = 0x18 },
    { at = 0x00429770, name = "IOMpqReadUnit::GetType", size = 0x6 },
    { at = 0x0042BAC0, name = "IOMpqReadUnit::VerifyBlocks", size = 0xB0 },
    { at = 0x0042FB60, name = "IOMpqReadUnit::CountCompressed", size = 0x5D },
    { at = 0x0042FBC0, name = "IOMpqReadUnit::ReadRun", size = 0x98 },
    { at = 0x0042FC60, name = "IOMpqReadUnit::CountUncompressed", size = 0x5D },
    { at = 0x0042FCC0, name = "IOMpqReadUnit::VerifyRun", size = 0xBA },
    { at = 0x00430EB0, name = "IOMpqReadUnit::IOMpqReadUnit", size = 0xC9 },
    { at = 0x00430F80, name = "IOMpqReadUnit::~IOMpqReadUnit", size = 0x4E },
    { at = 0x00430FD0, name = "IOMpqReadUnit::IOMpqReadUnit", size = 0x88 },
    { at = 0x004342F0, name = "IOMpqReadUnit::ReadSectors", size = 0x9E },
    { at = 0x004351E0, name = "IOMpqReadUnit::Create", size = 0xAC },
    { at = 0x00435290, name = "IOMpqReadUnit::CreateSingle", size = 0xAC },
    { at = 0x00459A00, name = "IOMpqReadUnit::LoadSectorTable", size = 0x184 },
    { at = 0x00459B90, name = "IOMpqReadUnit::DecompressBlocks", size = 0x144 },
    { at = 0x0045B4E0, name = "IOMpqReadUnit::DecompressRun", size = 0xBA },
    { at = 0x0045D860, name = "IOMpqReadUnit::DecompressSectors", size = 0x9E },
    { at = 0x0045D900, name = "IOMpqReadUnit::Read", size = 0x34B },
  },
}
