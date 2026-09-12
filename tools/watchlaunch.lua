local M=emu.memType
local n=0
local log={}
local function wC1(a,v) log[#log+1]=string.format("C1<= %02X @f%d",v,n) end
local function wC2(a,v) log[#log+1]=string.format("C2<= %02X @f%d",v,n) end
local function wC3(a,v) log[#log+1]=string.format("C3<= %02X @f%d",v,n) end
emu.addMemoryCallback(wC1, emu.callbackType.write, 0x00C1)
emu.addMemoryCallback(wC2, emu.callbackType.write, 0x00C2)
emu.addMemoryCallback(wC3, emu.callbackType.write, 0x00C3)
local names={"Enter","Space","A","S","D","F","1","2","Up","Down","Left","Right","F1","Tab","Esc"}
local i=0
local cb=function()
  n=n+1
  if n>=200 and n<200+#names*120 then
    if (n-200)%120==0 then
      i=math.floor((n-200)/120)+1
      local m={}; m[names[i]]=true
      emu.setInput(m,4)
    end
    if (n-200)%120==40 then emu.setInput({},4) end
  end
  if n>=200+#names*120+30 then
    for _,l in ipairs(log) do print("LOG "..l) end
    print(string.format("WATCH_DONE writes=%d",#log))
    emu.stop(0)
  end
end
emu.addEventCallback(cb, emu.eventType.endFrame); emu.resume()
