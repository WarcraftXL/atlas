#!/usr/bin/env luajit
-- SPDX-License-Identifier: MIT
-- Copyright (c) 2026 WarcraftXL
--
-- The atlas's tool: verify the data against Wow.exe, rewrite it in its canonical shape, count it,
-- or export it as JSON. `luajit atlas.lua help` says how.

local here = (arg and arg[0] or ""):match("^(.*)/[^/]*$") or "."
package.path = here .. "/lib/?.lua;" .. package.path

local load = require("atlas.load")

local USAGE = [[
usage: luajit atlas.lua <command> [options]

  verify [--binary Wow.exe] [--objdump path] [--only kind,...] [--max-callers N] [-v] [--json]
      Hold every entry against Wow.exe 3.3.5a build 12340 (default $WXL_WOW_EXE). Exits 1 when
      an entry fails, 2 when the binary cannot be read.
  fmt [--check]
      Rewrite every data file in its canonical shape; --check only says which differ (exit 1).
  stats
      Count the entries by kind.
  export
      Print the whole atlas as one JSON document on stdout.

  --data <dir>   the data directory (default: data/ next to this script)
]]

local function parse(argv)
  local opts = { data = here .. "/data", positional = {} }
  local i = 1
  while i <= #argv do
    local a = argv[i]
    if a == "--binary" or a == "--objdump" or a == "--only" or a == "--max-callers" or a == "--data" then
      opts[a:sub(3):gsub("-", "_")] = argv[i + 1]
      i = i + 2
    elseif a == "-v" or a == "--verbose" then opts.verbose = true; i = i + 1
    elseif a == "--json" then opts.json = true; i = i + 1
    elseif a == "--check" then opts.check = true; i = i + 1
    else opts.positional[#opts.positional + 1] = a; i = i + 1 end
  end
  return opts
end

local function die(code, ...)
  io.stderr:write(string.format(...), "\n")
  os.exit(code)
end

local function load_model(opts)
  local model = load.load(opts.data)
  if #model.files == 0 then die(2, "atlas: no data file under %s", opts.data) end
  return model
end

local commands = {}

function commands.verify(opts)
  local pe = require("atlas.pe")
  local x86 = require("atlas.x86")
  local verify = require("atlas.verify")
  local model = load_model(opts)
  local path = opts.binary or os.getenv("WXL_WOW_EXE")
  if not path or path == "" then die(2, "atlas: no Wow.exe was named: pass --binary or set WXL_WOW_EXE") end
  local image, why = pe.open(path)
  if not image then die(2, "atlas: the binary is not usable: %s", why) end
  local ok, err = image:verify_stock()
  if not ok then die(2, "atlas: the binary is not usable: %s", err) end
  local objdump = x86.find_objdump(opts.objdump)
  if not objdump then die(2, "atlas: no llvm-objdump on PATH; pass --objdump") end
  local only
  if opts.only then
    only = {}
    for k in opts.only:gmatch("[^,]+") do only[k] = true end
  end
  local started = os.clock()
  local v = verify.new(model, image, x86.decoder(image, objdump),
    { only = only, verbose = opts.verbose, max_callers = tonumber(opts.max_callers) })
  local ran, failure = pcall(v.run, v)
  if not ran then
    die(2, "atlas: the binary is not usable: %s", type(failure) == "table" and failure.unusable or tostring(failure))
  end
  local elapsed = os.clock() - started
  local kinds = {}
  for k in pairs(v.results) do kinds[#kinds + 1] = k end
  table.sort(kinds)
  local failed = #model.problems + #v.failures
  if opts.json then
    local json = require("atlas.json")
    print(json.encode({ results = v.results, failures = v.failures, shape = model.problems, warnings = v.warnings }, true))
  else
    for _, p in ipairs(model.problems) do print("shape: " .. p) end
    for _, f in ipairs(v.failures) do
      print(string.format("FAIL %s %s", f.kind, f.where))
      for _, p in ipairs(f.problems) do print("    " .. p) end
    end
    if opts.verbose then
      for _, n in ipairs(v.notes or {}) do print("note: " .. n) end
      for _, w in ipairs(v.warnings) do print("warning: " .. w) end
    end
    local parts = {}
    for _, k in ipairs(kinds) do
      local r = v.results[k]
      parts[#parts + 1] = string.format("%s %d/%d", k, r.pass, r.pass + r.fail)
    end
    print(string.format("atlas: %s against Wow.exe 12340 (%d objdump run(s), %d warning(s), %.1fs)%s",
      table.concat(parts, ", "), v.decoder.runs, #v.warnings, elapsed,
      failed > 0 and string.format("; %d failure(s)", failed) or ""))
  end
  os.exit(failed > 0 and 1 or 0)
end

local function strip(value)
  -- The data as written: the loader's bookkeeping left out.
  local copy = {}
  for k, list in pairs(value) do
    if type(list) == "table" and k ~= "update_fields" then
      local out = {}
      for i, e in ipairs(list) do
        local c = {}
        for key, v in pairs(e) do if key ~= "_file" and key ~= "_where" then c[key] = v end end
        out[i] = c
      end
      copy[k] = out
    else
      copy[k] = list
    end
  end
  return copy
end

function commands.fmt(opts)
  local write = require("atlas.write")
  local differ = 0
  for _, path in ipairs(load.list_files(opts.data)) do
    local f = assert(io.open(path, "rb"))
    local text = f:read("*a")
    f:close()
    local head = {}
    for line in text:gmatch("([^\n]*)\n") do
      if line:sub(1, 2) ~= "--" then break end
      head[#head + 1] = line:gsub("^%-%- ?", "")
    end
    local value, why = load.read_file(path)
    if not value then die(1, "atlas: %s", why) end
    local canonical = write.file(table.concat(head, "\n"), strip(value))
    if canonical ~= text then
      differ = differ + 1
      if opts.check then
        print("not canonical: " .. path:sub(#opts.data + 2))
      else
        local out = assert(io.open(path, "wb"))
        out:write(canonical)
        out:close()
      end
    end
  end
  if opts.check and differ > 0 then os.exit(1) end
  if not opts.check then print(string.format("atlas: %d file(s) rewritten", differ)) end
end

function commands.stats(opts)
  local model = load_model(opts)
  local rows = {}
  for _, kind in ipairs(load.SECTIONS) do
    local list = model[kind]
    if kind == "update_fields" then
      local n = 0
      for _, u in ipairs(list) do n = n + #u.value.fields end
      rows[#rows + 1] = string.format("%-14s %6d", kind, n)
    elseif #list > 0 then
      local extra = ""
      if kind == "functions" then
        local sig = 0
        for _, e in ipairs(list) do if e.conv then sig = sig + 1 end end
        extra = string.format("; %d with a signature", sig)
      elseif kind == "structs" then
        local fields = 0
        for _, e in ipairs(list) do fields = fields + #(e.fields or {}) end
        extra = string.format("; %d fields", fields)
      elseif kind == "vtables" then
        local slots = 0
        for _, e in ipairs(list) do slots = slots + #e.slots end
        extra = string.format("; %d slots", slots)
      end
      rows[#rows + 1] = string.format("%-14s %6d%s", kind, #list, extra ~= "" and ("  (" .. extra:sub(3) .. ")") or "")
    end
  end
  print(table.concat(rows, "\n"))
  if #model.problems > 0 then
    for _, p in ipairs(model.problems) do print("shape: " .. p) end
    os.exit(1)
  end
end

function commands.export(opts)
  local json = require("atlas.json")
  local model = load_model(opts)
  local out = { image = { build = 12340, image_base = 0x00400000, timestamp = 0x4C2452FE } }
  for _, kind in ipairs(load.SECTIONS) do
    local list = {}
    for i, e in ipairs(model[kind]) do
      if kind == "update_fields" then list[i] = e.value
      else
        local c = {}
        for k, v in pairs(e) do if k ~= "_where" and k ~= "_file" then c[k] = v end end
        list[i] = c
      end
    end
    out[kind] = list
  end
  print(json.encode(out, true))
end

function commands.help() io.write(USAGE) end

local opts = parse(arg or {})
local command = opts.positional[1] or "help"
if not commands[command] then
  io.stderr:write(USAGE)
  os.exit(2)
end
commands[command](opts)
