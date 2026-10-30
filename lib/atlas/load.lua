-- SPDX-License-Identifier: MIT
-- Copyright (c) 2026 WarcraftXL
--
-- Reads the atlas: every data file under data/, each a Lua table constructor run with no
-- globals at all, merged into one model. The shape of every entry is checked here; what Wow.exe
-- says about it is verify.lua's.

local M = {}

M.CONVENTIONS = { cdecl = true, stdcall = true, thiscall = true, fastcall = true, regparm = true }
M.REGISTERS = { eax = true, ebx = true, ecx = true, edx = true, esi = true, edi = true }
M.SECTIONS = { "functions", "globals", "vtables", "structs", "inlined", "call_sites", "sites", "client_dbs", "update_fields" }

-- The keys each kind of entry may carry, and which are required.
local SHAPES = {
  functions = { required = { "at", "name" },
    optional = { "size", "aka", "conv", "ret", "params", "regs", "witness" } },
  globals = { required = { "at", "name" }, optional = { "aka", "size" } },
  vtables = { required = { "at", "name", "slots" }, optional = { "aka", "factory" } },
  structs = { required = { "name", "size" }, optional = { "fields", "aka" } },
  inlined = { required = { "name", "into" }, optional = { "ret", "params" } },
  call_sites = { required = { "at", "caller", "callee" }, optional = {} },
  sites = { required = { "at", "name", "fn", "bytes" }, optional = {} },
  client_dbs = { required = { "global", "rec", "store", "file", "row_size" }, optional = {} },
}

local function list_files(root)
  local p = io.popen("find '" .. root:gsub("'", "'\\''") .. "' -type f -name '*.lua' | LC_ALL=C sort")
  local out = {}
  for line in p:lines() do out[#out + 1] = line end
  p:close()
  return out
end
M.list_files = list_files

-- Runs one data file in an empty environment. Answers its table, or nil and why.
function M.read_file(path)
  local f, err = io.open(path, "rb")
  if not f then return nil, err end
  local text = f:read("*a")
  f:close()
  local chunk, why = loadstring(text, "@" .. path)
  if not chunk then return nil, why end
  setfenv(chunk, {})
  local ok, value = pcall(chunk)
  if not ok then return nil, path .. ": " .. tostring(value) end
  if type(value) ~= "table" then return nil, path .. ": does not return a table" end
  return value
end

local function is_int(v) return type(v) == "number" and v == math.floor(v) end

local function check_shape(kind, entry, where, problems)
  local shape = SHAPES[kind]
  local known = {}
  for _, k in ipairs(shape.required) do
    known[k] = true
    if entry[k] == nil then problems[#problems + 1] = string.format("%s: a %s entry without `%s`", where, kind, k) end
  end
  for _, k in ipairs(shape.optional) do known[k] = true end
  for k in pairs(entry) do
    if not known[k] then problems[#problems + 1] = string.format("%s: a %s entry with an unknown key `%s`", where, kind, tostring(k)) end
  end
  if entry.at ~= nil and not is_int(entry.at) then
    problems[#problems + 1] = string.format("%s: `at` is not an address", where)
  end
end

-- The parameter dwords a declaration takes: `this` included, a 64-bit or double value two.
function M.dwords(params)
  local total = 0
  for _, decl in ipairs(params or {}) do
    local wide = not decl:find("[%*&]") and (decl:find("int64") or decl:find("double") or decl:find("long long"))
    total = total + (wide and 2 or 1)
  end
  return total
end

local function check_function(e, where, problems)
  if e.size ~= nil and (not is_int(e.size) or e.size <= 0) then
    problems[#problems + 1] = where .. ": `size` is not a positive number of bytes"
  end
  if e.conv ~= nil then
    if not M.CONVENTIONS[e.conv] then
      problems[#problems + 1] = string.format("%s: `conv` is %s, not cdecl, stdcall, thiscall, fastcall or regparm", where, tostring(e.conv))
    end
    if type(e.ret) ~= "string" or type(e.params) ~= "table" then
      problems[#problems + 1] = where .. ": a convention without its signature (`ret` and `params`)"
    end
    if e.conv == "thiscall" and #(e.params or {}) == 0 then
      problems[#problems + 1] = where .. ": thiscall without `this` as its first parameter"
    end
    if e.regs ~= nil then
      if e.conv ~= "regparm" then problems[#problems + 1] = where .. ": `regs` on a convention other than regparm" end
      for _, r in ipairs(e.regs) do
        if not M.REGISTERS[r] then problems[#problems + 1] = string.format("%s: `%s` is not a register", where, tostring(r)) end
      end
      if #e.regs > #(e.params or {}) then problems[#problems + 1] = where .. ": more registers than parameters" end
    end
  elseif e.ret ~= nil or e.params ~= nil or e.regs ~= nil or e.witness ~= nil then
    problems[#problems + 1] = where .. ": a signature without `conv`"
  end
  if e.witness ~= nil and e.conv ~= "cdecl" then
    problems[#problems + 1] = where .. ": a witness proves a caller-cleaned call; only a cdecl entry has one"
  end
end

-- Loads every file under `root`. Answers the model and the list of shape problems.
function M.load(root)
  local model = { files = {}, problems = {} }
  for _, kind in ipairs(M.SECTIONS) do model[kind] = {} end
  local problems = model.problems
  for _, path in ipairs(list_files(root)) do
    local rel = path:sub(#root + 2)
    local value, why = M.read_file(path)
    if not value then
      problems[#problems + 1] = why
    else
      model.files[#model.files + 1] = { path = rel, value = value }
      for key, list in pairs(value) do
        if key == "update_fields" then
          model.update_fields[#model.update_fields + 1] = { value = list, file = rel }
        elseif not SHAPES[key] then
          problems[#problems + 1] = string.format("%s: an unknown section `%s`", rel, tostring(key))
        else
          for i, entry in ipairs(list) do
            local where = string.format("%s: %s[%d]", rel, key, i)
            if type(entry) ~= "table" then
              problems[#problems + 1] = where .. ": not a table"
            else
              local label = (type(entry.name) == "string" and (rel .. ": " .. entry.name))
                or (type(entry.global) == "string" and (rel .. ": " .. entry.global))
                or (type(entry.at) == "number" and string.format("%s: 0x%08X", rel, entry.at)) or where
              check_shape(key, entry, label, problems)
              entry._file, entry._where = rel, label
              if key == "functions" then check_function(entry, label, problems) end
              table.insert(model[key], entry)
            end
          end
        end
      end
    end
  end
  return model
end

return M
