-- 无文件 IO 录制：屏幕缓冲 hex 分块打到 stdout
local n=0
local function emit_frame_shot(fno)
  local ok, sb = pcall(emu.getScreenBuffer)
  if not (ok and type(sb)=="table" and #sb==61440) then print("SHOTERR "..tostring(sb)) return end
  print(string.format("FRAME %d SIZE 256x240 PIXELS %d", fno, #sb))
  -- 每 128 像素一行 hex，防单行过长被截
  local row=128
  for start=1,#sb,row do
    local buf={}
    for i=start, math.min(start+row-1,#sb) do
      local v=sb[i]
      buf[#buf+1]=string.format("%08x", v % 4294967296)
    end
    print("PIX "..table.concat(buf))
  end
end
local cb=function()
  n=n+1
  if n==90 or n==180 or n==240 then emit_frame_shot(n) end
  if n==240 then print("SHOTS_DONE") emu.stop(0) end
end
emu.addEventCallback(cb, emu.eventType.endFrame)
emu.resume()
