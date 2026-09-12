local n=0
local hit=nil
local seen={}
-- 监控 4017 读到的值集合
emu.addMemoryCallback(function(a,v) seen[v]=(seen[v] or 0)+1 end, emu.callbackType.read, 0x4017)
local function allChanged()
  local base = seen[0x5E] or 0
  local other=0
  for k,v in pairs(seen) do if k~=0x5E then other=other+v end end
  return other>0
end
local keys={}
for c in string.gmatch("ABCDEFGHIJKLMNOPQRSTUVWXYZ",".") do keys[#keys+1]=c end
for i=1,9 do keys[#keys+1]=tostring(i) end
keys[#keys+1]="Enter"; keys[#keys+1]="Space"; keys[#keys+1]="any"
local ci=0
local cb=function()
  n=n+1
  if n==40 then ci=1; end
  if n>=40 and n<40+#keys*12 then
    if (n-40)%12==0 then ci=math.floor((n-40)/12)+1
      local m={}; m[keys[ci]]=true
      emu.setInput(m,4)
    end
  end
  if n==40+#keys*12+5 then
    local ks={} for k,v in pairs(seen) do ks[#ks+1]=string.format("%02X:%d",k,v) end; table.sort(ks)
    print("4017VALUES "..table.concat(ks," "))
    print("CHANGED="..tostring(allChanged()))
    print("KBF_DONE") emu.stop(0)
  end
end
emu.addEventCallback(cb, emu.eventType.endFrame); emu.resume()
