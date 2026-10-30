-- SPDX-License-Identifier: MIT
-- Copyright (c) 2026 WarcraftXL
--
-- Wow.exe read from disk: its PE headers, its sections as mapped, and reads at virtual addresses.

local ffi = require("ffi")
local sha256 = require("atlas.sha256")

local M = {}

-- The stock client: Wow.exe 3.3.5a build 12340 as Blizzard shipped it. Only .text has to be the
-- stock one: an import patcher adds sections and edits headers, and an image it patched reads the
-- same here.
M.STOCK = {
  timestamp = 0x4C2452FE,
  image_base = 0x00400000,
  text_va = 0x00401000,
  text_size = 0x005DD3B3,
  text_sha256 = "0dce76d774b2595802e97d898fb026f1911da388cf5990cf144ec410137ee785",
}

local Image = {}
Image.__index = Image

local function u16(s, o) return s:byte(o + 1) + s:byte(o + 2) * 256 end
local function u32(s, o)
  local a, b, c, d = s:byte(o + 1, o + 4)
  return a + b * 256 + c * 65536 + d * 16777216
end

-- Opens a PE32 image. Answers the image, or nil and why it cannot be read.
function M.open(path)
  local f, err = io.open(path, "rb")
  if not f then return nil, "cannot read " .. tostring(path) .. " (" .. tostring(err) .. ")" end
  local data = f:read("*a")
  f:close()
  if #data < 0x40 or data:sub(1, 2) ~= "MZ" then return nil, path .. " is not a PE image (no MZ header)" end
  local pe = u32(data, 0x3C)
  if pe + 24 > #data or data:sub(pe + 1, pe + 4) ~= "PE\0\0" then
    return nil, path .. " is not a PE image (no PE signature)"
  end
  local self = setmetatable({ path = path, data = data }, Image)
  self.machine = u16(data, pe + 4)
  local count = u16(data, pe + 6)
  self.timestamp = u32(data, pe + 8)
  local optional_size = u16(data, pe + 20)
  local optional = pe + 24
  self.magic = u16(data, optional)
  if self.machine ~= 0x14C or self.magic ~= 0x10B then
    return nil, string.format("%s is not a 32-bit x86 PE image (machine 0x%X, magic 0x%X)", path, self.machine, self.magic)
  end
  self.image_base = u32(data, optional + 28)
  self.sections = {}
  local at = optional + optional_size
  for i = 0, count - 1 do
    local raw = at + 40 * i
    local name = data:sub(raw + 1, raw + 8):gsub("%z.*$", "")
    local s = {
      name = name,
      size = u32(data, raw + 8),
      va = self.image_base + u32(data, raw + 12),
      raw_size = u32(data, raw + 16),
      raw_offset = u32(data, raw + 20),
      flags = u32(data, raw + 36),
    }
    -- The section as mapped: VirtualSize bytes, zero past what the file holds.
    local held = math.min(s.size, s.raw_size)
    s.bytes = ffi.new("uint8_t[?]", s.size + 16)
    ffi.copy(s.bytes, data:sub(s.raw_offset + 1, s.raw_offset + held), held)
    self.sections[#self.sections + 1] = s
  end
  return self
end

function Image:section(name)
  for _, s in ipairs(self.sections) do
    if s.name == name then return s end
  end
end

-- The section holding a virtual address.
function Image:holding(va)
  for _, s in ipairs(self.sections) do
    if va >= s.va and va < s.va + s.size then return s end
  end
end

-- Whether the image is Wow.exe 12340 with its stock .text. Answers true, or nil and why not.
function Image:verify_stock(stock)
  stock = stock or M.STOCK
  if self.timestamp ~= stock.timestamp or self.image_base ~= stock.image_base then
    return nil, string.format("%s is not Wow.exe 3.3.5a build 12340: its PE timestamp is 0x%08X and its image base "
      .. "0x%08X, where 12340's are 0x%08X and 0x%08X", self.path, self.timestamp, self.image_base,
      stock.timestamp, stock.image_base)
  end
  local text = self:section(".text")
  if not text or text.va ~= stock.text_va or text.size ~= stock.text_size then
    return nil, string.format("%s carries the 12340 headers but not its .text section (0x%08X, 0x%X bytes)",
      self.path, stock.text_va, stock.text_size)
  end
  local digest = sha256(text.bytes, text.size)
  if digest ~= stock.text_sha256 then
    return nil, string.format("%s is build 12340, but its .text is not the stock one (sha256 %s, stock %s)",
      self.path, digest, stock.text_sha256)
  end
  self.text = text
  return true
end

-- One byte at a virtual address, or nil outside the sections.
function Image:u8(va)
  local s = self:holding(va)
  if not s then return nil end
  return s.bytes[va - s.va]
end

-- A little-endian dword at a virtual address, or nil when it is not all inside one section.
function Image:u32(va)
  local s = self:holding(va)
  if not s or va + 4 > s.va + s.size then return nil end
  local p, o = s.bytes, va - s.va
  return p[o] + p[o + 1] * 256 + p[o + 2] * 65536 + p[o + 3] * 16777216
end

-- The NUL-terminated string at a virtual address (at most `max` bytes), or nil.
function Image:cstring(va, max)
  local s = self:holding(va)
  if not s then return nil end
  local out, o = {}, va - s.va
  for i = 0, (max or 4096) - 1 do
    if o + i >= s.size then return nil end
    local c = s.bytes[o + i]
    if c == 0 then return table.concat(out) end
    out[#out + 1] = string.char(c)
  end
  return nil
end

-- Every occurrence of a byte string in a section, as virtual addresses.
function Image:find_all(section, needle)
  local hits, p, n, len = {}, section.bytes, #needle, section.size
  local first = needle:byte(1)
  local bytes = { needle:byte(1, n) }
  for o = 0, len - n do
    if p[o] == first then
      local ok = true
      for k = 2, n do
        if p[o + k - 1] ~= bytes[k] then ok = false; break end
      end
      if ok then hits[#hits + 1] = section.va + o end
    end
  end
  return hits
end

return M
