local M=emu.memType
local n=0
local function dumpwin(name,base)
  local buf={} for i=0,0x3FFF do buf[#buf+1]=string.format("%02X",emu.read(base+i,M.nesMemory)) end
  local fh=io.open("/tmp/bankmap/"..name..".hex","w"); fh:write(table.concat(buf)); fh:close()
  print("WIN "..name)
end
local cb=function()
  n=n+1
  if n==500 then
    dumpwin("w8000",0x8000)
    dumpwin("wA000",0xA000)
    dumpwin("wC000",0xC000)
    dumpwin("wE000",0xE000)
    print("bankreg0167="..string.format("%02X",emu.read(0x0167,M.nesInternalRam)))
    print("BM_DONE") emu.stop(0)
  end
end
emu.addEventCallback(cb, emu.eventType.endFrame); emu.resume()
