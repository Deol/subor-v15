local M=emu.memType
local n=0
local last=0
local function s32()
  return emu.read(0x0530,M.nesInternalRam)+emu.read(0x0531,M.nesInternalRam)*256+emu.read(0x0532,M.nesInternalRam)*65536
end
local tries={}
local cb=function()
  n=n+1
  if n>=250 then
    local phase=math.floor((n-250)/25)%10
    if (n-250)%25==0 then
      for _,p in ipairs({5,6,7,8,0}) do emu.setInput({},p) end
      if phase==0 then tries={"A","5:Enter","6:A","7:Space","0:EnterA"}; emu.setInput({A=true},5)
      elseif phase==1 then emu.setInput({Enter=true},5)
      elseif phase==2 then emu.setInput({A=true},6)
      elseif phase==3 then emu.setInput({Space=true},6)
      elseif phase==4 then emu.setInput({Enter=true},7)
      elseif phase==5 then emu.setInput({A=true},7)
      elseif phase==6 then emu.setInput({Enter=true},8)
      elseif phase==7 then emu.setInput({Space=true},8)
      elseif phase==8 then emu.setInput({Enter=true},0)
      else emu.setInput({},5);emu.setInput({},6);emu.setInput({},7);emu.setInput({},8);emu.setInput({},0) end
      print(string.format("PH%d port tries @f%d 0530=%06X",phase,n,s32()))
    end
  end
  if n==900 then print("KBP_DONE") emu.stop(0) end
end
emu.addEventCallback(cb, emu.eventType.endFrame); emu.resume()
