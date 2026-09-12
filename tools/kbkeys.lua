local n=0
local cb=function()
  n=n+1
  if n==20 then
    for _,p in ipairs({0,1,2,3,4,5}) do
      for _,s in ipairs({0,1}) do
        local ok,r=pcall(function() return emu.getInput(p,s) end)
        if ok and type(r)=="table" then
          local o={} for k,v in pairs(r) do o[#o+1]=k end
          if #o>0 then table.sort(o) print(string.format("GP port=%d sub=%d: %s",p,s,table.concat(o," "))) end
        end
      end
    end
    print("KBKEYS_DONE") emu.stop(0)
  end
end
emu.addEventCallback(cb, emu.eventType.endFrame); emu.resume()
