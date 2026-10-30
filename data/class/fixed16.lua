-- fixed16 in Wow.exe 3.3.5a (build 12340, x86).
return {
  functions = {
    { at = 0x00978AD0, name = "fixed16::fixed16", size = 0x5C },
  },
  structs = {
    { name = "fixed16", size = 0x2,
      fields = {
        { off = 0x0, name = "m_value", type = "i16", size = 0x2 },
      },
    },
  },
}
