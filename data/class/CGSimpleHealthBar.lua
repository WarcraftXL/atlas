-- CGSimpleHealthBar in Wow.exe 3.3.5a (build 12340, x86).
return {
  functions = {
    { at = 0x00990060, name = "CGSimpleHealthBar::CGSimpleHealthBar", size = 0x3B },
    { at = 0x009900A0, name = "CGSimpleHealthBar::SetStatusBarColor", size = 0x28 },
    { at = 0x00990150, name = "CGSimpleHealthBar::SetValue", size = 0x7E },
    { at = 0x009901D0, name = "CGSimpleHealthBar::InstallMirrorHandlers", size = 0x54 },
    { at = 0x00990230, name = "CGSimpleHealthBar::RemoveMirrorHandlers", size = 0x48 },
    { at = 0x00990280, name = "CGSimpleHealthBar::SetUnit", size = 0x88 },
    { at = 0x00990310, name = "CGSimpleHealthBar::~CGSimpleHealthBar", size = 0x5A },
  },
  globals = {
    { at = 0x00DCEC58, name = "CGSimpleHealthBar::s_simpleHealthBarHeap" },
  },
}
