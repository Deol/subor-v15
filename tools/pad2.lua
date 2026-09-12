local n=0
local seq={}
local cbR = function(addr,val) if #seq<24 then seq[#seq+1]=string.format("%02X",val) end end
emu.addMemoryCallback(cbR, emu.callbackType.read, 0x4016)
local prev=""
local function setmode(m)
  if m==prev then return end
  prev=m
  if m=="a1" then emu.setInput(1,{a=true})
  elseif m=="a0" then emu.setInput(0,{a=true})
  else pcall(function() emu.setInput(1,{a=false}) end); emu.setInput(0,{a=false}) end
end
local cb=function()
  n=n+1
  if n==60 then setmode("a1") end
  if n==110 then setmode("a0") end
  if n==160 then setmode("off") end
  if n==100 then print("A1:"..table.concat(seq," ")) seq={} end
  if n==150 then print("A0:"..table.concat(seq," ")) seq={} end
  if n==200 then print("OFF:"..table.concat(seq," ")); print("PAD2_DONE") emu.stop(0) end
end
emu.addEventCallback(cb, emu.eventType.endFrame); emu.resume()
