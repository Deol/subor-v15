-- 录 1200 帧（20 秒），每 20 帧存屏 + 每帧打一行 RAM 摘要
local n=0
local cb=function()
  n=n+1
  if n%20==0 then
    local ok,sb=pcall(emu.getScreenBuffer)
    if ok and type(sb)=="table" and #sb==61440 then
      print(string.format("FRAME %d", n))
      for s=1,61440,240 do
        local buf={}
        for i=s,math.min(s+239,61440) do buf[#buf+1]=string.format("%08x",sb[i]%4294967296) end
        print("PIX "..table.concat(buf))
      end
    end
  end
  if n%30==0 then
    local ok,r90=pcall(emu.read,0x90); local ok2,rd=pcall(emu.read,0x19)
    local cs=emu.getCpuState and emu.getCpuState() or {}
    print(string.format("STAT f=%d PC=%s r90=%s r19=%s", n,
      cs.PC and string.format("%04X",cs.PC) or "?",
      ok and string.format("%02X",r90) or "?",
      ok2 and string.format("%02X",rd) or "?"))
  end
  if n>=1200 then print("LONGREC_DONE") emu.stop(0) end
end
emu.addEventCallback(cb, emu.eventType.endFrame)
emu.resume()
