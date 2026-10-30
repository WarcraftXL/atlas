-- BATCHEDRENDERFONTDESC in Wow.exe 3.3.5a (build 12340, x86).
return {
  functions = {
    { at = 0x006C47B0, name = "BATCHEDRENDERFONTDESC::Initialize", size = 0x3B },
    { at = 0x006C47F0, name = "BATCHEDRENDERFONTDESC::InitializeIndexBuff", size = 0x70 },
    { at = 0x006C4860, name = "BATCHEDRENDERFONTDESC::Shutdown", size = 0x6C },
    { at = 0x006C48D0, name = "BATCHEDRENDERFONTDESC::UnlockVertexPtrAndRender", size = 0xD2 },
    { at = 0x006C4AD0, name = "BATCHEDRENDERFONTDESC::RenderBatch", size = 0x1FA },
    { at = 0x006C5890, name = "BATCHEDRENDERFONTDESC::~BATCHEDRENDERFONTDESC", size = 0x56 },
  },
  globals = {
    { at = 0x00C7D2DC, name = "BATCHEDRENDERFONTDESC::s_indexPool" },
    { at = 0x00C7D2E0, name = "BATCHEDRENDERFONTDESC::s_indexBuf" },
    { at = 0x00C7D2E4, name = "BATCHEDRENDERFONTDESC::s_billboarded" },
  },
}
