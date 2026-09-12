local M=emu.memType
local n=0
local cb=function()
  n=n+1
  if n==400 then
    -- 试不同读法
    local t={}
    for i=0,15 do t[#t+1]=tostring(emu.read(i, M.nesVideoRam)) end
    print("VRAMread0-15 "..table.concat(t," "))
    -- getTile? 反射 emu 表里含 tile 的函数
    local ks={} for k,v in pairs(emu) do if k:find("[Tt]ile") or k:find("[Vv]ram") or k:find("[Pp]pu") or k:find("[Cc]hr") then ks[#ks+1]=k.."("..type(v)..")" end end
    print("EMU_TILEFN "..table.concat(ks," "))
    print("CHR_DONE") emu.stop(0)
  end
end
emu.addEventCallback(cb, emu.eventType.endFrame); emu.resume()
