-- Players.Togglewidget0157.PlayerScripts.LoadController
-- Decompiled with Potassium's decompiler.

local Players = game:GetService("Players");
local ReplicatedStorage = game:GetService("ReplicatedStorage");
local MarketplaceService = game:GetService("MarketplaceService");
local LocalPlayer = Players.LocalPlayer;
local ServerController = LocalPlayer.PlayerScripts:WaitForChild("ServerController");
local Client = ReplicatedStorage:WaitForChild("Modules"):WaitForChild("Client");
local SoundModule = require(Client:WaitForChild("SoundModule"));
local PlatformInfo = require(Client:WaitForChild("PlatformInfo"));
local MarketplaceIds = require(ReplicatedStorage.Modules:WaitForChild("Shared"):WaitForChild("MarketplaceIds"));
local Remotes = ReplicatedStorage:WaitForChild("Remotes");
local Connect = Remotes:WaitForChild("Connect");
local TeleportStatus = Remotes:WaitForChild("TeleportStatus");
local _ = shared.UIConstants;
local u1 = false;
local u2 = false;
local u3;

repeat
    task.wait();
    u3 = shared.UIConstants;
until u3 ~= nil;

local string_split_ret = string.split(u3.GUI_LOADING.BG.Background:GetAttribute("Choices"), ",");

