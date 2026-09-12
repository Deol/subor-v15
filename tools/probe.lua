local n=0; while n<240 do emu.frameadvance(); n=n+1 end
print("FRAMECOUNT="..n)
print("SYSINFO="..tostring(client and client.getsysteminfo and client.getsysteminfo() or "n/a"))
for _,a in ipairs({0x0019,0x0090,0x000C,0x000D,0x0099,0x0001}) do
  print(string.format("RAM $%02X=%02X", a, memory.readbyte(a)))
end
print("PC="..tostring(emu and emu.getregister and emu.getregister("PC") or "?"))
emu.stop(0)
