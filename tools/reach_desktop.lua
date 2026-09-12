local n=0
local M=emu.memType
local function hash()
  local ok,sb=pcall(emu.getScreenBuffer)
  if ok and type(sb)=="table" and #sb==61440 then
    local h=0; for i=1,61440,53 do h=(h*33+sb[i])%4294967296 end
    return string.format("%08x",h), sb
  end return "?",nil
end
local saved={}
local function save(sb,n)
  if not sb then return end
  local fh=io.open(string.format("/tmp/subor_desktop/d_%05d.raw",n),"w")
  local buf={} for i=1,#sb do local x=sb[i]%4294967296; buf[#buf+1]=string.char(x%256,math.floor(x/256)%256,math.floor(x/65536)%256,math.floor(x/16777216)%256) end
  fh:write(table.concat(buf)); fh:close()
end
-- 输入脚本:周期切换不同操作
local function drive()
  local seg=math.floor(n/60)%10
  if seg==0 then emu.setInput({start=true},0)
  elseif seg==1 then emu.setInput({a=true},0)
  elseif seg==2 then emu.setInput({left=true},1)          -- mouse click
  elseif seg==3 then emu.setInput({left=false},1)
  elseif seg==4 then emu.setInput({a=true,b=true,up=true,down=true,left=true,right=true},0)
  elseif seg==5 then emu.setInput({A=true},4)             -- keyboard attempt
  elseif seg==6 then emu.setInput({Space=true},4)
  elseif seg==7 then emu.setInput({Enter=true},4)
  elseif seg==8 then emu.setInput({select=true},0)
  else emu.setInput({},0); emu.setInput({},1) end
end
local last=""
local cb=function()
  n=n+1
  if n>=60 then drive() end
  if n%20==0 then
    local h,sb=hash()
    if h~=last then
      save(sb,n); last=h
      print(string.format("NEW f=%d h=%s",n,h))
    end
  end
  if n>=2400 then print("DESKTOP_RUN_DONE distinct="..#saved) emu.stop(0) end
end
emu.addEventCallback(cb, emu.eventType.endFrame); emu.resume()
