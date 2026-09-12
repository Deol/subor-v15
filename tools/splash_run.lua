-- 环境变量 SPL_OUT, SPL_MAX(帧). 系统尝试各类输入，画面变化即存 .raw 并打印
local OUT=os.getenv("SPL_OUT") or "/tmp/splash_run"
local MAXF=tonumber(os.getenv("SPL_MAX")) or 1200
local M=emu.memType
local n=0
local function hash()
  local ok,sb=pcall(emu.getScreenBuffer)
  if ok and type(sb)=="table" and #sb==61440 then
    local h=0; for i=1,61440,41 do h=(h*31+sb[i])%4294967296 end
    return string.format("%08x",h), sb
  end return "?",nil
end
local function save(sb,tag)
  if not sb then return end
  local fh=io.open(OUT.."/s_"..tag..".raw","w")
  local buf={} for i=1,#sb do local x=sb[i]%4294967296; buf[#buf+1]=string.char(x%256,math.floor(x/256)%256,math.floor(x/65536)%256,math.floor(x/16777216)%256) end
  fh:write(table.concat(buf)); fh:close()
end
-- 输入日程表: {帧起点, 动作类型}
local sched={
  {t=200, what="pad_start"},
  {t=350, what="pad_a"},
  {t=500, what="kbd_enter"},
  {t=650, what="kbd_space"},
  {t=800, what="kbd_letters"},
  {t=950, what="mouse_click"},
  {t=1100,what="pad_all"},
}
local function apply()
  local cur=""
  for _,e in ipairs(sched) do if n>=e.t then cur=e.what end end
  if cur=="" then return end
  if cur=="pad_start" then emu.setInput({start=true},0)
  elseif cur=="pad_a" then emu.setInput({a=true},0)
  elseif cur=="kbd_enter" then emu.setInput({Enter=true},4)
  elseif cur=="kbd_space" then emu.setInput({Space=true},4)
  elseif cur=="kbd_letters" then emu.setInput({A=true},4)
  elseif cur=="mouse_click" then emu.setInput({left=true},1)
  elseif cur=="pad_all" then emu.setInput({up=true,a=true,start=true},0)
  end
end
local last=""
local cb=function()
  n=n+1
  apply()
  if n%15==0 then
    local h,sb=hash()
    local e0=emu.read(0xE0,M.nesInternalRam); local e1=emu.read(0xE1,M.nesInternalRam)
    local s30=emu.read(0x0530,M.nesInternalRam); local s34=emu.read(0x0534,M.nesInternalRam)
    if h~=last then
      save(sb,string.format("%05d",n))
      print(string.format("NEW f=%d h=%s E0=%02X E1=%02X 530=%02X 534=%02X",n,h,e0,e1,s30,s34))
      last=h
    end
  end
  if n>=MAXF then print("SPLASH_RUN_DONE") emu.stop(0) end
end
emu.addEventCallback(cb, emu.eventType.endFrame); emu.resume()
