-- CSortTable in Wow.exe 3.3.5a (build 12340, x86).
return {
  functions = {
    { at = 0x007906C0, name = "CSortTable::BuildPlanes", size = 0x236 },
    { at = 0x00794250, name = "CSortTable::Clear", size = 0x266 },
    { at = 0x0079A320, name = "CSortTable::CSortTable", size = 0x1A2 },
  },
  structs = {
    { name = "CSortTable", size = 0x208C,
      fields = {
        { off = 0x2080, name = "visLowDetailMapObjDefList", type = "tmpl:TSExplicitList<CMapObjDef,268>", size = 0xC, witness = 0x0079A320 },
      },
    },
  },
}
