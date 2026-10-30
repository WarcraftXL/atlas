-- lua_State in Wow.exe 3.3.5a (build 12340, x86).
return {
  structs = {
    { name = "lua_State", size = 0x80,
      fields = {
        { off = 0xC, name = "top" },
        { off = 0x10, name = "base" },
        { off = 0x14, name = "l_G" },
        { off = 0x18, name = "ci" },
        { off = 0x1C, name = "savedpc" },
        { off = 0x24, name = "stack" },
        { off = 0x2C, name = "base_ci" },
        { off = 0x34, name = "size_ci" },
        { off = 0x38, name = "nCcalls" },
        { off = 0x3B, name = "allowhook" },
        { off = 0x70, name = "errorJmp" },
        { off = 0x74, name = "errfunc" },
      },
    },
  },
}
