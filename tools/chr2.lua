local M=emu.memType
local n=0
local function readvram(a) local ok,v=pcall(emu.read,a,M.nesVideoRam); return ok and v or nil end
local cb=function()
  n=n+1
  if n==400 then
    -- 全量扫 nesVideoRam 找非零区
    local nz=0 local first=-1
    for i=0,0x3FFF do local v=readvram(i); if v and v~=0 then nz=nz+1; if first<0 then first=i end end end
    print("VRAM nonzero="..nz.." first="..first)
    -- 也扫 nametable 类型
    local nz2=0
    for i=0,0x7FF do local ok,v=pcall(emu.read,i,M.nesNametableRam); if ok and v~=0 then nz2=nz2+1 end end
    print("NT nonzero="..nz2)
    print("CHR2_DONE") emu.stop(0)
  end
end
emu.addEventCallback(cb, emu.eventType.endFrame); emu.resume()
