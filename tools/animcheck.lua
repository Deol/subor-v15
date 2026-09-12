local n=0
local seen={}
local cb=function()
  n=n+1
  if n%45==0 then
    local ok,sb=pcall(emu.getScreenBuffer)
    if ok and type(sb)=="table" and #sb==61440 then
      local h=0; for i=1,61440,41 do h=(h*31+sb[i])%4294967296 end
      seen[h]=(seen[h] or 0)+1
    end
  end
  if n>=900 then
    local cnt=0 local nz=0
    for h,v in pairs(seen) do cnt=cnt+1 end
    local ok,sb=pcall(emu.getScreenBuffer)
    if ok and type(sb)=="table" then
      for i=1,#sb,37 do if sb[i]~=0 then nz=nz+1 end end
    end
    print(string.format("ANIM uniq_hashes=%d nonzero_px_sample=%d",cnt,nz))
    emu.stop(0)
  end
end
emu.addEventCallback(cb, emu.eventType.endFrame); emu.resume()
