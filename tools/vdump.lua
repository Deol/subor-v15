local M=emu.memType
local n=0
local function keys(t) local o={} for k,v in pairs(t) do o[#o+1]=k.."="..v end table.sort(o) return table.concat(o," ") end
local function dumpfile(name, mt, base, size)
  local fh=io.open("/tmp/vdump/"..name,"wb")
  local buf={}
  for i=0,size-1 do
    local ok,v=pcall(emu.read, base+i, mt)
    buf[#buf+1]= ok and string.char(v) or string.char(0)
  end
  fh:write(table.concat(buf)); fh:close()
  print("FILE "..name.." "..size)
end
local cb=function()
  n=n+1
  if n==3 then print("MEMTYPE "..keys(M)) end
  if n==500 then
    if M.nesVRAM then dumpfile("vram.bin", M.nesVRAM, 0, 0x2000) end
    if M.nesNametableRam then dumpfile("nt.bin", M.nesNametableRam, 0, 0x800) end
    if M.nesInternalRam then dumpfile("wram0.bin", M.nesInternalRam, 0, 0x800) end
    print("VDONE") emu.stop(0)
  end
end
emu.addEventCallback(cb, emu.eventType.endFrame); emu.resume()
