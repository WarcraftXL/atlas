-- ubyte4 in Wow.exe 3.3.5a (build 12340, x86).
return {
  functions = {
    { at = 0x0081CE60, name = "ubyte4::operator uint32_t", size = 0x3 },
    { at = 0x008248B0, name = "ubyte4::operator[]", size = 0xD },
  },
  structs = {
    { name = "ubyte4", size = 0x4,
      fields = {
        { off = 0x0, name = "b", type = "u8[4]", size = 0x4 },
      },
    },
  },
}
