-- Lua 5.1 mock regression: run from the addon root.
local frame = {}
function frame:RegisterEvent(event) self.event=event end
function frame:UnregisterEvent() self.event=nil end
function frame:SetScript(_,fn) self.fn=fn end
CreateFrame=function() return frame end
local value,lines
SetAutoDeclineGuildInvites=function(v) value=v end
assert(loadfile("EasyGuildBlock.lua"))("EasyGuildBlock"); assert(frame.event=="PLAYER_LOGIN"); frame.fn(frame)
assert(value==true and frame.event==nil and frame.fn==nil)
SetAutoDeclineGuildInvites=nil; lines=0
DEFAULT_CHAT_FRAME={AddMessage=function() lines=lines+1 end}
assert(loadfile("EasyGuildBlock.lua"))("EasyGuildBlock"); frame.fn(frame)
assert(lines==1 and frame.event==nil and frame.fn==nil)
print("PASS: guild invite API available and unavailable")
