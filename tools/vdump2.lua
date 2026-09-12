local M=emu.memType
local n=0
local function raw(name, mt, base, size)
  local fh=io.open("/tmp/vdump/"..name,"wb"); local buf={}
  for i=0,size-1 do local ok,v=pcall(emu.read,base+i,mt); buf[#buf+1]=ok and string.char(v) or string.char(0) end
  fh:write(table.concat(buf)); fh:close(); print("FILE "..name)
end
local cb=function()
  n=n+1
  if n==500 then
    raw("vram.bin", M.nesVideoRam, 0, 0x2000)          -- CHR-RAM(图块字模)
    raw("nt.bin", M.nesNametableRam, 0, 0x800)          -- 两个 nametable+attr
    raw("oam.bin", M.nesSpriteRam, 0, 0x100)            -- 精灵表
    print("VD2DONE") emu.stop(0)
  end
end
emu.addEventCallback(cb, emu.eventType.endFrame); emu.resume()
