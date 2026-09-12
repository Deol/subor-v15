local n=0
local reads4016, reads4017 = 0, 0
local v4016, v4017 = {}, {}
local cbR4016 = function(addr,val) reads4016=reads4016+1; if #v4016<12 then v4016[#v4016+1]=string.format("%02X",val) end end
local cbR4017 = function(addr,val) reads4017=reads4017+1; if #v4017<12 then v4017[#v4017+1]=string.format("%02X",val) end end
local strobeW = function(addr,val) if #v4016>100 then return end end
pcall(function() emu.addMemoryCallback(cbR4016, emu.callbackType.read, 0x4016) end)
pcall(function() emu.addMemoryCallback(cbR4017, emu.callbackType.read, 0x4017) end)
local cb=function()
  n=n+1
  if n==200 then
    print(string.format("BUS f=200 r4016=%d [%s] r4017=%d [%s]", reads4016, table.concat(v4016," "), reads4017, table.concat(v4017," ")))
  end
  if n>=201 then print("BUS_DONE") emu.stop(0) end
end
emu.addEventCallback(cb, emu.eventType.endFrame); emu.resume()
