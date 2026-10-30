-- XMLNode in Wow.exe 3.3.5a (build 12340, x86).
return {
  functions = {
    { at = 0x00814650, name = "XMLNode::Detach", size = 0x45 },
    { at = 0x008146A0, name = "XMLNode::Init", size = 0x4F },
    { at = 0x008146F0, name = "XMLNode::GetChildByName", size = 0x3A, conv = "thiscall", ret = "void*", params = { "void* node", "const char* name" } },
    { at = 0x00814730, name = "XMLNode::GetAttributeByName", size = 0x63, conv = "thiscall", ret = "const char*", params = { "void* node", "const char* name" } },
    { at = 0x00814960, name = "XMLNode::~XMLNode", size = 0x77 },
    { at = 0x00814AD0, name = "XMLNode::XMLNode", size = 0x75 },
    { at = 0x00814C40, name = "XMLNode::SetAttribute", size = 0x95 },
    { at = 0x00814CE0, name = "XMLNode::Recycle", size = 0x73 },
  },
  globals = {
    { at = 0x00D3F718, name = "XMLNode::s_allocator" },
  },
}
