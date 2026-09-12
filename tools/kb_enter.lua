local n=0
local v17={}
emu.addMemoryCallback(function(a,v) v17[#v17+1]=v end, emu.callbackType.read, 0x4017)
local function hash()
  local ok,sb=pcall(emu.getScreenBuffer)
  if ok and type(sb)=="table" and #sb==61440 then
    local h=0; for i=1,61440,53 do h=(h*33+sb[i])%4294967296 end; return string.format("%08x",h),sb
  end return "?"
end
local function save(sb,tag)
  if not sb then return end
  local fh=io.open("/tmp/subor_desktop/e_"..tag..".raw","w")
  local buf={} for i=1,#sb do local x=sb[i]%4294967296; buf[#buf+1]=string.char(x%256,math.floor(x/256)%256,math.floor(x/65536)%256,math.floor(x/16777216)%256) end
  fh:write(table.concat(buf)); fh:close()
end
-- 键盘组合序列:每个组合按住一段帧
local combos={
  {Enter=true},{Space=true},{A=true},{S=true},{D=true},{F=true},{J=true},{K=true},{L=true},
  {Up=true},{Down=true},{Left=true},{Right=true},{Num1=true},{Esc=true},
  {Enter=true,Space=true},
}
local last=""
local cb=function()
  n=n+1
  local seg=math.floor(n/90)%#combos
  if n>=30 then
    -- 清掉上一组
    emu.setInput({},4)
    -- 按住当前组合
    emu.setInput(combos[seg+1],4)
  end
  if n%30==0 then
    local h,sb=hash()
    if h~=last then save(sb,string.format("%05d",n)); print(string.format("NEW f=%d h=%s",n,h)); last=h end
  end
  if n>=1800 then print("ENTER_DONE distinct_lasthash="..last) emu.stop(0) end
end
emu.addEventCallback(cb, emu.eventType.endFrame); emu.resume()
