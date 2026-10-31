-- CM2SequenceLoad in Wow.exe 3.3.5a (build 12340, x86).
return {
  functions = {
    { at = 0x0083D370, name = "CM2SequenceLoad::~CM2SequenceLoad", size = 0x94, conv = "thiscall", ret = "void", params = { "void* self" } },
  },
  structs = {
    { name = "CM2SequenceLoad", size = 0x20,
      fields = {
        { off = 0x8, name = "m_asyncObject", type = "ptr", size = 0x4 },
        { off = 0xC, name = "m_shared", type = "ptr", size = 0x4 },
        { off = 0x10, name = "m_sequenceIndex", type = "u16", size = 0x2 },
        { off = 0x12, name = "m_sequenceBufferIndex", type = "u16", size = 0x2 },
        { off = 0x14, name = "m_playbacks", type = "tmpl:TSList<void>", size = 0xC },
      },
    },
  },
}
