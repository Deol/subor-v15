-- 到桌面后, dump WRAM 找光标坐标; 尝试 teleport
local nf=0
local M=emu.memType
local done=false
local function dump_and_find()
  -- 光标屏幕坐标 ~ (157,168) 视桌面逻辑分辨率而定; 找 (x,y) 相邻字节
  local out={}
  for a=0x0400,0x07FF do
    local v=emu.read(a,M.nesInternalRam)
    local v2=emu.read(a+1,M.nesInternalRam)
    -- 候选: 某处等于最近两帧光标位置的字节对
    if v>40 and v<210 and v2>40 and v2<210 then
      out[#out+1]=string.format("%04X:%02X,%02X",a,v,v2)
    end
  end
  print("CURSORCANDIDATES("..#out.."): "..table.concat(out," "))
end
local cb=function()
  nf=nf+1
  if nf==250 and not done then done=true; dump_and_find(); print("CURSOR_DONE") emu.stop(0) end
end
emu.addEventCallback(cb, emu.eventType.endFrame); emu.resume()
