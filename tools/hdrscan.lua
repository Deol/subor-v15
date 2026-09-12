local M=emu.memType
local n=0
local cb=function()
  n=n+1
  if n==200 then
    local a={} for i=0,7 do a[#a+1]=string.format("%02X",emu.read(0x8000+i,M.nesMemory)) end
    local c={} for i=0,7 do c[#i and i or 0,#c] end
    local cc={} for i=0,7 do cc[#cc+1]=string.format("%02X",emu.read(0xC000+i,M.nesMemory)) end
    print("H8000="..table.concat(a))
    print("HC000="..table.concat(cc))
    emu.stop(0)
  end
end
emu.addEventCallback(cb, emu.eventType.endFrame); emu.resume()
