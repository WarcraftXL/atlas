-- SPDX-License-Identifier: MIT
-- Copyright (c) 2026 WarcraftXL
--
-- A JSON writer for the atlas's export: objects with sorted keys, arrays for sequences.

local M = {}

local escapes = { ['"'] = '\\"', ["\\"] = "\\\\", ["\b"] = "\\b", ["\f"] = "\\f", ["\n"] = "\\n", ["\r"] = "\\r", ["\t"] = "\\t" }

local function encode_string(s)
  return '"' .. s:gsub('[%c"\\]', function(c) return escapes[c] or string.format("\\u%04x", c:byte()) end) .. '"'
end

local function is_array(t)
  local n = 0
  for k in pairs(t) do
    if type(k) ~= "number" then return false end
    n = n + 1
  end
  return n == #t
end

local function encode(v, out, indent)
  local t = type(v)
  if t == "nil" then out[#out + 1] = "null"
  elseif t == "boolean" then out[#out + 1] = tostring(v)
  elseif t == "number" then
    out[#out + 1] = (v == math.floor(v)) and string.format("%d", v) or string.format("%.17g", v)
  elseif t == "string" then out[#out + 1] = encode_string(v)
  elseif t == "table" then
    local pad = indent and ("\n" .. string.rep(" ", indent + 1)) or ""
    local close = indent and ("\n" .. string.rep(" ", indent)) or ""
    local deeper = indent and indent + 1
    if is_array(v) then
      if #v == 0 then out[#out + 1] = "[]"; return end
      out[#out + 1] = "["
      for i, item in ipairs(v) do
        if i > 1 then out[#out + 1] = "," end
        out[#out + 1] = pad
        encode(item, out, deeper)
      end
      out[#out + 1] = close .. "]"
    else
      local keys = {}
      for k in pairs(v) do keys[#keys + 1] = tostring(k) end
      table.sort(keys)
      if #keys == 0 then out[#out + 1] = "{}"; return end
      out[#out + 1] = "{"
      for i, k in ipairs(keys) do
        if i > 1 then out[#out + 1] = "," end
        out[#out + 1] = pad .. encode_string(k) .. ":"
        local item = v[k]
        if item == nil then item = v[tonumber(k)] end
        encode(item, out, deeper)
      end
      out[#out + 1] = close .. "}"
    end
  else
    error("cannot encode a " .. t)
  end
end

function M.encode(v, indent)
  local out = {}
  encode(v, out, indent and 0 or nil)
  return table.concat(out)
end

return M
