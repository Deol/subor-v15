-- 绝对坐标鼠标导航: 双击"开始", 截图观察
local n=0
local function shot(tag)
  local ok,sb=pcall(emu.getScreenBuffer)
  if ok and type(sb)=="table" and #sb==61440 then
    local fh=io.open("/tmp/subor_nav2/"..tag..".raw","w")
    local buf={} for i=1,#sb do local x=sb[i]%4294967296; buf[#buf+1]=string.char(x%256,math.floor(x/256)%256,math.floor(x/65536)%256,math.floor(x/16777216)%256) end
    fh:write(table.concat(buf)); fh:close(); print("SHOT "..tag)
  end
end
local function pos(x,y) emu.setInput({xOffset=x,yOffset=y,left=false},1) end
local S={
  {f=300, a=function() pos(40,230) end},
  {f=320, a=function() emu.setInput({left=true},1) end},
  {f=330, a=function() emu.setInput({left=false},1) end},
  {f=345, a=function() emu.setInput({left=true},1) end},  -- 双击第二击
  {f=355, a=function() emu.setInput({left=false},1) end},
  {f=400, a=function() shot("start_menu") end},
  {f=420, a=function() pos(60,120) end},   -- 试探菜单项(若菜单向上展开)
  {f=440, a=function() emu.setInput({left=true},1) end},
  {f=450, a=function() emu.setInput({left=false},1) end},
  {f=500, a=function() shot("menu_item") end},
}
local cb=function()
  n=n+1
  for _,e in ipairs(S) do if n==e.f then e.a() end end
  if n>=520 then print("NAV2_DONE") emu.stop(0) end
end
emu.addEventCallback(cb, emu.eventType.endFrame); emu.resume()
