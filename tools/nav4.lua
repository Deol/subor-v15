-- 输入在 inputPolled 时机生效: moveto + 双击开始
local nf=0          -- endFrame 计数
local np=0          -- inputPolled 计数
local cx,cy = 128,107
local tx,ty = 128,107
local leftHoldUntil = -1
local function clamp(v,a,b) if v<a then return a end if v>b then return b end return v end
local function shot(tag)
  local ok,sb=pcall(emu.getScreenBuffer)
  if ok and type(sb)=="table" and #sb==61440 then
    local fh=io.open("/tmp/subor_nav4/"..tag..".raw","w")
    local buf={} for i=1,#sb do local x=sb[i]%4294967296; buf[#buf+1]=string.char(x%256,math.floor(x/256)%256,math.floor(x/65536)%256,math.floor(x/16777216)%256) end
    fh:write(table.concat(buf)); fh:close(); print("SHOT "..tag.." @f"..nf)
  end
end
local function onPolled()
  np=np+1
  local dx,dy=0,0
  if math.abs(tx-cx)>2 or math.abs(ty-cy)>2 then
    dx=clamp(tx-cx,-24,24); dy=clamp(ty-cy,-24,24)
    cx=cx+dx; cy=cy+dy
  end
  local left = (np<=leftHoldUntil)
  emu.setInput({xOffset=dx,yOffset=dy,left=left},1)
end
local function onFrame()
  nf=nf+1
  if nf==280 then tx,ty=40,231
  elseif nf==360 then leftHoldUntil=np+6
  elseif nf==385 then leftHoldUntil=np+6          -- 双击
  elseif nf==440 then shot("menu_open")
  elseif nf==460 then tx,ty=60,150                  -- 菜单中第一项(往上展开猜测)
  elseif nf==520 then leftHoldUntil=np+6
  elseif nf==560 then shot("item_click")
  elseif nf>=600 then print("NAV4_DONE") emu.stop(0) end
end
emu.addEventCallback(onFrame, emu.eventType.endFrame)
emu.addEventCallback(onPolled, emu.eventType.inputPolled)
emu.resume()
