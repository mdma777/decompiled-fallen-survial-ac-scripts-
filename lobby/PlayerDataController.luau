-- Players.Togglewidget0157.PlayerScripts.PlayerDataController
-- Decompiled with Potassium's decompiler.

local Players = game:GetService("Players");
local MarketplaceService = game:GetService("MarketplaceService");
local ReplicatedStorage = game:GetService("ReplicatedStorage");
local LocalPlayer = Players.LocalPlayer;
local InterfaceController = LocalPlayer.PlayerScripts:WaitForChild("InterfaceController");
InterfaceController:WaitForChild("NavBarUIModule"):WaitForChild("InventoryUIModule"):WaitForChild("Update");
local Update = InterfaceController:FindFirstChild("NavBarUIModule"):WaitForChild("ShopUIModule"):WaitForChild("Update");
local Update2 = InterfaceController:FindFirstChild("NavBarUIModule"):WaitForChild("CharacterUIModule"):WaitForChild("Update");
local Shared = ReplicatedStorage:WaitForChild("Modules"):WaitForChild("Shared");
local MarketplaceIds = require(Shared.MarketplaceIds);
require(Shared.NumberUtil);
local Remotes = ReplicatedStorage:WaitForChild("Remotes");
local Fetch = Remotes:WaitForChild("Fetch");
local Update3 = Remotes:WaitForChild("Update");
local SoundService = game:GetService("SoundService");
local Sounds = ReplicatedStorage:WaitForChild("Sounds");
local v1 = true;
shared.FirstServerUpdate = true;
local u2 = nil;
pcall(function() -- Line: 33
    -- upvalues: u2 (ref), MarketplaceService (copy), LocalPlayer (copy), MarketplaceIds (copy)
    u2 = MarketplaceService:UserOwnsGamePassAsync(LocalPlayer.UserId, MarketplaceIds.VIP) or MarketplaceService:UserOwnsGamePassAsync(LocalPlayer.UserId, MarketplaceIds.LegacyVIP);
end);
shared.HasVIP = u2;

local function PlaySound(p3: string, p4: boolean) -- Line: 38
    -- upvalues: Sounds (copy), SoundService (copy)
    local v5 = Sounds[p3];

    if not p4 then
        v5.PlaybackSpeed = (p3 == "Hover" and 0.2 or (p3 == "WheelClick" and 0.35 or 0)) + math.random(95, 105) / 100;
    end;

    SoundService:PlayLocalSound(v5);
end;

Update3.OnClientEvent:Connect(function(p6: string, ...) -- Line: 47
    -- upvalues: Update (copy), Update2 (copy), Sounds (copy), SoundService (copy)
    if not shared.PlayerData then
        return;
    end;

    if p6 == "Bundles" then
        shared.PlayerData.Bundles = ...;
        Update:Fire("Bundles");

        return;
    end;

    if p6 == "Caps" then
        local v7 = ...;

        if not v7 then
            return;
        end;

        shared.PlayerData.BottleCaps = v7;
        Update:Fire("Caps");

        return;
    end;

    if p6 == "DailyInfo" then
        local v8, v9 = ...;
        shared.PlayerData.DailyInfo.DailyStreak = v8;
        shared.PlayerData.DailyInfo.LastDaily = v9;
        Update:Fire("DailyInfo");

        return;
    end;

    if p6 == "Cases" then
        local v10 = ...;

        if not v10 then
            return;
        end;

        shared.PlayerData.Cases = v10;
        Update:Fire("Cases");

        return;
    end;

    if p6 == "Caps7" then
        shared.PlayerData.ShowCaps7 = true;
        Update:Fire("Caps7");

        return;
    end;

    if p6 == "CharacterAppearance" then
        local v11 = ...;

        if not v11 then
            return;
        end;

        shared.PlayerData.CharacterAppearance = v11;
        Update2:Fire();

        return;
    end;

    if p6 ~= "RerollCredits" then
        if p6 == "PlaySound" then
            local v12 = ...;
            local v13 = Sounds[v12];
            v13.PlaybackSpeed = (v12 == "Hover" and 0.2 or (v12 == "WheelClick" and 0.35 or 0)) + math.random(95, 105) / 100;
            SoundService:PlayLocalSound(v13);
        end;

        return;
    end;

    local v14 = ...;

    if type(v14) ~= "number" then
        return;
    end;

    shared.PlayerData.RerollCredits = v14;
    Update2:Fire();
end);

while true do
    local v15, v16 = Fetch:InvokeServer("All");

    if v16 and v1 then
        v1 = false;
        shared.PlayerData = v16;

        if v16.ShowCaps7 then
            Update:Fire("Caps7");
        end;

        local v17 = Fetch:InvokeServer("Medal");
        shared.MedalQuest = v17;
        print(shared.MedalQuest);
    end;

    local v18 = false;

    for _, _ in pairs(v15) do
        shared.FetchedServers = v15;
        v18 = true;
        break;
    end;

    if v18 and shared.FirstServerUpdate then
        shared.FirstServerUpdate = false;
    end;

    if not (shared.FirstServerUpdate or v1) then
        return;
    end;

    task.wait(5);
    local v19 = false;

    for _, _ in pairs(v15) do
        shared.FetchedServers = v15;
        v19 = true;
        break;
    end;

    if v19 and shared.FirstServerUpdate then
        shared.FirstServerUpdate = false;
    end;
end;