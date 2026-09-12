local n=0
local M=emu.memType
local keys={"Enter","Space","Return","A","B","1","2","0","Up","Down","Left","Right","Start","F1","F2","Esc","CapsLock","Shift","Ctrl"}
local ki=0
local HOLD=180
local function sread(a) local ok,v=pcall(emu.read,a,M.nesInternalRam); return ok and v or -1 end
local function hash()
  local ok,sb=pcall(emu.getScreenBuffer)
  if ok and type(sb)=="table" and #sb==61440 then
    local h=0; for i=1,61440,41 do h=(h*31+sb[i])%4294967296 end; return h
  end return 0
end
-- 记录基线: 按住不动时画面是否在循环(连续采样 hash)
local hist={}
local cb=function()
  n=n+1
  if n<240 then
    emu.setInput({},4); emu.setInput({},0)
  else
    if (n-240)%HOLD==0 then ki=ki+1 end
    if ki<=#keys then
      local m={}; m[keys[ki]]=true
      emu.setInput(m,4)
      -- 也对手柄等价键
      if keys[ki]=="Enter" or keys[ki]=="Space" or keys[ki]=="Start" then emu.setInput({start=true},0)
      elseif keys[ki]=="A" then emu.setInput({a=true},0) end
    else emu.setInput({},4) end
  end
  hist[#hist+1]=hash()
  if #hist>60 then table.remove(hist,1) end
  if n%30==0 and n>=240 then
    local cur=keys[ki] or "-"
    print(string.format("f=%d key=%s m90=%02X m19=%02X hashes_uniq=%d E0=%02X", n, cur, sread(0x90), sread(0x19), (function() local s={} for _,v in ipairs(hist) do s[v]=1 end local c=0 for _ in pairs(s) do c=c+1 end return c end)(), sread(0xE0)))
  end
  if n>=240+#keys*HOLD+60 then print("BRUTE_DONE") emu.stop(0) end
end
emu.addEventCallback(cb, emu.eventType.endFrame); emu.resume()
