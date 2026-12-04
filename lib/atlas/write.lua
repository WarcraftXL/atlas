-- SPDX-License-Identifier: MIT
-- Copyright (c) 2026 WarcraftXL
--
-- Writes a data file in the atlas's one canonical shape: sections in a fixed order, entries
-- sorted, one entry per line (a vtable's slots and a struct's fields one per line under it),
-- keys in a fixed order, addresses as 0x%08X. `atlas fmt` rewrites every file this way, so a
-- change to the atlas is a diff of whole lines.

local M = {}

local ORDER = {
  functions = { "at", "name", "size", "aka", "conv", "regs", "ret", "params", "witness" },
  globals = { "at", "name", "size", "aka" },
  inlined = { "name", "ret", "params", "into" },
  call_sites = { "at", "caller", "callee" },
  sites = { "at", "name", "fn", "bytes" },
  client_dbs = { "global", "rec", "store", "file", "row_size" },
}
local ADDRESS_KEYS = { at = true, fn = true, caller = true, callee = true, factory = true, witness = true, into = true }

local function quote(s)
  return '"' .. s:gsub('[\\"]', "\\%0"):gsub("\n", "\\n") .. '"'
end
M.quote = quote

local function value(key, v)
  if type(v) == "string" then return quote(v) end
  if type(v) == "number" then
    if ADDRESS_KEYS[key] then return string.format("0x%08X", v) end
    if key == "size" or key == "off" then return string.format("0x%X", v) end
    if v == math.floor(v) and v >= 0x10000 then return string.format("0x%X", v) end
    return tostring(v)
  end
  if type(v) == "boolean" then return tostring(v) end
  if type(v) == "table" then
    local parts = {}
    for _, item in ipairs(v) do parts[#parts + 1] = value(key, item) end
    if #parts == 0 then return "{}" end
    return "{ " .. table.concat(parts, ", ") .. " }"
  end
  error("cannot write a " .. type(v))
end
M.value = value

local function entry_line(order, e)
  local parts = {}
  for _, k in ipairs(order) do
    if e[k] ~= nil then parts[#parts + 1] = k .. " = " .. value(k, e[k]) end
  end
  return "{ " .. table.concat(parts, ", ") .. " },"
end
M.entry_line = entry_line

local function by_at(a, b)
  if a.at ~= b.at then return a.at < b.at end
  return (a.name or "") < (b.name or "")
end

local function field_line(f)
  local parts = { string.format("off = 0x%X", f.off), "name = " .. quote(f.name) }
  if f.type then parts[#parts + 1] = "type = " .. quote(f.type) end
  if f.size then parts[#parts + 1] = string.format("size = 0x%X", f.size) end
  if f.bits then parts[#parts + 1] = string.format("bits = { %d, %d }", f.bits[1], f.bits[2]) end
  if f.witness then parts[#parts + 1] = string.format("witness = 0x%08X", f.witness) end
  return "{ " .. table.concat(parts, ", ") .. " },"
end

local function slot_line(s)
  local parts = { string.format("%d, %s, 0x%08X", s[1], quote(s[2]), s[3]) }
  for _, k in ipairs { "ret", "params" } do
    if s[k] ~= nil then parts[#parts + 1] = k .. " = " .. value(k, s[k]) end
  end
  return "{ " .. table.concat(parts, ", ") .. " },"
end

-- The text of one data file: `head` is its comment line(s), `t` its sections.
function M.file(head, t)
  local out = {}
  for line in (head .. "\n"):gmatch("([^\n]*)\n") do out[#out + 1] = (line == "" and "--" or ("-- " .. line)) end
  out[#out + 1] = "return {"
  local function list(key, entries, sorter, line_of)
    if not entries or #entries == 0 then return end
    local copy = {}
    for i, e in ipairs(entries) do copy[i] = e end
    if sorter then table.sort(copy, sorter) end
    out[#out + 1] = "  " .. key .. " = {"
    for _, e in ipairs(copy) do out[#out + 1] = "    " .. line_of(e) end
    out[#out + 1] = "  },"
  end
  list("functions", t.functions, by_at, function(e) return entry_line(ORDER.functions, e) end)
  list("globals", t.globals, by_at, function(e) return entry_line(ORDER.globals, e) end)
  if t.vtables and #t.vtables > 0 then
    local copy = {}
    for i, e in ipairs(t.vtables) do copy[i] = e end
    table.sort(copy, by_at)
    out[#out + 1] = "  vtables = {"
    for _, v in ipairs(copy) do
      local head_parts = { string.format("at = 0x%08X", v.at), "name = " .. quote(v.name) }
      if v.aka then head_parts[#head_parts + 1] = "aka = " .. value("aka", v.aka) end
      if v.factory then head_parts[#head_parts + 1] = string.format("factory = 0x%08X", v.factory) end
      out[#out + 1] = "    { " .. table.concat(head_parts, ", ") .. ","
      out[#out + 1] = "      slots = {"
      local slots = {}
      for i, s in ipairs(v.slots) do slots[i] = s end
      table.sort(slots, function(a, b) return a[1] < b[1] end)
      for _, s in ipairs(slots) do out[#out + 1] = "        " .. slot_line(s) end
      out[#out + 1] = "      },"
      out[#out + 1] = "    },"
    end
    out[#out + 1] = "  },"
  end
  if t.structs and #t.structs > 0 then
    local copy = {}
    for i, e in ipairs(t.structs) do copy[i] = e end
    table.sort(copy, function(a, b) return a.name < b.name end)
    out[#out + 1] = "  structs = {"
    for _, s in ipairs(copy) do
      local head_parts = { "name = " .. quote(s.name), string.format("size = 0x%X", s.size) }
      if s.aka then head_parts[#head_parts + 1] = "aka = " .. value("aka", s.aka) end
      if s.fields and #s.fields > 0 then
        out[#out + 1] = "    { " .. table.concat(head_parts, ", ") .. ","
        out[#out + 1] = "      fields = {"
        local fields = {}
        for i, f in ipairs(s.fields) do fields[i] = f end
        table.sort(fields, function(a, b)
          if a.off ~= b.off then return a.off < b.off end
          if a.bits and b.bits and a.bits[1] ~= b.bits[1] then return a.bits[1] < b.bits[1] end
          return a.name < b.name
        end)
        for _, f in ipairs(fields) do out[#out + 1] = "        " .. field_line(f) end
        out[#out + 1] = "      },"
        out[#out + 1] = "    },"
      else
        out[#out + 1] = "    { " .. table.concat(head_parts, ", ") .. " },"
      end
    end
    out[#out + 1] = "  },"
  end
  list("inlined", t.inlined, function(a, b) return a.name < b.name end, function(e) return entry_line(ORDER.inlined, e) end)
  list("call_sites", t.call_sites, by_at, function(e) return entry_line(ORDER.call_sites, e) end)
  list("sites", t.sites, by_at, function(e) return entry_line(ORDER.sites, e) end)
  list("client_dbs", t.client_dbs, function(a, b) return a.global < b.global end,
    function(e) return entry_line(ORDER.client_dbs, e) end)
  if t.update_fields then M.update_fields(out, t.update_fields) end
  out[#out + 1] = "}"
  return table.concat(out, "\n") .. "\n"
end

-- The update fields: the descriptor arrays and dword counts of Wow.exe, then every field.
function M.update_fields(out, u)
  out[#out + 1] = "  update_fields = {"
  out[#out + 1] = string.format("    counts = { at = 0x%08X, name = %s },", u.counts.at, quote(u.counts.name))
  out[#out + 1] = "    kinds = {"
  for _, k in ipairs(u.kinds) do
    local parts = { "kind = " .. quote(k.kind), "parent = " .. (k.parent and quote(k.parent) or "false"),
      string.format("descriptors = 0x%08X", k.descriptors), "name = " .. quote(k.name),
      string.format("first = 0x%X", k.first), string.format("finish = 0x%X", k.finish),
      string.format("others_finish = 0x%X", k.others_finish) }
    if k.mirrors and #k.mirrors > 0 then
      local m = {}
      for _, mirror in ipairs(k.mirrors) do
        m[#m + 1] = string.format("{ at = 0x%08X, name = %s, count = %d, scope = %s }", mirror.at, quote(mirror.name),
          mirror.count, quote(mirror.scope))
      end
      parts[#parts + 1] = "mirrors = { " .. table.concat(m, ", ") .. " }"
    end
    out[#out + 1] = "      { " .. table.concat(parts, ", ") .. " },"
  end
  out[#out + 1] = "    },"
  out[#out + 1] = "    fields = {"
  for _, f in ipairs(u.fields) do
    out[#out + 1] = string.format("      { kind = %s, name = %s, index = 0x%X, size = %d, type = %d, value = %s, flags = 0x%X },",
      quote(f.kind), quote(f.name), f.index, f.size, f.type, quote(f.value), f.flags)
  end
  out[#out + 1] = "    },"
  out[#out + 1] = "    watch = {"
  for _, w in ipairs(u.watch) do
    out[#out + 1] = string.format("      { kind = %s, first = 0x%X, finish = 0x%X, scope = %s },", quote(w.kind),
      w.first, w.finish, quote(w.scope))
  end
  out[#out + 1] = "    },"
  out[#out + 1] = "  },"
end

return M
