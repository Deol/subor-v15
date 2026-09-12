-- 桌面导航: 鼠标移到开始按钮并点击,每步存图
local n=0
local phase=0
local function shot(tag)
  local ok,sb=pcall(emu.getScreenBuffer)
  if ok and type(sb)=="table" and #sb==61440 then
    local fh=io.open("/tmp/subor_nav/"..tag..".raw","w")
    local buf={} for i=1,#sb do local x=sb[i]%4294967296; buf[#buf+1]=string.char(x%256,math.floor(x/256)%256,math.floor(x/65536)%256,math.floor(x/16777216)%256) end
    fh:write(table.concat(buf)); fh:close(); print("SHOT "..tag)
  end
end
-- 事件机: at f0: 等桌面出现(hashes 静止后才导航)
-- 简化: 300 帧确认桌面;然后: 移到(28,225) 点开始
local function move(dx,dy) emu.setInput({xOffset=dx,yOffset=dy,left=false},1) end
local function click() emu.setInput({left=true},1) end
local function release() emu.setInput({left=false},1) end
local seq={
  {at=300, f=function() shot("d0_desktop"); phase=1 end},
}
local steps={ -- 从 320 帧起: 每 40 帧一步
  {f=320, act="movestart"},  -- 往左下移
  {f=360, act="movestart"},
  {f=400, act="movestart"},
  {f=440, act="movestart"},
  {f=480, act="click1"},
  {f=500, act="release"},
  {f=540, act="shot1"},
  {f=560, act="click2"},
  {f=580, act="release"},
  {f=620, act="shot2"},
  {f=660, act="down"},
  {f=700, act="shot3"},
}
local function doact(a)
  if a=="movestart" then move(-20,14)
  elseif a=="click1" or a=="click2" then click()
  elseif a=="release" then release()
  elseif a=="shot1" then shot("nav1")
  elseif a=="shot2" then shot("nav2")
  elseif a=="shot3" then shot("nav3")
  elseif a=="down" then emu.setInput({down=true},0); emu.setInput({yOffset=6,left=false},1)
  end
end
local cb=function()
  n=n+1
  for _,e in ipairs(seq) do if n==e.at then e.f() end end
  for _,s in ipairs(steps) do if n==s.f then doact(s.act) end end
  if n>=760 then shot("end"); print("NAV_DONE") emu.stop(0) end
end
emu.addEventCallback(cb, emu.eventType.endFrame); emu.resume()
