-- System_Hardware in Wow.exe 3.3.5a (build 12340, x86).
return {
  functions = {
    { at = 0x0042E120, name = "System_Hardware::ReadCPUID", size = 0xE0 },
    { at = 0x00432D90, name = "System_Hardware::InitProcessorFeatures", size = 0x170 },
  },
  globals = {
    { at = 0x00B33FDC, name = "System_Hardware::s_processorFeatures" },
    { at = 0x00B33FEC, name = "System_Hardware::s_initialized" },
    { at = 0x00B33FF0, name = "System_Hardware::s_initCount" },
  },
}
