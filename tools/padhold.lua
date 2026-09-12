local n=0
local M=emu.memType
local cnt16=0
emu.addMemoryCallback(function(a,v) cnt16=cnt16+1 end, emu.callbackType.read, 0x4016)
local cb=function()
  n=n+1
  emu.setInput({start=true},0)     -- 1P start 一直按
  if n%40==0 then
    local latch=emu.read(0x0121,M.nesInternalRam)
    local a=emu.read(0x0530,M.nesInternalRam); local b=emu.read(0x0531,M.nesInternalRam); local c=emu.read(0x0532,M.nesInternalRam)
    print(string.format("f=%d latch0121=%02X 530-32=%02X%02X%02X r4016cnt=%d",n,latch,a,b,c,cnt16))
  end
  if n>=320 then print("PADHOLD_DONE") emu.stop(0) end
end
emu.addEventCallback(cb, emu.eventType.endFrame); emu.resume()
