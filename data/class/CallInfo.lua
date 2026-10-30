-- CallInfo in Wow.exe 3.3.5a (build 12340, x86).
return {
  structs = {
    { name = "CallInfo", size = 0x18,
      fields = {
        { off = 0x0, name = "base" },
        { off = 0x4, name = "func" },
        { off = 0xC, name = "savedpc" },
      },
    },
  },
}
