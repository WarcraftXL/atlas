-- System_Time in Wow.exe 3.3.5a (build 12340, x86).
return {
  functions = {
    { at = 0x00428F60, name = "System_Time::MeasureDrift", size = 0x82 },
    { at = 0x00428FF0, name = "System_Time::GetTickCount64", size = 0x73 },
    { at = 0x0042E870, name = "System_Time::CalibrateFrequency", size = 0x9D },
    { at = 0x004337C0, name = "System_Time::InitFrequency", size = 0x63 },
    { at = 0x00435C80, name = "System_Time::TimeInit", size = 0xF4 },
  },
  globals = {
    { at = 0x009E56C0, name = "System_Time::s_daysBeforeMonth" },
    { at = 0x00AB9350, name = "System_Time::timeScaleCycles" },
    { at = 0x00B325B9, name = "System_Time::s_usePerformanceCounter" },
    { at = 0x00B33264, name = "System_Time::s_tickLock" },
    { at = 0x00B33270, name = "System_Time::s_absBegin" },
    { at = 0x00B33278, name = "System_Time::s_lastTickCount" },
    { at = 0x00B33280, name = "System_Time::timeScaleMilliseconds" },
    { at = 0x00B33288, name = "System_Time::s_gmBegin" },
    { at = 0x00B33290, name = "System_Time::s_tickCountHigh" },
    { at = 0x00B33298, name = "System_Time::timeScaleNanoseconds" },
    { at = 0x00B332A0, name = "System_Time::timeScaleSeconds" },
    { at = 0x00B332A8, name = "System_Time::timeScaleMicroseconds" },
  },
}
