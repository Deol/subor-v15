local M=emu.memType
local n=0
local cb=function()
  n=n+1
  if n==500 then
    local s={}
    for i=0,15 do local ok,v=pcall(emu.read,0x2007+i,M.nesMemory); s[#s+1]= ok and string.format("%02X",v) or "xx" end
    print("CPU2007mir "..table.concat(s," "))
    local t={}
    for i=0,7 do local ok,v=pcall(emu.read,0x2000+i,M.nesMemory); t[#t+1]= ok and string.format("%02X",v) or "xx" end
    print("CPU2000mir "..table.concat(t," "))
    emu.stop(0)
  end
end
emu.addEventCallback(cb, emu.eventType.endFrame); emu.resume()
