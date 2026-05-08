local Players = game:GetService("Players")
local MarketplaceService = game:GetService("MarketplaceService")
local VirtualUser = game:GetService("VirtualUser")
local LocalPlayer = Players.LocalPlayer

-- Anti-AFK
LocalPlayer.Idled:Connect(function()
    VirtualUser:CaptureController()
    VirtualUser:ClickButton2(Vector2.new())
end)

-- Gamepass to detect
local GAMEPASS_ID = 5849551 -- replace with actual gamepass ID

-- Names to detect
local watchList = {
    "DapopHolder",
    "Stobric",
    "CulturePoint",
    "iJAI_II",
    "Percival_II",
    "LowkeyFract",
    "ZeroViper_II",
    "bossbro23231",
    "VizralArchive",
    "CorruptEra_II",
    "Cowbiler",
    "The_Faas",
    "Allyn_II",
    "Tilted_wwweej",
    "AudraValkyrie",
    "Machy092013",
    "Ohitsahuman",
    "Myth_Calloway",
    "jay_vul",
    "Archranger9734",
    "CounterrrBalance",
    "Florida_Operativee",
    "The7fm",
    "darealdjikid",
    "Alex34221XD",
    "Dapop_II",
    "IndianCode",
    "a_lyve",
    "dist_ONE",
    "blueeattud",
    "Overseer_II",
    "SyncSonic_II",
    "ScorchedOwnership",
    "Oppressed_II",
    "Toad_II",
    "Rukifere"
}

local function isWatched(name)
    for _, v in ipairs(watchList) do
        if v:lower() == name:lower() then
            return true
        end
    end
    return false
end

local function checkPlayer(player)
    if player == LocalPlayer then
        return
    end

    -- Username detection
    if isWatched(player.Name) then
        LocalPlayer:Kick('Kicked because of "' .. player.Name .. '"')
        return
    end

    -- Gamepass detection
    local success, ownsPass = pcall(function()
        return MarketplaceService:UserOwnsGamePassAsync(player.UserId, GAMEPASS_ID)
    end)

    if success and ownsPass then
        LocalPlayer:Kick('Kicked because "' .. player.Name .. '" owns the gamepass')
    end
end

-- Check current players
for _, player in ipairs(Players:GetPlayers()) do
    checkPlayer(player)
end

-- Detect joins
Players.PlayerAdded:Connect(function(player)
    checkPlayer(player)
end)