local function _() -- Line: 37
    -- upvalues: u3 (ref), string_split_ret (copy)
    u3.GUI_LOADING.BG.Background.Image = string_split_ret[math.random(#string_split_ret)];
end;

local LoadingUI = require(u3.GUI_LOADING:WaitForChild("LoadingUI"));
LoadingUI.Init(u3.GUI_LOADING, {
    Info = "Manual"
});
local u4 = {
    Combat = "ARENA",
    GunGame = "ARENA",
    Build = "ARENA",
    Custom = "ARENA"
};

local function ShowServerInfo() -- Line: 47
    -- upvalues: u3 (ref), LoadingUI (copy), u4 (copy)
    local Attribute = u3.GUI_LOADING:GetAttribute("ServerId");
    local v5 = Attribute and shared.FetchedServers and shared.FetchedServers[Attribute];
    u3.GUI_LOADING.Info.Visible = v5 ~= nil;

    if not v5 then
        return;
    end;

    local v6 = type(v5[6]) == "table" and (v5[6] or {}) or {};
    local v7 = type(v5[13]) == "table" and (v5[13] or {}) or {};
    local v8 = v7.Mode or (v6.ServerType or "Survival");
    local v9 = v7.Max or (v6.Type == 1 and 20 or (v6.Type == 2 and 55 or 70));
    local v10 = v5[4] or 0;
    local v11;

    if v7.Known then
        v11 = `~{v10}/{v9}`;
    elseif v7.Status == "Down" then
        v11 = `0/{v9}`;
    elseif v7.Status == "Stale" then
        v11 = `{v10}?/{v9}`;
    else
        v11 = `{v10}/{v9}`;
    end;

    local v12 = LoadingUI.ServerTags({
        Mode = v8,
        Rate = v6.GatherMult or 1,
        TeamSize = v7.TeamSize or (v6.TeamSize or 0),
        Hours = v5[9] or 0,
        VipOnly = v5[5] == true,
        Platform = v7.Platform
    });
    LoadingUI.ShowServer(u3.GUI_LOADING, {
        Name = v5[1] or "",
        Players = v11,
        Mode = LoadingUI.MODE_NAMES[v8] or string.upper(v8),
        Map = u4[v8] or "PROCEDURAL MAP",
        Tags = v12
    });
end;

u3.GUI_LOADING:GetAttributeChangedSignal("ServerId"):Connect(ShowServerInfo);
u3.GUI_LOADING:GetPropertyChangedSignal("Enabled"):Connect(function() -- Line: 72
    -- upvalues: u3 (ref), string_split_ret (copy), ShowServerInfo (copy)
    if not u3.GUI_LOADING.Enabled then
        return;
    end;

    u3.GUI_LOADING.BG.Background.Image = string_split_ret[math.random(#string_split_ret)];
    u3.GUI_LOADING.Title.Text = "CONNECTING";
    u3.GUI_LOADING.Notice.Text = "";
    ShowServerInfo();
    task.spawn(function() -- Line: 78
        -- upvalues: u3 (ref), ShowServerInfo (ref)
        while u3.GUI_LOADING.Enabled do
            task.wait(1);
            ShowServerInfo();
        end;
    end);
end);
u3.SERVERLIST_SELECTED.Connect.MouseButton1Click:Connect(function() -- Line: 86
    -- upvalues: SoundModule (copy), ServerController (copy), u3 (ref), PlatformInfo (copy), Connect (copy)
    SoundModule.PlaySound("Click");

    if ServerController:GetAttribute("SelectedServer") == nil then
        return;
    end;

    if u3.GUI_LOADING.Enabled then
        return;
    end;

    u3.GUI_LOADING.Load.Text = "Establishing connection..";
    u3.GUI_LOADING.LoadExtra.Text = "";
    u3.GUI_LOADING.LeaveQueue.Visible = false;
    u3.GUI_LOADING:SetAttribute("ServerId", ServerController:GetAttribute("SelectedServer"));
    u3.GUI_LOADING.Enabled = true;
    local v13 = shared.FetchedServers and shared.FetchedServers[ServerController:GetAttribute("SelectedServer")];
    local v14 = type(v13) == "table" and (type(v13[13]) == "table" and v13[13]) or {};
    local v15 = PlatformInfo.JoinProblem(v14.Platform) or Connect:InvokeServer("Connect", ServerController:GetAttribute("SelectedServer"));

    if v15 and type(v15) ~= "string" then
        return;
    end;

    u3.GUI_LOADING.Title.Text = "FAILED";
    u3.GUI_LOADING.Load.Text = "CONNECTION FAILED - " .. (v15 or "NULL EXCEPTION");
    task.wait(3);
    u3.GUI_LOADING.Enabled = false;
end);
local u16 = nil;
TeleportStatus.OnClientEvent:Connect(function(p17, p18, p19, p20) -- Line: 111
    -- upvalues: u3 (ref), u16 (ref), u1 (ref)
    if p18 == "Hide" then
        u3.GUI_LOADING.Enabled = false;

        return;
    end;

    if type(p20) == "string" then
        u3.GUI_LOADING.Notice.Text = p20;
    elseif p18 then
        u3.GUI_LOADING.Notice.Text = "";
    end;

    if p17 then
        u3.GUI_LOADING.Load.Text = (p18 and "CONNECTION FAILED - " or "") .. p17;
    end;

    if p19 == false then
        local v21 = u16 or "";
        u3.GUI_LOADING.LoadExtra.Text = v21;
        u3.GUI_LOADING.LeaveQueue.Visible = v21 ~= "";
    else
        local v22 = p19 or "";
        u3.GUI_LOADING.LoadExtra.Text = v22;
        u3.GUI_LOADING.LeaveQueue.Visible = v22 ~= "";

        if v22 ~= "" then
            u16 = v22;
        end;
    end;

    u3.GUI_LOADING.Title.Text = p18 and "FAILED" or (u3.GUI_LOADING.LeaveQueue.Visible and "IN QUEUE" or "CONNECTING");

    if p18 and not u1 then
        u1 = true;
        task.wait(3);
        u3.GUI_LOADING.Enabled = false;
        u1 = false;
    end;
end);
u3.GUI_LOADING.LeaveQueue.MouseButton1Click:Connect(function() -- Line: 147
    -- upvalues: SoundModule (copy), u2 (ref), Connect (copy)
    SoundModule.PlaySound("Click");

    if u2 then
        return;
    end;

    u2 = true;
    Connect:InvokeServer("LeaveQueue");
    task.wait(1);
    u2 = false;
end);
u3.GUI_LOADING.VIP.Visible = not shared.HasVIP;
u3.GUI_LOADING.VIPLabel.Visible = not shared.HasVIP;

local function PromptVIP() -- Line: 161
    -- upvalues: SoundModule (copy), MarketplaceService (copy), LocalPlayer (copy), MarketplaceIds (copy)
    SoundModule.PlaySound("Click");
    MarketplaceService:PromptGamePassPurchase(LocalPlayer, MarketplaceIds.VIP);
end;

u3.GUI_LOADING.VIP.Activated:Connect(PromptVIP);
u3.GUI_LOADING.VIP.Cost.Shop.Activated:Connect(PromptVIP);
u3.GUI_LOADING.VIP.MouseEnter:Connect(function() -- Line: 167
    -- upvalues: SoundModule (copy)
    SoundModule.PlaySound("Hover");
end);