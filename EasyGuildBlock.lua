local ADDON_NAME = ... or "EasyGuildBlock"
local frame = CreateFrame("Frame")
local MAX_SECONDS = 60 * 60
local elapsedTotal = 0

local function Database()
    if type(EasyGuildBlockDB) ~= "table" then EasyGuildBlockDB = {} end
    return EasyGuildBlockDB
end

local function output(message)
    if DEFAULT_CHAT_FRAME then
        DEFAULT_CHAT_FRAME:AddMessage(ADDON_NAME .. ": " .. message)
    else
        print(ADDON_NAME .. ": " .. message)
    end
end

local function validTime(value)
    if (not issecretvalue or not issecretvalue(value)) and type(value) == "number"
        and value > 0 and value < math.huge then return value end
end

local function now()
    local getter = GetServerTime or time
    if type(getter) ~= "function" then return nil end
    local ok, value = pcall(getter)
    return ok and validTime(value) or nil
end

local function remaining()
    local finish = validTime(Database().allowUntil)
    local current = now()
    if not finish or not current then return nil end
    local left = finish - current
    -- Expired, corrupt or implausibly future timestamps fail closed.
    if left <= 0 or left > MAX_SECONDS then return nil end
    return left
end

local function setBlocked(value)
    if type(SetAutoDeclineGuildInvites) ~= "function" then
        output("Unable to set guild invite blocking on this client.")
        return false
    end
    local ok = pcall(SetAutoDeclineGuildInvites, value)
    if not ok then
        output("Unable to change guild invite blocking. Check the game setting.")
        return false
    end
    if type(GetAutoDeclineGuildInvites) == "function" then
        local success, actual = pcall(GetAutoDeclineGuildInvites)
        if not success or (issecretvalue and issecretvalue(actual)) or actual ~= value then
            output("Could not confirm guild invite setting. Check the game setting.")
            return false
        end
    end
    return true
end

local function block(announce)
    Database().allowUntil = nil
    elapsedTotal = 0
    frame:SetScript("OnUpdate", nil)
    if setBlocked(true) and announce then
        output("Guild invite blocking restored.")
    end
end

local function watchExpiry()
    elapsedTotal = 0
    frame:SetScript("OnUpdate", function(_, elapsed)
        elapsedTotal = elapsedTotal + elapsed
        if elapsedTotal >= 1 then
            elapsedTotal = 0
            if not remaining() then block(true) end
        end
    end)
end

frame:RegisterEvent("PLAYER_LOGIN")
frame:SetScript("OnEvent", function(self, event)
    if event ~= "PLAYER_LOGIN" then return end
    self:UnregisterEvent("PLAYER_LOGIN")
    self:SetScript("OnEvent", nil)
    if remaining() then
        if setBlocked(false) then watchExpiry() else block(false) end
    else
        block(false)
    end
end)

SLASH_EASYGUILDBLOCK1 = "/easyguildblock"
SLASH_EASYGUILDBLOCK2 = "/egb"
SlashCmdList["EASYGUILDBLOCK"] = function(message)
    local command, argument = (message or ""):lower():match("^%s*(%S*)%s*(.-)%s*$")
    if command == "allow" then
        local minutes = argument == "" and 5 or tonumber(argument)
        if not minutes or minutes < 1 or minutes > 60 or minutes ~= math.floor(minutes) then
            output("Choose 1 to 60 whole minutes, e.g. /egb allow 5.")
            return
        end
        local current = now()
        if not current then
            output("Cannot schedule a reliable expiry; temporary allow was not enabled.")
            return
        end
        if not setBlocked(false) then
            block(false)
            return
        end
        Database().allowUntil = current + minutes * 60
        watchExpiry()
        output("Guild invites allowed for " .. minutes .. " minute(s); blocking will resume automatically.")
    elseif command == "block" then
        block(true)
    elseif command == "" or command == "status" then
        local left = remaining()
        if left then
            output("Temporary invite allowance: " .. math.ceil(left) .. " second(s) remaining.")
        else
            output("Automatic guild invite blocking is configured. /egb allow [minutes] (default 5), /egb block.")
        end
    else
        output("/egb allow [minutes] (default 5), /egb block, /egb status.")
    end
end
