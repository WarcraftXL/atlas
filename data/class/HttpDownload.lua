-- HttpDownload in Wow.exe 3.3.5a (build 12340, x86).
return {
  functions = {
    { at = 0x008A1370, name = "HttpDownload::Done", size = 0x18 },
    { at = 0x008A1390, name = "HttpDownload::Cancel", size = 0x1B },
    { at = 0x008A13B0, name = "HttpDownload::GetBytes", size = 0x7 },
    { at = 0x008A13C0, name = "HttpDownload::Size", size = 0x46 },
    { at = 0x008A1410, name = "HttpDownload::Progress", size = 0x8 },
    { at = 0x008A1530, name = "HttpDownload::TargetName", size = 0x14 },
    { at = 0x008A1550, name = "HttpDownload::~HttpDownload", size = 0x87 },
    { at = 0x008A15E0, name = "HttpDownload::HttpDownload", size = 0xD8 },
  },
}
