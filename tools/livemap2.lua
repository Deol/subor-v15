local M=emu.memType
local n=0
local function w(a) return string.format("%02X", emu.read(a,M.nesMemory)) end
local function dumpram(name,s,e)
  local buf={} for a=s,e do buf[#buf+1]=w(a) end
  local fh=io.open("/tmp/livemap2/"..name..".hex","w"); fh:write(string.format("%04X\n",s)); fh:write(table.concat(buf)); fh:close()
  print("RAMDUMP "..name)
end
local cb=function()
  n=n+1
  if n==500 then
    dumpram("ram0600",0x0600,0x07FF)   -- 蹦床+NMI 例程(从 ROM 拷进 RAM)
    print("done") emu.stop(0)
  end
end
emu.addEventCallback(cb, emu.eventType.endFrame); emu.resume()
