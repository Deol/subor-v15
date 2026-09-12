local n=0
local wantKey=false
-- 用 inputPolled 事件正确注入(文档推荐时机)
local function onPolled()
  if not wantKey then return end
  emu.setInput({Enter=true},4)
  emu.setInput({A=true},0)
  emu.setInput({a=true,start=true},0)
end
emu.addEventCallback(onPolled, emu.eventType.inputPolled)
local function hash()
  local ok,sb=pcall(emu.getScreenBuffer)
  if ok and type(sb)=="table" and #sb==61440 then
    local h=0; for i=1,61440,53 do h=(h*33+sb[i])%4294967296 end; return string.format("%08x",h),sb
  end return "?"
end
local function save(sb,tag)
  local fh=io.open("/tmp/subor_polled/p_"..tag..".raw","w")
  local buf={} for i=1,#sb do local x=sb[i]%4294967296; buf[#buf+1]=string.char(x%256,math.floor(x/256)%256,math.floor(x/65536)%256,math.floor(x/16777216)%256) end
  fh:write(table.concat(buf)); fh:close()
end
local last=""
local cb=function()
  n=n+1
  if n>=120 then wantKey=true end           -- splash 出现后开始持续喂键
  if n%15==0 then
    local h,sb=hash()
    if h~=last then save(sb,string.format("%05d",n)); print(string.format("NEW f=%d h=%s",n,h)); last=h end
  end
  if n>=1500 then print("POLLED_DONE last="..last) emu.stop(0) end
end
emu.addEventCallback(cb, emu.eventType.endFrame); emu.resume()
