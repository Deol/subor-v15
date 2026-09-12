-- 总线访问画像: 每帧统计 CPU 读写分布 + dump $8000/$C000 窗口头
local M=emu.memType
local n=0
local hist0,hist1
local function newhist() local h={} for a=0x8000,0xBFFF do h[a]=0 end for a=0xC000,0xFFFF do h[a]=0 end return h end
-- 用 addMemoryCallback 全局监控太重; 改用 getAccessCounters? 试之
local okc, cnt = pcall(function() return emu.getAccessCounters(emu.counterType and emu.counterType.readCount or 0, M.nesMemory) end)
print("AccessCounters ok="..tostring(okc).." type="..type(cnt))
local cb=function()
  n=n+1
  if n==150 then
    local buf={}
    for i=0,15 do buf[#buf+1]=string.format("%02X",emu.read(0x8000+i,M.nesMemory)) end
    for i=0,15 do buf[#buf+1]=string.format("%02X",emu.read(0xC000+i,M.nesMemory)) end
    print("SNAP150_8000 "..table.concat(buf," ",1,16))
    print("SNAP150_C000 "..table.concat(buf," ",17,32))
    if okc and type(cnt)=="table" then
      -- 直方图: 每 512B 桶的 readcount, 找热点
      local buck={}
      for i=1,#cnt do buck[math.floor((i-1)/512)+1]=(buck[math.floor((i-1)/512)+1] or 0)+(cnt[i].ReadCount or 0) end
      local top={} for k,v in pairs(buck) do top[#top+1]={k,v} end
      table.sort(top,function(a,b) return a[2]>b[2] end)
      local s={} for i=1,12 do if top[i] then s[#s+1]=string.format("%04X:%d",top[i][1]*512,top[i][2]) end end
      print("HOT12 "..table.concat(s," "))
    end
  end
  if n==400 then
    local buf={}
    for i=0,15 do buf[#buf+1]=string.format("%02X",emu.read(0x8000+i,M.nesMemory)) end
    print("SNAP400_8000 "..table.concat(buf," "))
    print("AP_DONE") emu.stop(0)
  end
end
emu.addEventCallback(cb, emu.eventType.endFrame); emu.resume()
