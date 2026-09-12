local n=0
local function hash()
  local ok,sb=pcall(emu.getScreenBuffer)
  if ok and type(sb)=="table" and #sb==61440 then local h=0; for i=1,61440,41 do h=(h*31+sb[i])%4294967296 end; return h,sb end
  return 0,nil
end
local cb=function()
  n=n+1
  emu.setInput({CapsLock=true},4)
  if n==2400 then
    local h,sb=hash()
    if sb then
      local fh=io.open("/tmp/final.raw","w")
      local buf={} for i=1,#sb do local x=sb[i]%4294967296; buf[#buf+1]=string.char(x%256,math.floor(x/256)%256,math.floor(x/65536)%256,math.floor(x/16777216)%256) end
      fh:write(table.concat(buf)); fh:close()
    end
    local M=emu.memType
    print(string.format("FINAL f=%d hash=%08x m90=%02X m19=%02X",n,h,emu.read(0x90,M.nesInternalRam),emu.read(0x19,M.nesInternalRam)))
    print("SHOT_DONE") emu.stop(0)
  end
end
emu.addEventCallback(cb, emu.eventType.endFrame); emu.resume()
