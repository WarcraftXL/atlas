-- CGChatBubbleFrame in Wow.exe 3.3.5a (build 12340, x86).
return {
  functions = {
    { at = 0x0056C240, name = "CGChatBubbleFrame::FadeIn", size = 0x6B },
    { at = 0x0056C2B0, name = "CGChatBubbleFrame::FadeOut", size = 0x8C },
    { at = 0x0056C340, name = "CGChatBubbleFrame::Render", size = 0x1B5 },
    { at = 0x0056C500, name = "CGChatBubbleFrame::Update", size = 0x291 },
    { at = 0x0056C7A0, name = "CGChatBubbleFrame::OnWorldRender", size = 0x48 },
    { at = 0x0056C7F0, name = "CGChatBubbleFrame::Initialize", size = 0x1C4 },
    { at = 0x0056CAD0, name = "CGChatBubbleFrame::CGChatBubbleFrame", size = 0x2DA },
    { at = 0x0056CDC0, name = "CGChatBubbleFrame::ShutdownGame", size = 0x12 },
    { at = 0x0056CE80, name = "CGChatBubbleFrame::Remove", size = 0x1C },
    { at = 0x0056CEA0, name = "CGChatBubbleFrame::GetNewChatBubble", size = 0x57 },
    { at = 0x0056CF50, name = "CGChatBubbleFrame::~CGChatBubbleFrame", size = 0x2B },
    { at = 0x0056CF80, name = "CGChatBubbleFrame::ClearAll", size = 0xC8 },
    { at = 0x0056D050, name = "CGChatBubbleFrame::OnWorldLayerUpdate", size = 0x1E5 },
    { at = 0x0098FFE0, name = "CGChatBubbleFrame::~CGChatBubbleFrame", size = 0x4D, aka = { "CGNamePlateFrame::~CGNamePlateFrame" } },
  },
  globals = {
    { at = 0x00BEAFD4, name = "CGChatBubbleFrame::s_chatBubbleHeap" },
  },
}
