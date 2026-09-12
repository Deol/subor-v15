local M=emu.memType
local n=0
local function region(name,s,e)
  local out={}
  for a=s,e do out[#out+1]=string.format("%02x", emu.read(a, M.nesMemory)) end
  local s64=table.concat(out)
  -- split to 4k chunks
  local fh=io.open("/tmp/subor_dump/"..name..".hex","w")
  fh:write(string.format("%04X\n", s)); fh:write(s64); fh:close()
  print("DUMPED "..name)
end
local cb=function()
  n=n+1
  if n==400 then
    local cs=emu.getCpuState()
    print("PC="..string.format("%04X",cs.pc).." A="..string.format("%02X",cs.a).." X="..string.format("%02X",cs.x).." Y="..string.format("%02X",cs.y).." SP="..string.format("%02X",cs.sp))
    pcall(region,"ram0400",0x0400,0x07FF)
    pcall(region,"ram0000",0x0000,0x03FF)
    pcall(region,"f600",0xF600,0xFFFF)
    pcall(region,"e000",0xE000,0xEFFF)
    print("D2_DONE") emu.stop(0)
  end
end
emu.addEventCallback(cb, emu.eventType.endFrame); emu.resume()
