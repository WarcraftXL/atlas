-- D3DCAPS9 in Wow.exe 3.3.5a (build 12340, x86).
return {
  structs = {
    { name = "D3DCAPS9", size = 0x130,
      fields = {
        { off = 0xC4, name = "VertexShaderVersion" },
        { off = 0xC8, name = "MaxVertexShaderConst" },
        { off = 0xCC, name = "PixelShaderVersion" },
      },
    },
  },
}
