local M=emu.memType
local n=0
local cb=function()
  n=n+1
  if n==500 then
    local buf={}
    for i=0,0x1F do local v=emu.read(0x3F00+i, M.nesMemory); buf[#buf+1]=string.format("%02X",v) end
    print("PAL "..table.concat(buf," "))
    emu.stop(0)
  end
end
emu.addEventCallback(cb, emu.eventType.endFrame); emu.resume()
