-- CSimpleRender in Wow.exe 3.3.5a (build 12340, x86).
return {
  functions = {
    { at = 0x00482E90, name = "CSimpleRender::Init", size = 0x24 },
    { at = 0x00482EC0, name = "CSimpleRender::Destroy", size = 0x31 },
    { at = 0x00482F00, name = "CSimpleRender::CalcBatchCounts", size = 0x10A },
    { at = 0x00484B00, name = "CSimpleRender::DrawBatch", size = 0x63D },
  },
  globals = {
    { at = 0x00B47940, name = "CSimpleRender::s_vertexShader" },
    { at = 0x00B47948, name = "CSimpleRender::s_mergeEnable" },
  },
}
