# atlas

Atlas is a LuaJIT description of the World of Warcraft 3.3.5a client binary (`Wow.exe` build 12340, x86), from
which the WarcraftXL SDK offsets are generated.

```sh
luajit tests/run.lua                       # the verifier's own tests
luajit atlas.lua verify --binary Wow.exe   # hold every entry against the executable
luajit atlas.lua fmt                       # rewrite the data files in their canonical shape
```

Documentation: wxl_docs/atlas
