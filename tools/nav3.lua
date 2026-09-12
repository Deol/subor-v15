-- moveto 状态机 + 双击开始按钮
local n=0
local cx,cy = 128,107          -- 光标起点(中心)
local tx,ty = 128,107          -- 目标
local clickN=-1                -- 点击计划帧
local relN=-1
local clickN2=-1
local function clamp(v,a,b) if v<a then return a end if v>b then return b end return v end
local function shot(tag)
  local ok,sb=pcall(emu.getScreenBuffer)
  if ok and type(sb)=="table" and #sb==61440 then
    local fh=io.open("/tmp/subor_nav3/"..tag..".raw","w")
    local buf={} for i=1,#sb do local x=sb[i]%4294967296; buf[#buf+1]=string.char(x%256,math.floor(x/256)%256,math.floor(x/65536)%256,math.floor(x/16777216)%256) end
    fh:write(table.concat(buf)); fh:close(); print("SHOT "..tag)
  end
end
local function sched(fn,at) fn.at=at; pending[#pending+1]=fn end
local cb=function()
  n=n+1
  -- 计划事件
  if n==280 then tx,ty=40,231 end                      -- 目标:开始按钮
  if n==340 then clickN=345; clickN2=360 end           -- 双击
  if n==430 then shot("menu_open") end
  if n==450 then tx,ty=40,180 end                      -- 假设菜单向上展开,点中间
  if n==500 then relN=505 end
  -- 移动
  local dx,dy = 0,0
  if math.abs(tx-cx)>3 or math.abs(ty-cy)>3 then
    dx=clamp(tx-cx,-40,40); dy=clamp(ty-cy,-30,30)
    local step=1
    local ndx=clamp(dx,-24,24); local ndy=clamp(dy,-24,24)
    cx=cx+ndx; cy=cy+ndy
    dx,dy=ndx,ndy
  else cx,cy=tx,ty end
  local left=false
  if clickN>0 then
    if n==clickN then left=true end
    if n==clickN+8 then clickN=-1 end
  end
  if clickN2>0 then
    if n==clickN2 then left=true end
    if n==clickN2+8 then clickN2=-1 end
  end
  if relN>0 and n==relN then relN=-1 end
  if n>=335 and n<=338 then left=true end
  if n>=350 and n<=353 then left=true end
  if n>=505 and n<=508 then left=true end
  emu.setInput({xOffset=dx,yOffset=dy,left=left},1)
  if n>=560 then shot("end"); print("NAV3_DONE") emu.stop(0) end
end
local pending={}
emu.addEventCallback(cb, emu.eventType.endFrame); emu.resume()
