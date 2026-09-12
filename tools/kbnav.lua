-- 键盘导航桌面: 尝试 Subor 键盘键 + 标准手柄, 每步截图
local nf=0
local function shot(tag)
  local ok,sb=pcall(emu.getScreenBuffer)
  if ok and type(sb)=="table" and #sb==61440 then
    local fh=io.open("/tmp/kbnav/"..tag..".raw","w")
    local buf={} for i=1,#sb do local x=sb[i]%4294967296; buf[#buf+1]=string.char(x%256,math.floor(x/256)%256,math.floor(x/65536)%256,math.floor(x/16777216)%256) end
    fh:write(table.concat(buf)); fh:close(); print("SHOT "..tag)
  end
end
local M=emu.memType
-- 事件序列 {帧, 键盘map port4, 手柄map port0, 截图tag}
local ev={
 {f=250, kb={},        pad={start=true}},
 {f=270, kb={},        pad={}},
 {f=285, kb={},        pad={up=true}},
 {f=305, kb={},        pad={}},
 {f=310, kb={},        pad={down=true}},
 {f=330, kb={},        pad={}},
 {f=340, kb={Enter=true},pad={}},
 {f=360, kb={},        pad={}},
 {f=370, shot_tag="after_enter"},
 {f=380, kb={},        pad={start=true}},
 {f=400, kb={},        pad={}},
 {f=420, kb={},        pad={a=true}},
 {f=440, kb={},        pad={}},
 {f=450, shot_tag="after_a"},
}
local function cur() for i=#ev,1,-1 do if nf>=ev[i].f then return ev[i] end end return {} end
local cb=function()
  nf=nf+1
  local e=cur()
  if e.kb or e.pad then emu.setInput(e.kb or {},4); emu.setInput(e.pad or {},0) end
  if e.shot_tag and nf==e.f then shot(e.shot_tag) end
  if nf==470 then shot("end") print("KBNAV_DONE") emu.stop(0) end
end
emu.addEventCallback(cb, emu.eventType.endFrame); emu.resume()
