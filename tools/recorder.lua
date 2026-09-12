-- MesenCE 无头正式录制器
-- 环境变量: REC_OUT(输出目录,默认/tmp/subor_rec) REC_FRAMES(默认600)
-- 输出: ram_timeline.csv + f%05d.raw(256x240 ARGB) + events.txt
local OUT = os.getenv("REC_OUT") or "/tmp/subor_rec"
local MAXF = tonumber(os.getenv("REC_FRAMES")) or 600
local n = 0
local M = emu.memType
local held = {}
local function setbtn(map)
  for k in pairs(held) do held[k] = nil end
  for k, v in pairs(map) do held[k] = v end
  emu.setInput(1, held)
end
-- 分阶段输入脚本：每 60 帧尝试一种操作（间隔连按 2 次）
local function stage()
  local seg = math.floor(n / 60)
  local pulse = (n % 30) < 8
  if n < 240 then return {} end
  if seg == 4 then return { A = pulse, B = pulse, Select = pulse, Start = pulse } end
  if seg == 5 then return { Start = pulse } end
  if seg == 6 then return { A = pulse } end
  if seg == 7 then return { Down = pulse } end
  if seg == 8 then return { Right = pulse } end
  if seg == 9 then return { Up = pulse } end
  return {}
end
local prevhash = ""
local function hash_screen(sb)
  local h = 0
  for i = 1, 61440, 97 do h = (h * 31 + sb[i]) % 4294967296 end
  return string.format("%08x", h)
end
local csv = io.open(OUT .. "/ram_timeline.csv", "w")
csv:write("frame,PC,A,X,Y,S,r01,r0C,r0D,r19,r90,r91,r96,r99,r9A,screenhash\n")
local function rd(a) local ok, v = pcall(emu.read, a, M.nesInternalRam); if ok then return v end return -1 end
local cb = function()
  n = n + 1
  setbtn(stage())
  if n % 15 == 0 then
    local cs = emu.getCpuState and emu.getCpuState() or {}
    local ok, sb = pcall(emu.getScreenBuffer)
    local sh = "?"
    if ok and type(sb) == "table" and #sb == 61440 then sh = hash_screen(sb) end
    csv:write(string.format("%d,%04X,%02X,%02X,%02X,%02X,%02X,%02X,%02X,%02X,%02X,%02X,%02X,%02X,%02X,%s\n",
      n, cs.PC or 0, cs.A or 0, cs.X or 0, cs.Y or 0, cs.S or 0,
      rd(0x01), rd(0x0C), rd(0x0D), rd(0x19), rd(0x90), rd(0x91), rd(0x96), rd(0x99), rd(0x9A), sh))
    if n % 30 == 0 and ok and sh ~= prevhash then
      prevhash = sh
      local fh = io.open(OUT .. "/f" .. string.format("%05d", n) .. ".raw", "w")
      if fh then
        local buf = {}
        for i = 1, #sb do
          local v = sb[i] % 4294967296
          buf[#buf + 1] = string.char(v % 256, math.floor(v / 256) % 256, math.floor(v / 65536) % 256, math.floor(v / 16777216) % 256)
        end
        fh:write(table.concat(buf)); fh:close()
      end
    end
  end
  if n >= MAXF then
    csv:close()
    print("REC_DONE frames=" .. n)
    emu.stop(0)
  end
end
emu.addEventCallback(cb, emu.eventType.endFrame)
print("REC_START out=" .. OUT .. " max=" .. MAXF)
emu.resume()
