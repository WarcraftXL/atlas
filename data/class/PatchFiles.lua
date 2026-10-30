-- PatchFiles in Wow.exe 3.3.5a (build 12340, x86).
return {
  functions = {
    { at = 0x00405A10, name = "PatchFiles::EnumPatchArchives", size = 0x93 },
    { at = 0x00405AB0, name = "PatchFiles::PatchFiles", size = 0x2B4 },
    { at = 0x00405D70, name = "PatchFiles::~PatchFiles", size = 0x51 },
  },
}
