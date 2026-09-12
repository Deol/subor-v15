-- 活体 bank 测绘: 在多个时点 dump $8000/$A000/$C000/$E000 各 256B + 关键例程
local M=emu.memType
local snaps={200,500,1000,2000}
local si=0
local function w8(a) return string.format("%02X", emu.read(a, M.nesMemory)) end
local function dumpwin(tag,base,nbytes)
  local buf={} for i=0,nbytes-1 do buf[#buf+1]=w8(base+i) end
  local fh=io.open("/tmp/livemap/"..tag..".hex","w"); fh:write(table.concat(buf)); fh:close()
end
local cb=function()
  if emu.getCpuState then end
  local n=emu.frameCount and emu.frameCount() or 0
  si=si+1
  local f=si
  if f==200 or f==500 or f==1000 or f==2000 then
    dumpwin("w"..f.."_8000",0x8000,256)
    dumpwin("w"..f.."_A000",0xA000,256)
    dumpwin("w"..f.."_C000",0xC000,256)
    dumpwin("w"..f.."_E000",0xE000,256)
    dumpwin("blitter_FC4E",0xFC4E,0x180)
    dumpwin("disp_C0E0",0xC0E0,0x260)
    print("SNAP at frame "..f)
  end
  if f>=2010 then print("LIVEMAP_DONE") emu.stop(0) end
end
emu.addEventCallback(cb, emu.eventType.endFrame); emu.resume()
