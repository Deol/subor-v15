-- 长时间运行, 每 40 帧采样 $8000/$C000 头 24 字节 + 尝试触发各模块加载(键盘p4+手柄p0组合扫描)
local M=emu.memType
local n=0
local out=io.open("/tmp/permut/samples.txt","w")
local function head(base)
  local b={} for i=0,23 do b[#b+1]=string.format("%02X",emu.read(base+i,M.nesMemory)) end
  return table.concat(b)
end
local function inputcycle()
  local seg=math.floor(n/120)%8
  if seg==0 then emu.setInput({start=true},0) end
  if seg==1 then emu.setInput({a=true},0) end
  if seg==2 then emu.setInput({up=true},0) end
  if seg==3 then emu.setInput({down=true},0) end
  if seg==4 then emu.setInput({A=true},4) end
  if seg==5 then emu.setInput({Enter=true},4) end
  if seg==6 then emu.setInput({Space=true},4) end
  if seg==7 then emu.setInput({start=true,a=true},0) end
end
local cb=function()
  n=n+1
  if n>=300 and n<=9000 then inputcycle() else emu.setInput({},0); emu.setInput({},4) end
  if n%40==0 then
    out:write(string.format("%d %s %s\n", n, head(0x8000), head(0xC000)))
  end
  if n>=9000 then out:close() print("PERMUT_DONE") emu.stop(0) end
end
emu.addEventCallback(cb, emu.eventType.endFrame); emu.resume()
