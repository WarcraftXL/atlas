-- CM2Cache in Wow.exe 3.3.5a (build 12340, x86).
return {
  functions = {
    { at = 0x0081BF50, name = "CM2Cache::ClearSharedHash", size = 0x45 },
    { at = 0x0081BFA0, name = "CM2Cache::BeginThread", size = 0x24, conv = "thiscall", ret = "void", params = { "void* self", "void* func", "void* param" } },
    { at = 0x0081BFD0, name = "CM2Cache::WaitThread", size = 0xE, conv = "thiscall", ret = "void", params = { "void* self" } },
    { at = 0x0081BFE0, name = "CM2Cache::ThreadProc", size = 0x7B },
    { at = 0x0081C0D0, name = "CM2Cache::Initialize", size = 0x1BC, conv = "thiscall", ret = "void", params = { "void* self", "uint32_t arg1" } },
    { at = 0x0081C290, name = "CM2Cache::GarbageCollect", size = 0x70, conv = "thiscall", ret = "void", params = { "void* cache", "uint32_t force_all" } },
    { at = 0x0081C300, name = "CM2Cache::Destroy", size = 0x89 },
    { at = 0x0081C390, name = "CM2Cache::CreateShared", size = 0x345, conv = "thiscall", ret = "void*", params = { "void* self", "void* name", "uint32_t flags" } },
    { at = 0x0081C790, name = "CM2Cache::UpdateShared", size = 0xA2, conv = "thiscall", ret = "void", params = { "void* self" } },
    { at = 0x0081C840, name = "CM2Cache::LinkToSharedUpdateList", size = 0x22 },
    { at = 0x0081C870, name = "CM2Cache::~CM2Cache", size = 0x85 },
    { at = 0x0081C900, name = "CM2Cache::CM2Cache", size = 0x88 },
  },
  globals = {
    { at = 0x00D3FCEC, name = "CM2Cache::s_processorFeatures" },
  },
  structs = {
    { name = "CM2Cache", size = 0x10AC,
      fields = {
        { off = 0x4, name = "m_flags" },
      },
    },
  },
}
