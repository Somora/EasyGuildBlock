-- Lua 5.1 mock regression: run from addon root.
local frame,value,lines,clock,checks,sets = nil,nil,0,10000,0,0
local function check(value,label) assert(value,label);checks=checks+1 end
SlashCmdList={}
DEFAULT_CHAT_FRAME={AddMessage=function() lines=lines+1 end}
GetServerTime=function() return clock end
local function set(v) sets=sets+1;value=v end
SetAutoDeclineGuildInvites=set
GetAutoDeclineGuildInvites=function() return value end
local function load()
    frame={events={},scripts={}}
    function frame:RegisterEvent(event) self.events[event]=true end
    function frame:UnregisterEvent(event) self.events[event]=nil end
    function frame:SetScript(event,fn) self.scripts[event]=fn end
    CreateFrame=function() return frame end
    assert(loadfile("EasyGuildBlock.lua"))("EasyGuildBlock")
    check(frame.events.PLAYER_LOGIN,"Login registered")
    frame.scripts.OnEvent(frame,"PLAYER_LOGIN")
    check(not frame.events.PLAYER_LOGIN and frame.scripts.OnEvent==nil,"Login watcher removed")
    return SlashCmdList.EASYGUILDBLOCK
end
local function tick(seconds)
    clock=clock+seconds
    if frame.scripts.OnUpdate then frame.scripts.OnUpdate(frame,seconds) end
end
local slash=load()
check(value==true and not frame.scripts.OnUpdate,"Default block, no polling")
slash("allow")
check(value==false and EasyGuildBlockDB.allowUntil==10300 and frame.scripts.OnUpdate,"Default 5 minutes")
tick(40);check(value==false,"Still allowed")
slash=load()
check(value==false and EasyGuildBlockDB.allowUntil==10300,"Reload keeps absolute expiry")
tick(259);check(value==false,"Before expiry")
tick(1);check(value==true and EasyGuildBlockDB.allowUntil==nil and not frame.scripts.OnUpdate,"Expiry restores block")
slash("allow 2");check(value==false and EasyGuildBlockDB.allowUntil==clock+120,"Custom duration")
slash("allow 61");check(EasyGuildBlockDB.allowUntil==clock+120,"Invalid duration not set")
slash("allow 1.5");check(EasyGuildBlockDB.allowUntil==clock+120,"Fractional duration rejected")
slash("block");check(value==true and not frame.scripts.OnUpdate and EasyGuildBlockDB.allowUntil==nil,"Manual cancel")
slash("allow 3");clock=clock+181
slash=load();check(value==true and not EasyGuildBlockDB.allowUntil,"Expired while offline")
EasyGuildBlockDB.allowUntil=clock+999999
slash=load();check(value==true and not EasyGuildBlockDB.allowUntil,"Implausible expiry")
GetServerTime=nil;time=nil;slash("allow 5")
check(value==true and not EasyGuildBlockDB.allowUntil,"Missing clock fail closed")
time=function()return clock end
slash("allow 1");check(value==false and EasyGuildBlockDB.allowUntil==clock+60,"Legacy time fallback")
time=nil;tick(1)
check(value==true and not EasyGuildBlockDB.allowUntil,"Clock failure while allowed")
GetServerTime=function() return clock end
SetAutoDeclineGuildInvites=function(v) if not v then error("failed") else set(v) end end
slash("allow 1");check(value==true and not EasyGuildBlockDB.allowUntil,"Setter error fail closed")
SetAutoDeclineGuildInvites=function(v) if v then set(v) end end
slash("allow 1");check(value==true and not EasyGuildBlockDB.allowUntil,"Unconfirmed setter fail closed")
SetAutoDeclineGuildInvites=nil
local previousLines=lines
slash=load()
check(lines==previousLines+1 and not frame.scripts.OnUpdate,"Missing API announced once")
print("PASS: "..checks.." EasyGuildBlock checks")
