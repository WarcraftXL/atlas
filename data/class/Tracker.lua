-- Tracker in Wow.exe 3.3.5a (build 12340, x86).
return {
  functions = {
    { at = 0x004621F0, name = "Tracker::TrackerHttpDataDownloadCallBack::Completed", size = 0xD },
    { at = 0x00462200, name = "Tracker::GetPeerID", size = 0x3C },
    { at = 0x00462240, name = "Tracker::GetKey", size = 0x3C },
    { at = 0x00462280, name = "Tracker::GetTrackerAddress", size = 0x88 },
    { at = 0x00462310, name = "Tracker::SetLocale", size = 0x25 },
    { at = 0x00462340, name = "Tracker::SetBuildnum", size = 0xD },
    { at = 0x00462500, name = "Tracker::TrackerHttpDataDownloadCallBack::TrackerHttpDataDownloadCallBack", size = 0x63 },
    { at = 0x00462570, name = "Tracker::TrackerHttpDataDownloadCallBack::GetTimeout", size = 0x4 },
    { at = 0x00462580, name = "Tracker::TrackerHttpDataDownloadCallBack::ShouldBlock", size = 0x4 },
    { at = 0x00462590, name = "Tracker::TrackerHttpDataDownloadCallBack::SetTimeOutValue", size = 0xD },
    { at = 0x004625A0, name = "Tracker::TrackerHttpDataDownloadCallBack::~TrackerHttpDataDownloadCallBack", size = 0x6E },
    { at = 0x00462610, name = "Tracker::TrackerHttpDataDownloadCallBack::~TrackerHttpDataDownloadCallBack", size = 0x21 },
    { at = 0x00462640, name = "Tracker::TrackerHttpDataDownloadCallBack::ReceivedData", size = 0x19 },
    { at = 0x00462660, name = "Tracker::ByteToHex", size = 0xC2 },
    { at = 0x004627D0, name = "Tracker::BytesToHex", size = 0x9A },
    { at = 0x00462870, name = "Tracker::Quote", size = 0xF2 },
    { at = 0x00462970, name = "Tracker::MakeTrackerURL", size = 0x4A8 },
    { at = 0x00462E20, name = "Tracker::SendToTracker", size = 0xC5 },
  },
  globals = {
    { at = 0x00B38C58, name = "Tracker::trackerAddress" },
  },
}
