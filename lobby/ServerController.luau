-- Players.Togglewidget0157.PlayerScripts.ServerController
-- Decompiled with Potassium's decompiler.

local ReplicatedStorage = game:GetService("ReplicatedStorage");
local LocalizationService = game:GetService("LocalizationService");
local LocalPlayer = game:GetService("Players").LocalPlayer;
local Remotes = ReplicatedStorage:WaitForChild("Remotes");
Remotes:WaitForChild("UpdateServers");
local Shared = ReplicatedStorage:WaitForChild("Modules"):WaitForChild("Shared");
local Client = ReplicatedStorage.Modules:WaitForChild("Client");
local SoundModule = require(Client:WaitForChild("SoundModule"));
local RegionModule = require(Shared:WaitForChild("RegionModule"));
local PlatformInfo = require(Client:WaitForChild("PlatformInfo"));
local Color3_new_ret = Color3.new(1, 1, 1);
local Color3_fromRGB_ret = Color3.fromRGB(75, 123, 255);
local Color3_fromRGB_ret2 = Color3.fromRGB(255, 78, 62);

repeat
    task.wait();
until shared.UIConstants ~= nil;

local shared_UIConstants = shared.UIConstants;
local u1 = {};
local u2 = nil;
local u3 = {};
local u4 = nil;
local u5 = false;
shared.FetchedServers = {};
local u6 = {
    Combat = "COMBAT ARENA",
    Build = "CREATIVE",
    Zombie = "ZOMBIE",
    GunGame = "GUN GAME"
};

local function FrameworkOn() -- Line: 45
    -- upvalues: Remotes (copy)
    return Remotes:GetAttribute("ServerFrameworkOn") == true;
end;

local function CalculateTagsRaw(p7: table) -- Line: 49
    -- upvalues: u6 (copy)
    local v8 = p7[6] or {};
    local v9 = p7[13];

    if type(v9) == "table" then
        local v10 = {
            IsOfficial = true,
            IsPVP = true,
            IsModded = (v8.GatherMult or 1) > 1,
            GameMode = u6[v9.Mode] or "SURVIVAL",
            MaxTeam = v9.TeamSize or 0,
            IsRestricted = (p7[9] or 0) > 0 and p7[9] or nil
        };
        local v11;

        if v9.Platform == "Mobile" or v9.Platform == "Console" then
            v11 = v9.Platform or nil;
        else
            v11 = nil;
        end;

        v10.Platform = v11;
        v10.Meta = v9;

        return v10, v9.Max or 70;
    end;

    local v12 = (p7[1] or ""):lower();
    local _ = v8.IsTest == true;
    local v13 = v12:find("gun game");
    local v14 = v12:find("combat");
    local v15 = v12:find("creative build");

    return {
        IsOfficial = true,
        IsPVP = true,
        IsModded = (v8.GatherMult or 1) > 1,
        GameMode = v13 and "GUN GAME" or (v14 and "COMBAT ARENA" or (v15 and "CREATIVE" or "SURVIVAL")),
        MaxTeam = v12:find("duo") and 2 or (v12:find("trio/quad") and 4 or 0),
        IsRestricted = p7[9] > 0 and p7[9] or nil
    }, v8.Type == 1 and 20 or (v8.Type == 2 and 55 or 70);
end;

local u16 = {
    CREATIVE = true,
    ["COMBAT ARENA"] = true,
    ["GUN GAME"] = true
};

local function CalculateTags(p17: table) -- Line: 84
    -- upvalues: CalculateTagsRaw (copy), u16 (copy)
    local v18, v19 = CalculateTagsRaw(p17);
    local IsModded = v18.IsModded;

    if not IsModded then
        if v18.GameMode == "SURVIVAL" then
            IsModded = false;
        else
            IsModded = v18.GameMode ~= "ZOMBIE";
        end;
    end;

    v18.IsModded = IsModded;
    v18.IsPVP = v18.GameMode ~= "CREATIVE";
    v18.HasTeams = not u16[v18.GameMode];

    return v18, v19;
end;

local u20 = {
    Mobile = Color3.fromRGB(28, 150, 138),
    Console = Color3.fromRGB(58, 148, 64)
};

local function Recolour(p21: userdata, p22) -- Line: 94
    -- upvalues: Color3_new_ret (copy)
    local Frame = p21:FindFirstChild("Frame");

    if not Frame then
        return;
    end;

    local Select = Frame:FindFirstChild("Select");

    if Select then
        Select = Select:FindFirstChildOfClass("UIGradient");
    end;

    if Select then
        Select.Color = ColorSequence.new(p22);
    end;

    local v23 = Frame:FindFirstChildOfClass("UIStroke");

    if v23 then
        v23.Color = p22:Lerp(Color3_new_ret, 0.38);
    end;
end;

local function SelectedPlatformTag(p24: string?) -- Line: 103
    -- upvalues: shared_UIConstants (copy), Recolour (copy), u20 (copy)
    local Tags = shared_UIConstants.SERVERLIST_SELECTED.Tags;
    local Platform = Tags:FindFirstChild("Platform");

    if not p24 then
        if Platform then
            Platform.Visible = false;
        end;

        return;
    end;

    if not Platform then
        Platform = Tags.Official:Clone();
        Platform.Name = "Platform";
        Platform.LayoutOrder = -1;
        Platform.Parent = Tags;
    end;

    Recolour(Platform, u20[p24]);
    local TextLabel = Platform:FindFirstChild("TextLabel", true);

    if TextLabel then
        TextLabel.Text = `{string.upper(p24)} ONLY`;
    end;

    Platform.Visible = true;
end;

local function ToggleSelectServer(p25: string, p26: boolean, p27: boolean) -- Line: 122
    -- upvalues: u2 (ref), ToggleSelectServer (copy), Color3_fromRGB_ret (copy), Color3_new_ret (copy), u3 (ref), CalculateTagsRaw (copy), u16 (copy), SelectedPlatformTag (copy), SoundModule (copy)
    local shared_UIConstants2 = shared.UIConstants;

    if not shared_UIConstants2 then
        return;
    end;

    if p25 == nil then
        shared_UIConstants2.SERVERLIST_SELECTED.Visible = false;

        if u2 then
            ToggleSelectServer(u2, false);
        end;

        u2 = nil;
        script:SetAttribute("SelectedServer", u2);

        return;
    end;

    if u2 == p25 and (p26 and not p27) then
        ToggleSelectServer();

        return;
    end;

    if p26 then
        if u2 then
            ToggleSelectServer(u2, false);
        end;

        u2 = p25;
        script:SetAttribute("SelectedServer", u2);
    end;

    local v28 = shared_UIConstants2.SERVERLIST_SCROLLFRAME:FindFirstChild("Server" .. p25);

    if v28 then
        local ServerName = v28.ServerFrame.ServerName;
        v28.ServerFrame.Detail.Frame.UIStroke.Color = p26 and Color3_fromRGB_ret or v28:GetAttribute("DefaultStrokeColor");
        ServerName.TextColor3 = p26 and Color3_fromRGB_ret or Color3_new_ret;
    end;

    shared_UIConstants2.SERVERLIST_SELECTED.Visible = p26;

    for _, v in pairs(u3) do
        v:Disconnect();
    end;

    if not p26 then
        return;
    end;

    local v29 = shared.FetchedServers[u2];

    if not v29 then
        warn("COULDN\'T FETCH SERVER INFO ID: " .. u2);

        return;
    end;

    local v30, v31 = CalculateTagsRaw(v29);
    local IsModded = v30.IsModded;

    if not IsModded then
        if v30.GameMode == "SURVIVAL" then
            IsModded = false;
        else
            IsModded = v30.GameMode ~= "ZOMBIE";
        end;
    end;

    v30.IsModded = IsModded;
    v30.IsPVP = v30.GameMode ~= "CREATIVE";
    v30.HasTeams = not u16[v30.GameMode];
    shared_UIConstants2.SERVERLIST_SELECTED.Tags.Official.Visible = v30.IsOfficial;
    shared_UIConstants2.SERVERLIST_SELECTED.Tags.Community.Visible = not v30.IsOfficial;
    shared_UIConstants2.SERVERLIST_SELECTED.Tags.Modded.Visible = v30.IsModded;
    shared_UIConstants2.SERVERLIST_SELECTED.Tags.Vanilla.Visible = not v30.IsModded;
    shared_UIConstants2.SERVERLIST_SELECTED.Tags.PVP.Visible = v30.IsPVP;
    shared_UIConstants2.SERVERLIST_SELECTED.Tags.VIP.Visible = v29[5];
    shared_UIConstants2.SERVERLIST_SELECTED.Tags.Official.LayoutOrder = -2;
    shared_UIConstants2.SERVERLIST_SELECTED.Tags.Community.LayoutOrder = -2;
    SelectedPlatformTag(v30.Platform);
    shared_UIConstants2.SERVERLIST_SELECTED.Title.Text = v29[1];
    shared_UIConstants2.SERVERLIST_SELECTED.Desc.Text = v29[2];
    shared_UIConstants2.SERVERLIST_SELECTED.PlayerCount.Text = v29[4] .. "/" .. v31;

    if v30.Meta then
        local v32 = {};

        if v30.Meta.Known then
            local v33 = v30.Meta.Known < 1 and "Player count from just now" or `Player count from {v30.Meta.Known} min ago`;
            table.insert(v32, v33);
        elseif v30.Meta.Status == "Stale" then
            table.insert(v32, "Player count updating...");
        end;

        if (v30.Meta.Queue or 0) > 0 then
            local v34 = `{v30.Meta.Queue} in queue`;
            table.insert(v32, v34);
        end;

        if v30.Meta.Schedule then
            table.insert(v32, v30.Meta.Schedule);
        end;

        if v30.Meta.Testers then
            table.insert(v32, "Testers only");
        end;

        if #v32 > 0 then
            shared_UIConstants2.SERVERLIST_SELECTED.Desc.Text = v29[2] .. "\n\n" .. table.concat(v32, " - ");
        end;
    end;

    u3 = {};
    table.insert(u3, shared_UIConstants2.SERVERLIST_SELECTED.Connect.MouseButton1Click:Connect(function() -- Line: 190
        -- upvalues: SoundModule (ref), shared_UIConstants2 (copy), Color3_fromRGB_ret (ref)
        SoundModule.PlaySound("Click");
        shared_UIConstants2.SERVERLIST_SELECTED.Connect.Detail.Frame.UIStroke.Color = Color3_fromRGB_ret;
        shared_UIConstants2.SERVERLIST_SELECTED.Connect.Detail.Frame.TextLabel.TextColor3 = Color3_fromRGB_ret;
    end));
    table.insert(u3, shared_UIConstants2.SERVERLIST_SELECTED.Connect.MouseEnter:Connect(function() -- Line: 196
        -- upvalues: SoundModule (ref), shared_UIConstants2 (copy), Color3_new_ret (ref)
        SoundModule.PlaySound("Hover");
        shared_UIConstants2.SERVERLIST_SELECTED.Connect.Detail.Frame.UIStroke.Color = Color3_new_ret;
    end));
    table.insert(u3, shared_UIConstants2.SERVERLIST_SELECTED.Connect.MouseLeave:Connect(function() -- Line: 200
        -- upvalues: shared_UIConstants2 (copy)
        shared_UIConstants2.SERVERLIST_SELECTED.Connect.Detail.Frame.UIStroke.Color = shared_UIConstants2.SERVERLIST_SELECTED.Connect:GetAttribute("DefaultStrokeColor");
    end));
end;

local function ToggleServerFrameHover(p35: userdata, p36: boolean) -- Line: 205
    -- upvalues: u2 (ref), Color3_fromRGB_ret2 (copy), Color3_new_ret (copy)
    if p35.Name:gsub("Server", "") == u2 then
        return;
    end;

    if p35:GetAttribute("IsVIP") and not shared.HasVIP then
        p35.ServerFrame.Detail.Frame.UIStroke.Color = Color3_fromRGB_ret2;

        return;
    end;

    p35.ServerFrame.Detail.Frame.UIStroke.Color = p36 and Color3_new_ret or p35:GetAttribute("DefaultStrokeColor");
end;

local function ExtraBox(p37: userdata) -- Line: 218
    local Parent = p37.Parent;
    local ExtraTags = Parent:FindFirstChild("ExtraTags");

    if ExtraTags then
        return ExtraTags;
    end;

    local Frame = Instance.new("Frame");
    Frame.Name = "ExtraTags";
    Frame.BackgroundTransparency = 1;
    Frame.AnchorPoint = Vector2.new(1, 0.5);
    Frame.Position = UDim2.new(0.985, 0, p37.Position.Y.Scale, 0);
    Frame.Size = UDim2.new(0.36, 0, p37.Size.Y.Scale, 0);
    local v38 = p37:FindFirstChildOfClass("UIListLayout"):Clone();
    v38.HorizontalAlignment = Enum.HorizontalAlignment.Right;
    v38.SortOrder = Enum.SortOrder.LayoutOrder;
    v38.Padding = UDim.new(v38.Padding.Scale * p37.Size.X.Scale / 0.36, 0);
    v38.Parent = Frame;
    Frame.Parent = Parent;

    return Frame;
end;

local u39 = {
    Branch = 1,
    Schedule = 2,
    Queue = 3
};
local Color3_fromRGB_ret3 = Color3.fromRGB(46, 112, 168);
local Color3_fromRGB_ret4 = Color3.fromRGB(88, 146, 196);

local function OfficialTag(p40: userdata) -- Line: 240
    -- upvalues: Color3_fromRGB_ret3 (copy), Color3_fromRGB_ret4 (copy)
    local Official = p40:FindFirstChild("Official");

    if Official then
        return Official;
    end;

    local v41 = p40.Vanilla:Clone();
    v41.Name = "Official";
    v41.LayoutOrder = -1;
    v41.Frame.TextLabel.Text = "OFFICIAL";
    local shared_UIConstants2 = shared.UIConstants;

    if shared_UIConstants2 then
        shared_UIConstants2 = shared_UIConstants2.SERVERLIST_SELECTED.Tags.Official:FindFirstChild("Frame");
    end;

    if shared_UIConstants2 then
        local Frame = v41.Frame;
        local BackgroundTransparency = shared_UIConstants2.BackgroundTransparency;
        v41.Frame.BackgroundColor3 = shared_UIConstants2.BackgroundColor3;
        Frame.BackgroundTransparency = BackgroundTransparency;
        local v42 = v41.Frame:FindFirstChildOfClass("UIStroke");
        local v43 = shared_UIConstants2:FindFirstChildOfClass("UIStroke");

        if v42 and v43 then
            v42.Color = v43.Color;
        end;

        local v44 = v41.Frame:FindFirstChildOfClass("UIGradient");
        local v45 = shared_UIConstants2:FindFirstChildOfClass("UIGradient");

        if v44 and v45 then
            v44:Destroy();
            v45:Clone().Parent = v41.Frame;
        end;

        local Select = v41.Frame:FindFirstChild("Select");
        local Select2 = shared_UIConstants2:FindFirstChild("Select");
        local v46;

        if Select then
            v46 = Select:FindFirstChildOfClass("UIGradient");
        else
            v46 = Select;
        end;

        if Select2 then
            Select2 = Select2:FindFirstChildOfClass("UIGradient");
        end;

        if v46 and Select2 then
            v46:Destroy();
            Select2:Clone().Parent = Select;
        end;
    end;

    local Select = v41.Frame:FindFirstChild("Select");

    if Select then
        Select = Select:FindFirstChildOfClass("UIGradient");
    end;

    if Select then
        Select.Color = ColorSequence.new(Color3_fromRGB_ret3);
    end;

    local v47 = v41.Frame:FindFirstChildOfClass("UIStroke");

    if v47 then
        v47.Color = Color3_fromRGB_ret4;
    end;

    v41.Parent = p40;

    return v41;
end;

local function FitTags(p48: userdata) -- Line: 279
    local v49 = p48:FindFirstChildOfClass("UIListLayout");
    local v50 = not v49 and 0 or v49.Padding.Scale;
    local v51 = {};
    local v52 = 0;

    for _, child in p48:GetChildren() do
        if child:IsA("GuiObject") then
            if child:GetAttribute("BaseWidth") == nil then
                child:SetAttribute("BaseWidth", child.Size.X.Scale);
            end;

            if child.Visible then
                table.insert(v51, child);
                v52 = v52 + child:GetAttribute("BaseWidth");
            end;
        end;
    end;

    local v53 = v50 * math.max(#v51 - 1, 0);
    local v54 = (v52 + v53 <= 1 or v52 <= 0) and 1 or math.max(1 - v53, 0) / v52;

    for _, v in v51 do
        v.Size = UDim2.new(v:GetAttribute("BaseWidth") * v54, 0, v.Size.Y.Scale, v.Size.Y.Offset);
    end;
end;

local function SelectedPlatform() -- Line: 298
    local Attribute = script:GetAttribute("SelectedPlatform");

    if Attribute == "Mobile" or Attribute == "Console" then
        return Attribute;
    end;

    return nil;
end;

local function RowPlatformTag(p55: userdata, p56: string?) -- Line: 305
    -- upvalues: OfficialTag (copy), Recolour (copy), u20 (copy)
    local Platform = p55:FindFirstChild("Platform");
    local v57;

    if p56 == nil then
        v57 = false;
    else
        local Attribute = script:GetAttribute("SelectedPlatform");

        if Attribute ~= "Mobile" and Attribute ~= "Console" then
            Attribute = nil;
        end;

        v57 = Attribute ~= p56;
    end;

    if not v57 then
        if Platform then
            Platform.Visible = false;
        end;

        return;
    end;

    if not Platform then
        Platform = OfficialTag(p55):Clone();
        Platform.Name = "Platform";
        Platform.LayoutOrder = 0;
        Platform.Size = UDim2.new(0.31, 0, Platform.Size.Y.Scale, Platform.Size.Y.Offset);
        Platform:SetAttribute("BaseWidth", 0.31);
        Platform.Parent = p55;
    end;

    Recolour(Platform, u20[p56]);
    Platform.Frame.TextLabel.Text = `{string.upper(p56)} ONLY`;
    Platform.Visible = true;
end;

local function ExtraTag(p58: userdata, p59: string, p60: string?) -- Line: 324
    -- upvalues: ExtraBox (copy), u39 (copy)
    local v61 = ExtraBox(p58);
    local v62 = v61:FindFirstChild(p59);

    if not p60 then
        if v62 then
            v62.Visible = false;
        end;

        return;
    end;

    if not v62 then
        local GameMode = p58.GameMode;
        v62 = GameMode:Clone();
        v62.Name = p59;
        v62.LayoutOrder = u39[p59] or 99;
        v62.Size = UDim2.new(GameMode.Size.X.Scale * p58.Size.X.Scale / 0.36, 0, GameMode.Size.Y.Scale, 0);
        v62.Parent = v61;
    end;

    v62.Frame.TextLabel.Text = p60;
    v62.Visible = true;
end;

local function UpdateServerList() -- Line: 343
    -- upvalues: CalculateTagsRaw (copy), u16 (copy), OfficialTag (copy), RowPlatformTag (copy), FitTags (copy), ExtraTag (copy), u2 (ref), ToggleSelectServer (copy)
    local shared_UIConstants2 = shared.UIConstants;

    if not shared_UIConstants2 then
        return;
    end;

    for _, child in pairs(shared_UIConstants2.SERVERLIST_SCROLLFRAME:GetChildren()) do
        if child:IsA("TextButton") and not child.Name:find("Template") then
            local v63 = child.Name:gsub("Server", "");
            local v64 = shared.FetchedServers[v63];

            if type(v64) == "table" then
                local v65, v66 = CalculateTagsRaw(v64);
                local IsModded = v65.IsModded;

                if not IsModded then
                    if v65.GameMode == "SURVIVAL" then
                        IsModded = false;
                    else
                        IsModded = v65.GameMode ~= "ZOMBIE";
                    end;
                end;

                v65.IsModded = IsModded;
                v65.IsPVP = v65.GameMode ~= "CREATIVE";
                v65.HasTeams = not u16[v65.GameMode];
                local v67 = v64[5];
                local v68 = v64[1];
                child.ServerFrame.ServerName.RichText = v67;
                local ServerName = child.ServerFrame.ServerName;

                if v67 then
                    v68 = "<font color=\"rgb(229,195,0)\">[VIP ONLY]</font>" .. v68:sub(6) or v68;
                end;

                ServerName.Text = v68;
                child.ServerFrame.PlayerCount.Text = `{v64[4]}/{v66}`;
                local Meta = v65.Meta;

                if Meta then
                    local PlayerCount = child.ServerFrame.PlayerCount;
                    local v69;

                    if Meta.Known then
                        v69 = `~{v64[4]}/{v66}`;
                    elseif Meta.Status == "Stale" then
                        v69 = `{v64[4]}?/{v66}`;
                    elseif Meta.Status == "Down" then
                        v69 = `0/{v66}`;
                    else
                        v69 = `{v64[4]}/{v66}`;
                    end;

                    PlayerCount.Text = v69;
                    child.ServerFrame.PlayerCount.TextTransparency = Meta.Status == "Stale" and 0.45 or 0;
                end;

                child.ServerFrame.Region.Text = v64[12] or v64[3];
                child.ServerFrame.DebugServerId.Text = `{v63}`;
                local Tags = child.ServerFrame.Tags;
                local Attribute = script:GetAttribute("SelectedCategory");
                Tags.Vanilla.Visible = not v65.IsModded and Attribute ~= "Vanilla";
                Tags.Modded.Visible = v65.IsModded and Attribute ~= "Modded";
                Tags.GatherRate.Visible = v65.GameMode == "SURVIVAL";
                Tags.GatherRate.Frame.TextLabel.Text = (typeof(v64[6] == "table") and v64[6].GatherMult ~= nil and (v64[6].GatherMult or 1) or 1) .. "X";
                Tags.TeamSize.Visible = v65.HasTeams or v65.IsRestricted;
                Tags.TeamSize.Frame.TextLabel.Text = v65.IsRestricted and "HOUR LIMIT : " .. v65.IsRestricted or (v65.MaxTeam > 0 and ("MAX TEAM : " .. v65.MaxTeam or "NO TEAM LIMIT") or "NO TEAM LIMIT");
                Tags.GameMode.Frame.TextLabel.Text = v65.GameMode;
                Tags.VIP.Visible = v64[5];
                Tags.PVP.Visible = v65.IsPVP;
                OfficialTag(Tags).Visible = v65.IsOfficial;
                RowPlatformTag(Tags, v65.Platform);
                FitTags(Tags);

                if Meta then
                    local v70;

                    if (Meta.Queue or 0) > 0 then
                        v70 = `QUEUE : {Meta.Queue}`;
                    else
                        v70 = nil;
                    end;

                    ExtraTag(Tags, "Queue", v70);
                    local v71;

                    if Meta.Schedule then
                        v71 = Meta.Schedule:upper();
                    else
                        v71 = nil;
                    end;

                    ExtraTag(Tags, "Schedule", v71);
                    local v72;

                    if Meta.Branch then
                        v72 = Meta.Branch:upper() .. (Meta.Testers and " - TESTERS" or "");
                    else
                        v72 = nil;
                    end;

                    ExtraTag(Tags, "Branch", v72);
                end;

                if v63 == u2 and v63 ~= nil then
                    ToggleSelectServer(v63, true, true);
                end;
            else
                warn("UPDATED SERVER FRAME MISSING SERVER INFO ID : " .. v63);
            end;
        end;
    end;
end;

local function RefreshServerList(u73: boolean) -- Line: 399
    -- upvalues: u4 (ref), u2 (ref), u1 (ref), CalculateTagsRaw (copy), u16 (copy), SoundModule (copy), ToggleSelectServer (copy), ToggleServerFrameHover (copy), UpdateServerList (copy)
    if u4 then
        task.cancel(u4);
    end;

    if not shared.FetchedServers then
        return;
    end;

    u4 = task.defer(function() -- Line: 404
        -- upvalues: u2 (ref), u73 (copy), u1 (ref), CalculateTagsRaw (ref), u16 (ref), SoundModule (ref), ToggleSelectServer (ref), ToggleServerFrameHover (ref), UpdateServerList (ref)
        local shared_UIConstants2 = shared.UIConstants;

        if not shared_UIConstants2 then
            return;
        end;

        local v74 = u2;
        local v75;

        if u73 then
            v75 = shared_UIConstants2.SERVERLIST_SCROLLFRAME.CanvasPosition or nil;
        else
            v75 = nil;
        end;

        for _, v in pairs(u1) do
            if v then
                v:Disconnect();
            end;
        end;

        u1 = {};

        for _, child in pairs(shared_UIConstants2.SERVERLIST_SCROLLFRAME:GetChildren()) do
            if child:IsA("TextButton") and not child.Name:find("Template") then
                child:Destroy();
            end;
        end;

        local v76 = {};
        local v77 = {};

        for i, v in pairs(shared.FetchedServers) do
            if type(v) == "table" then
                local v78, v79 = CalculateTagsRaw(v);
                local IsModded = v78.IsModded;

                if not IsModded then
                    if v78.GameMode == "SURVIVAL" then
                        IsModded = false;
                    else
                        IsModded = v78.GameMode ~= "ZOMBIE";
                    end;
                end;

                v78.IsModded = IsModded;
                v78.IsPVP = v78.GameMode ~= "CREATIVE";
                v78.HasTeams = not u16[v78.GameMode];
                local v80;

                if type(v[13]) == "table" then
                    v80 = v[13].Branch ~= nil;
                else
                    v80 = false;
                end;

                if not (v[3] ~= script:GetAttribute("SelectedRegion") and not v80 or (table.find(v76, i) or not v) or ((v[6] or {}).ServerType == "GunGame" or script:GetAttribute("HideFull") and v79 <= v[4] or script:GetAttribute("HideEmpty") and v[4] <= 0)) then
                    local Platform = v78.Platform;
                    local Attribute = script:GetAttribute("SelectedPlatform");

                    if Attribute ~= "Mobile" and Attribute ~= "Console" then
                        Attribute = nil;
                    end;

                    if Platform == Attribute or v80 then
                        local Attribute2 = script:GetAttribute("SelectedCategory");

                        if Attribute2 == "Vanilla" then
                            if v78.IsModded and not v80 then
                                table.insert(v77, i);
                            else
                                table.insert(v76, i);
                            end;
                        elseif Attribute2 == "Modded" then
                            if v78.IsModded or v80 then
                                table.insert(v76, i);
                            else
                                table.insert(v77, i);
                            end;
                        elseif Attribute2 ~= "Community" then
                            if Attribute2 ~= "History" then
                                if Attribute2 ~= "Friends" then
                                    if Attribute2 ~= "Favorited" then
                                        if Attribute2 ~= "Trading" then
                                            table.insert(v76, i);
                                        end;
                                    end;
                                end;
                            end;
                        end;
                    end;
                end;
            end;
        end;

        shared_UIConstants2.SERVERLIST_SCROLLFRAME.CanvasSize = UDim2.new(0, 0, 1, 0);
        shared_UIConstants2.SERVERLIST_SCROLLFRAME.Template.Visible = true;
        local AbsoluteSize = shared_UIConstants2.SERVERLIST_SCROLLFRAME.Template.AbsoluteSize;
        shared_UIConstants2.SERVERLIST_SCROLLFRAME.Template.Visible = false;
        local UIListLayout = shared_UIConstants2.SERVERLIST_SCROLLFRAME:FindFirstChild("UIListLayout");

        if #v77 > 0 and #v76 + #v77 <= 8 then
            table.move(v77, 1, #v77, #v76 + 1, v76);
        end;

        shared_UIConstants2.SERVERLIST_SCROLLFRAME.Fetching.Visible = #v76 <= 0;
        table.sort(v76, function(p81, p82) -- Line: 463
            local v83 = shared.FetchedServers[p81];
            local v84 = shared.FetchedServers[p82];
            local v85 = v83[13];
            local v86 = v84[13];

            if type(v85) == "table" and type(v86) == "table" then
                return (v85.Order or 0) < (v86.Order or 0);
            end;

            local v87;

            if v83[6].IsTest == true then
                v87 = true;
            elseif tonumber(p81) < tonumber(p82) then
                v87 = v84[6].IsTest ~= true;
            else
                v87 = false;
            end;

            return v87;
        end);
        UDim2.new(0, UIListLayout.AbsoluteContentSize.X, 0, UIListLayout.AbsoluteContentSize.Y);

        for _, v in pairs(v76) do
            local u88 = shared_UIConstants2.SERVERLIST_SCROLLFRAME:FindFirstChild(shared.FetchedServers[v][5] and "TemplateVIP" or "Template"):Clone();
            u88.Name = "Server" .. v;
            u88.Parent = shared_UIConstants2.SERVERLIST_SCROLLFRAME;
            u88.Visible = true;
            u88.Size = UDim2.new(0, AbsoluteSize.X, 0, AbsoluteSize.Y);
            table.insert(u1, u88.MouseButton1Click:Connect(function() -- Line: 481
                -- upvalues: SoundModule (ref), u88 (copy), ToggleSelectServer (ref), v (copy)
                SoundModule.PlaySound("Click");

                if u88:GetAttribute("IsVIP") and not shared.HasVIP then
                    return;
                end;

                ToggleSelectServer(v, true);
            end));
            table.insert(u1, u88.MouseEnter:Connect(function() -- Line: 486
                -- upvalues: SoundModule (ref), ToggleServerFrameHover (ref), u88 (copy)
                SoundModule.PlaySound("Hover");
                ToggleServerFrameHover(u88, true);
            end));
            table.insert(u1, u88.MouseLeave:Connect(function() -- Line: 490
                -- upvalues: ToggleServerFrameHover (ref), u88 (copy)
                ToggleServerFrameHover(u88, false);
            end));
        end;

        shared_UIConstants2.SERVERLIST_SCROLLFRAME.CanvasSize = UDim2.new(0, 0, 0, UIListLayout.AbsoluteContentSize.Y + UIListLayout.Padding.Offset);

        if v75 then
            shared_UIConstants2.SERVERLIST_SCROLLFRAME.CanvasPosition = v75;
        end;

        UpdateServerList();
        u2 = nil;
        ToggleSelectServer(v74, true);
    end);
end;

Remotes:WaitForChild("UpdateServers").OnClientEvent:Connect(function(p89, ...) -- Line: 508
    -- upvalues: u5 (ref), u4 (ref), u2 (ref), u1 (ref), CalculateTagsRaw (copy), u16 (copy), SoundModule (copy), ToggleSelectServer (copy), ToggleServerFrameHover (copy), UpdateServerList (copy)
    if p89 ~= "All" then
        if p89 == "Update" then
            local v90 = false;

            for i, v in pairs((...)) do
                if v then
                    local v91;

                    if type(i) == "number" then
                        v91 = tostring(i);
                    else
                        v91 = i;
                    end;

                    local v92 = shared.FetchedServers[v91];
                    shared.FetchedServers[v91] = v;
                    print("update", v91, v, v92);

                    if v92 == nil then
                        v90 = true;
                    elseif v92 and not v or v and not v92 then
                        v90 = v91;
                    end;
                end;
            end;

            if v90 then
                print("DID REFRESH", v90);

                if u4 then
                    task.cancel(u4);
                end;

                if not shared.FetchedServers then
                    return;
                end;

                local u93 = true;
                u4 = task.defer(function() -- Line: 404
                    -- upvalues: u2 (ref), u93 (copy), u1 (ref), CalculateTagsRaw (ref), u16 (ref), SoundModule (ref), ToggleSelectServer (ref), ToggleServerFrameHover (ref), UpdateServerList (ref)
                    local shared_UIConstants2 = shared.UIConstants;

                    if not shared_UIConstants2 then
                        return;
                    end;

                    local v94 = u2;
                    local v95;

                    if u93 then
                        v95 = shared_UIConstants2.SERVERLIST_SCROLLFRAME.CanvasPosition or nil;
                    else
                        v95 = nil;
                    end;

                    for _, v in pairs(u1) do
                        if v then
                            v:Disconnect();
                        end;
                    end;

                    u1 = {};

                    for _, child in pairs(shared_UIConstants2.SERVERLIST_SCROLLFRAME:GetChildren()) do
                        if child:IsA("TextButton") and not child.Name:find("Template") then
                            child:Destroy();
                        end;
                    end;

                    local v96 = {};
                    local v97 = {};

                    for i, v in pairs(shared.FetchedServers) do
                        if type(v) == "table" then
                            local v98, v99 = CalculateTagsRaw(v);
                            local IsModded = v98.IsModded;

                            if not IsModded then
                                if v98.GameMode == "SURVIVAL" then
                                    IsModded = false;
                                else
                                    IsModded = v98.GameMode ~= "ZOMBIE";
                                end;
                            end;

                            v98.IsModded = IsModded;
                            v98.IsPVP = v98.GameMode ~= "CREATIVE";
                            v98.HasTeams = not u16[v98.GameMode];
                            local v100;

                            if type(v[13]) == "table" then
                                v100 = v[13].Branch ~= nil;
                            else
                                v100 = false;
                            end;

                            if not (v[3] ~= script:GetAttribute("SelectedRegion") and not v100 or (table.find(v96, i) or not v) or ((v[6] or {}).ServerType == "GunGame" or script:GetAttribute("HideFull") and v99 <= v[4] or script:GetAttribute("HideEmpty") and v[4] <= 0)) then
                                local Platform = v98.Platform;
                                local Attribute = script:GetAttribute("SelectedPlatform");

                                if Attribute ~= "Mobile" and Attribute ~= "Console" then
                                    Attribute = nil;
                                end;

                                if Platform == Attribute or v100 then
                                    local Attribute2 = script:GetAttribute("SelectedCategory");

                                    if Attribute2 == "Vanilla" then
                                        if v98.IsModded and not v100 then
                                            table.insert(v97, i);
                                        else
                                            table.insert(v96, i);
                                        end;
                                    elseif Attribute2 == "Modded" then
                                        if v98.IsModded or v100 then
                                            table.insert(v96, i);
                                        else
                                            table.insert(v97, i);
                                        end;
                                    elseif Attribute2 ~= "Community" then
                                        if Attribute2 ~= "History" then
                                            if Attribute2 ~= "Friends" then
                                                if Attribute2 ~= "Favorited" then
                                                    if Attribute2 ~= "Trading" then
                                                        table.insert(v96, i);
                                                    end;
                                                end;
                                            end;
                                        end;
                                    end;
                                end;
                            end;
                        end;
                    end;

                    shared_UIConstants2.SERVERLIST_SCROLLFRAME.CanvasSize = UDim2.new(0, 0, 1, 0);
                    shared_UIConstants2.SERVERLIST_SCROLLFRAME.Template.Visible = true;
                    local AbsoluteSize = shared_UIConstants2.SERVERLIST_SCROLLFRAME.Template.AbsoluteSize;
                    shared_UIConstants2.SERVERLIST_SCROLLFRAME.Template.Visible = false;
                    local UIListLayout = shared_UIConstants2.SERVERLIST_SCROLLFRAME:FindFirstChild("UIListLayout");

                    if #v97 > 0 and #v96 + #v97 <= 8 then
                        table.move(v97, 1, #v97, #v96 + 1, v96);
                    end;

                    shared_UIConstants2.SERVERLIST_SCROLLFRAME.Fetching.Visible = #v96 <= 0;
                    table.sort(v96, function(p101, p102) -- Line: 463
                        local v103 = shared.FetchedServers[p101];
                        local v104 = shared.FetchedServers[p102];
                        local v105 = v103[13];
                        local v106 = v104[13];

                        if type(v105) == "table" and type(v106) == "table" then
                            return (v105.Order or 0) < (v106.Order or 0);
                        end;

                        local v107;

                        if v103[6].IsTest == true then
                            v107 = true;
                        elseif tonumber(p101) < tonumber(p102) then
                            v107 = v104[6].IsTest ~= true;
                        else
                            v107 = false;
                        end;

                        return v107;
                    end);
                    UDim2.new(0, UIListLayout.AbsoluteContentSize.X, 0, UIListLayout.AbsoluteContentSize.Y);

                    for _, v in pairs(v96) do
                        local u108 = shared_UIConstants2.SERVERLIST_SCROLLFRAME:FindFirstChild(shared.FetchedServers[v][5] and "TemplateVIP" or "Template"):Clone();
                        u108.Name = "Server" .. v;
                        u108.Parent = shared_UIConstants2.SERVERLIST_SCROLLFRAME;
                        u108.Visible = true;
                        u108.Size = UDim2.new(0, AbsoluteSize.X, 0, AbsoluteSize.Y);
                        table.insert(u1, u108.MouseButton1Click:Connect(function() -- Line: 481
                            -- upvalues: SoundModule (ref), u108 (copy), ToggleSelectServer (ref), v (copy)
                            SoundModule.PlaySound("Click");

                            if u108:GetAttribute("IsVIP") and not shared.HasVIP then
                                return;
                            end;

                            ToggleSelectServer(v, true);
                        end));
                        table.insert(u1, u108.MouseEnter:Connect(function() -- Line: 486
                            -- upvalues: SoundModule (ref), ToggleServerFrameHover (ref), u108 (copy)
                            SoundModule.PlaySound("Hover");
                            ToggleServerFrameHover(u108, true);
                        end));
                        table.insert(u1, u108.MouseLeave:Connect(function() -- Line: 490
                            -- upvalues: ToggleServerFrameHover (ref), u108 (copy)
                            ToggleServerFrameHover(u108, false);
                        end));
                    end;

                    shared_UIConstants2.SERVERLIST_SCROLLFRAME.CanvasSize = UDim2.new(0, 0, 0, UIListLayout.AbsoluteContentSize.Y + UIListLayout.Padding.Offset);

                    if v95 then
                        shared_UIConstants2.SERVERLIST_SCROLLFRAME.CanvasPosition = v95;
                    end;

                    UpdateServerList();
                    u2 = nil;
                    ToggleSelectServer(v94, true);
                end);

                return;
            end;

            UpdateServerList();
        end;

        return;
    end;

    print("REFRESH REQUESTED");
    shared.FetchedServers = ...;
    u5 = true;

    if u4 then
        task.cancel(u4);
    end;

    if not shared.FetchedServers then
        return;
    end;

    local u109 = true;
    u4 = task.defer(function() -- Line: 404
        -- upvalues: u2 (ref), u109 (copy), u1 (ref), CalculateTagsRaw (ref), u16 (ref), SoundModule (ref), ToggleSelectServer (ref), ToggleServerFrameHover (ref), UpdateServerList (ref)
        local shared_UIConstants2 = shared.UIConstants;

        if not shared_UIConstants2 then
            return;
        end;

        local v110 = u2;
        local v111;

        if u109 then
            v111 = shared_UIConstants2.SERVERLIST_SCROLLFRAME.CanvasPosition or nil;
        else
            v111 = nil;
        end;

        for _, v in pairs(u1) do
            if v then
                v:Disconnect();
            end;
        end;

        u1 = {};

        for _, child in pairs(shared_UIConstants2.SERVERLIST_SCROLLFRAME:GetChildren()) do
            if child:IsA("TextButton") and not child.Name:find("Template") then
                child:Destroy();
            end;
        end;

        local v112 = {};
        local v113 = {};

        for i, v in pairs(shared.FetchedServers) do
            if type(v) == "table" then
                local v114, v115 = CalculateTagsRaw(v);
                local IsModded = v114.IsModded;

                if not IsModded then
                    if v114.GameMode == "SURVIVAL" then
                        IsModded = false;
                    else
                        IsModded = v114.GameMode ~= "ZOMBIE";
                    end;
                end;

                v114.IsModded = IsModded;
                v114.IsPVP = v114.GameMode ~= "CREATIVE";
                v114.HasTeams = not u16[v114.GameMode];
                local v116;

                if type(v[13]) == "table" then
                    v116 = v[13].Branch ~= nil;
                else
                    v116 = false;
                end;

                if not (v[3] ~= script:GetAttribute("SelectedRegion") and not v116 or (table.find(v112, i) or not v) or ((v[6] or {}).ServerType == "GunGame" or script:GetAttribute("HideFull") and v115 <= v[4] or script:GetAttribute("HideEmpty") and v[4] <= 0)) then
                    local Platform = v114.Platform;
                    local Attribute = script:GetAttribute("SelectedPlatform");

                    if Attribute ~= "Mobile" and Attribute ~= "Console" then
                        Attribute = nil;
                    end;

                    if Platform == Attribute or v116 then
                        local Attribute2 = script:GetAttribute("SelectedCategory");

                        if Attribute2 == "Vanilla" then
                            if v114.IsModded and not v116 then
                                table.insert(v113, i);
                            else
                                table.insert(v112, i);
                            end;
                        elseif Attribute2 == "Modded" then
                            if v114.IsModded or v116 then
                                table.insert(v112, i);
                            else
                                table.insert(v113, i);
                            end;
                        elseif Attribute2 ~= "Community" then
                            if Attribute2 ~= "History" then
                                if Attribute2 ~= "Friends" then
                                    if Attribute2 ~= "Favorited" then
                                        if Attribute2 ~= "Trading" then
                                            table.insert(v112, i);
                                        end;
                                    end;
                                end;
                            end;
                        end;
                    end;
                end;
            end;
        end;

        shared_UIConstants2.SERVERLIST_SCROLLFRAME.CanvasSize = UDim2.new(0, 0, 1, 0);
        shared_UIConstants2.SERVERLIST_SCROLLFRAME.Template.Visible = true;
        local AbsoluteSize = shared_UIConstants2.SERVERLIST_SCROLLFRAME.Template.AbsoluteSize;
        shared_UIConstants2.SERVERLIST_SCROLLFRAME.Template.Visible = false;
        local UIListLayout = shared_UIConstants2.SERVERLIST_SCROLLFRAME:FindFirstChild("UIListLayout");

        if #v113 > 0 and #v112 + #v113 <= 8 then
            table.move(v113, 1, #v113, #v112 + 1, v112);
        end;

        shared_UIConstants2.SERVERLIST_SCROLLFRAME.Fetching.Visible = #v112 <= 0;
        table.sort(v112, function(p117, p118) -- Line: 463
            local v119 = shared.FetchedServers[p117];
            local v120 = shared.FetchedServers[p118];
            local v121 = v119[13];
            local v122 = v120[13];

            if type(v121) == "table" and type(v122) == "table" then
                return (v121.Order or 0) < (v122.Order or 0);
            end;

            local v123;

            if v119[6].IsTest == true then
                v123 = true;
            elseif tonumber(p117) < tonumber(p118) then
                v123 = v120[6].IsTest ~= true;
            else
                v123 = false;
            end;

            return v123;
        end);
        UDim2.new(0, UIListLayout.AbsoluteContentSize.X, 0, UIListLayout.AbsoluteContentSize.Y);

        for _, v in pairs(v112) do
            local u124 = shared_UIConstants2.SERVERLIST_SCROLLFRAME:FindFirstChild(shared.FetchedServers[v][5] and "TemplateVIP" or "Template"):Clone();
            u124.Name = "Server" .. v;
            u124.Parent = shared_UIConstants2.SERVERLIST_SCROLLFRAME;
            u124.Visible = true;
            u124.Size = UDim2.new(0, AbsoluteSize.X, 0, AbsoluteSize.Y);
            table.insert(u1, u124.MouseButton1Click:Connect(function() -- Line: 481
                -- upvalues: SoundModule (ref), u124 (copy), ToggleSelectServer (ref), v (copy)
                SoundModule.PlaySound("Click");

                if u124:GetAttribute("IsVIP") and not shared.HasVIP then
                    return;
                end;

                ToggleSelectServer(v, true);
            end));
            table.insert(u1, u124.MouseEnter:Connect(function() -- Line: 486
                -- upvalues: SoundModule (ref), ToggleServerFrameHover (ref), u124 (copy)
                SoundModule.PlaySound("Hover");
                ToggleServerFrameHover(u124, true);
            end));
            table.insert(u1, u124.MouseLeave:Connect(function() -- Line: 490
                -- upvalues: ToggleServerFrameHover (ref), u124 (copy)
                ToggleServerFrameHover(u124, false);
            end));
        end;

        shared_UIConstants2.SERVERLIST_SCROLLFRAME.CanvasSize = UDim2.new(0, 0, 0, UIListLayout.AbsoluteContentSize.Y + UIListLayout.Padding.Offset);

        if v111 then
            shared_UIConstants2.SERVERLIST_SCROLLFRAME.CanvasPosition = v111;
        end;

        UpdateServerList();
        u2 = nil;
        ToggleSelectServer(v110, true);
    end);
end);
script:GetAttributeChangedSignal("SelectedCategory"):Connect(function() -- Line: 542
    -- upvalues: u4 (ref), u2 (ref), u1 (ref), CalculateTagsRaw (copy), u16 (copy), SoundModule (copy), ToggleSelectServer (copy), ToggleServerFrameHover (copy), UpdateServerList (copy)
    if u4 then
        task.cancel(u4);
    end;

    if not shared.FetchedServers then
        return;
    end;

    local u125 = nil;
    u4 = task.defer(function() -- Line: 404
        -- upvalues: u2 (ref), u125 (copy), u1 (ref), CalculateTagsRaw (ref), u16 (ref), SoundModule (ref), ToggleSelectServer (ref), ToggleServerFrameHover (ref), UpdateServerList (ref)
        local shared_UIConstants2 = shared.UIConstants;

        if not shared_UIConstants2 then
            return;
        end;

        local v126 = u2;
        local v127;

        if u125 then
            v127 = shared_UIConstants2.SERVERLIST_SCROLLFRAME.CanvasPosition or nil;
        else
            v127 = nil;
        end;

        for _, v in pairs(u1) do
            if v then
                v:Disconnect();
            end;
        end;

        u1 = {};

        for _, child in pairs(shared_UIConstants2.SERVERLIST_SCROLLFRAME:GetChildren()) do
            if child:IsA("TextButton") and not child.Name:find("Template") then
                child:Destroy();
            end;
        end;

        local v128 = {};
        local v129 = {};

        for i, v in pairs(shared.FetchedServers) do
            if type(v) == "table" then
                local v130, v131 = CalculateTagsRaw(v);
                local IsModded = v130.IsModded;

                if not IsModded then
                    if v130.GameMode == "SURVIVAL" then
                        IsModded = false;
                    else
                        IsModded = v130.GameMode ~= "ZOMBIE";
                    end;
                end;

                v130.IsModded = IsModded;
                v130.IsPVP = v130.GameMode ~= "CREATIVE";
                v130.HasTeams = not u16[v130.GameMode];
                local v132;

                if type(v[13]) == "table" then
                    v132 = v[13].Branch ~= nil;
                else
                    v132 = false;
                end;

                if not (v[3] ~= script:GetAttribute("SelectedRegion") and not v132 or (table.find(v128, i) or not v) or ((v[6] or {}).ServerType == "GunGame" or script:GetAttribute("HideFull") and v131 <= v[4] or script:GetAttribute("HideEmpty") and v[4] <= 0)) then
                    local Platform = v130.Platform;
                    local Attribute = script:GetAttribute("SelectedPlatform");

                    if Attribute ~= "Mobile" and Attribute ~= "Console" then
                        Attribute = nil;
                    end;

                    if Platform == Attribute or v132 then
                        local Attribute2 = script:GetAttribute("SelectedCategory");

                        if Attribute2 == "Vanilla" then
                            if v130.IsModded and not v132 then
                                table.insert(v129, i);
                            else
                                table.insert(v128, i);
                            end;
                        elseif Attribute2 == "Modded" then
                            if v130.IsModded or v132 then
                                table.insert(v128, i);
                            else
                                table.insert(v129, i);
                            end;
                        elseif Attribute2 ~= "Community" then
                            if Attribute2 ~= "History" then
                                if Attribute2 ~= "Friends" then
                                    if Attribute2 ~= "Favorited" then
                                        if Attribute2 ~= "Trading" then
                                            table.insert(v128, i);
                                        end;
                                    end;
                                end;
                            end;
                        end;
                    end;
                end;
            end;
        end;

        shared_UIConstants2.SERVERLIST_SCROLLFRAME.CanvasSize = UDim2.new(0, 0, 1, 0);
        shared_UIConstants2.SERVERLIST_SCROLLFRAME.Template.Visible = true;
        local AbsoluteSize = shared_UIConstants2.SERVERLIST_SCROLLFRAME.Template.AbsoluteSize;
        shared_UIConstants2.SERVERLIST_SCROLLFRAME.Template.Visible = false;
        local UIListLayout = shared_UIConstants2.SERVERLIST_SCROLLFRAME:FindFirstChild("UIListLayout");

        if #v129 > 0 and #v128 + #v129 <= 8 then
            table.move(v129, 1, #v129, #v128 + 1, v128);
        end;

        shared_UIConstants2.SERVERLIST_SCROLLFRAME.Fetching.Visible = #v128 <= 0;
        table.sort(v128, function(p133, p134) -- Line: 463
            local v135 = shared.FetchedServers[p133];
            local v136 = shared.FetchedServers[p134];
            local v137 = v135[13];
            local v138 = v136[13];

            if type(v137) == "table" and type(v138) == "table" then
                return (v137.Order or 0) < (v138.Order or 0);
            end;

            local v139;

            if v135[6].IsTest == true then
                v139 = true;
            elseif tonumber(p133) < tonumber(p134) then
                v139 = v136[6].IsTest ~= true;
            else
                v139 = false;
            end;

            return v139;
        end);
        UDim2.new(0, UIListLayout.AbsoluteContentSize.X, 0, UIListLayout.AbsoluteContentSize.Y);

        for _, v in pairs(v128) do
            local u140 = shared_UIConstants2.SERVERLIST_SCROLLFRAME:FindFirstChild(shared.FetchedServers[v][5] and "TemplateVIP" or "Template"):Clone();
            u140.Name = "Server" .. v;
            u140.Parent = shared_UIConstants2.SERVERLIST_SCROLLFRAME;
            u140.Visible = true;
            u140.Size = UDim2.new(0, AbsoluteSize.X, 0, AbsoluteSize.Y);
            table.insert(u1, u140.MouseButton1Click:Connect(function() -- Line: 481
                -- upvalues: SoundModule (ref), u140 (copy), ToggleSelectServer (ref), v (copy)
                SoundModule.PlaySound("Click");

                if u140:GetAttribute("IsVIP") and not shared.HasVIP then
                    return;
                end;

                ToggleSelectServer(v, true);
            end));
            table.insert(u1, u140.MouseEnter:Connect(function() -- Line: 486
                -- upvalues: SoundModule (ref), ToggleServerFrameHover (ref), u140 (copy)
                SoundModule.PlaySound("Hover");
                ToggleServerFrameHover(u140, true);
            end));
            table.insert(u1, u140.MouseLeave:Connect(function() -- Line: 490
                -- upvalues: ToggleServerFrameHover (ref), u140 (copy)
                ToggleServerFrameHover(u140, false);
            end));
        end;

        shared_UIConstants2.SERVERLIST_SCROLLFRAME.CanvasSize = UDim2.new(0, 0, 0, UIListLayout.AbsoluteContentSize.Y + UIListLayout.Padding.Offset);

        if v127 then
            shared_UIConstants2.SERVERLIST_SCROLLFRAME.CanvasPosition = v127;
        end;

        UpdateServerList();
        u2 = nil;
        ToggleSelectServer(v126, true);
    end);
end);
script:GetAttributeChangedSignal("SelectedRegion"):Connect(function() -- Line: 545
    -- upvalues: u4 (ref), u2 (ref), u1 (ref), CalculateTagsRaw (copy), u16 (copy), SoundModule (copy), ToggleSelectServer (copy), ToggleServerFrameHover (copy), UpdateServerList (copy)
    if u4 then
        task.cancel(u4);
    end;

    if not shared.FetchedServers then
        return;
    end;

    local u141 = nil;
    u4 = task.defer(function() -- Line: 404
        -- upvalues: u2 (ref), u141 (copy), u1 (ref), CalculateTagsRaw (ref), u16 (ref), SoundModule (ref), ToggleSelectServer (ref), ToggleServerFrameHover (ref), UpdateServerList (ref)
        local shared_UIConstants2 = shared.UIConstants;

        if not shared_UIConstants2 then
            return;
        end;

        local v142 = u2;
        local v143;

        if u141 then
            v143 = shared_UIConstants2.SERVERLIST_SCROLLFRAME.CanvasPosition or nil;
        else
            v143 = nil;
        end;

        for _, v in pairs(u1) do
            if v then
                v:Disconnect();
            end;
        end;

        u1 = {};

        for _, child in pairs(shared_UIConstants2.SERVERLIST_SCROLLFRAME:GetChildren()) do
            if child:IsA("TextButton") and not child.Name:find("Template") then
                child:Destroy();
            end;
        end;

        local v144 = {};
        local v145 = {};

        for i, v in pairs(shared.FetchedServers) do
            if type(v) == "table" then
                local v146, v147 = CalculateTagsRaw(v);
                local IsModded = v146.IsModded;

                if not IsModded then
                    if v146.GameMode == "SURVIVAL" then
                        IsModded = false;
                    else
                        IsModded = v146.GameMode ~= "ZOMBIE";
                    end;
                end;

                v146.IsModded = IsModded;
                v146.IsPVP = v146.GameMode ~= "CREATIVE";
                v146.HasTeams = not u16[v146.GameMode];
                local v148;

                if type(v[13]) == "table" then
                    v148 = v[13].Branch ~= nil;
                else
                    v148 = false;
                end;

                if not (v[3] ~= script:GetAttribute("SelectedRegion") and not v148 or (table.find(v144, i) or not v) or ((v[6] or {}).ServerType == "GunGame" or script:GetAttribute("HideFull") and v147 <= v[4] or script:GetAttribute("HideEmpty") and v[4] <= 0)) then
                    local Platform = v146.Platform;
                    local Attribute = script:GetAttribute("SelectedPlatform");

                    if Attribute ~= "Mobile" and Attribute ~= "Console" then
                        Attribute = nil;
                    end;

                    if Platform == Attribute or v148 then
                        local Attribute2 = script:GetAttribute("SelectedCategory");

                        if Attribute2 == "Vanilla" then
                            if v146.IsModded and not v148 then
                                table.insert(v145, i);
                            else
                                table.insert(v144, i);
                            end;
                        elseif Attribute2 == "Modded" then
                            if v146.IsModded or v148 then
                                table.insert(v144, i);
                            else
                                table.insert(v145, i);
                            end;
                        elseif Attribute2 ~= "Community" then
                            if Attribute2 ~= "History" then
                                if Attribute2 ~= "Friends" then
                                    if Attribute2 ~= "Favorited" then
                                        if Attribute2 ~= "Trading" then
                                            table.insert(v144, i);
                                        end;
                                    end;
                                end;
                            end;
                        end;
                    end;
                end;
            end;
        end;

        shared_UIConstants2.SERVERLIST_SCROLLFRAME.CanvasSize = UDim2.new(0, 0, 1, 0);
        shared_UIConstants2.SERVERLIST_SCROLLFRAME.Template.Visible = true;
        local AbsoluteSize = shared_UIConstants2.SERVERLIST_SCROLLFRAME.Template.AbsoluteSize;
        shared_UIConstants2.SERVERLIST_SCROLLFRAME.Template.Visible = false;
        local UIListLayout = shared_UIConstants2.SERVERLIST_SCROLLFRAME:FindFirstChild("UIListLayout");

        if #v145 > 0 and #v144 + #v145 <= 8 then
            table.move(v145, 1, #v145, #v144 + 1, v144);
        end;

        shared_UIConstants2.SERVERLIST_SCROLLFRAME.Fetching.Visible = #v144 <= 0;
        table.sort(v144, function(p149, p150) -- Line: 463
            local v151 = shared.FetchedServers[p149];
            local v152 = shared.FetchedServers[p150];
            local v153 = v151[13];
            local v154 = v152[13];

            if type(v153) == "table" and type(v154) == "table" then
                return (v153.Order or 0) < (v154.Order or 0);
            end;

            local v155;

            if v151[6].IsTest == true then
                v155 = true;
            elseif tonumber(p149) < tonumber(p150) then
                v155 = v152[6].IsTest ~= true;
            else
                v155 = false;
            end;

            return v155;
        end);
        UDim2.new(0, UIListLayout.AbsoluteContentSize.X, 0, UIListLayout.AbsoluteContentSize.Y);

        for _, v in pairs(v144) do
            local u156 = shared_UIConstants2.SERVERLIST_SCROLLFRAME:FindFirstChild(shared.FetchedServers[v][5] and "TemplateVIP" or "Template"):Clone();
            u156.Name = "Server" .. v;
            u156.Parent = shared_UIConstants2.SERVERLIST_SCROLLFRAME;
            u156.Visible = true;
            u156.Size = UDim2.new(0, AbsoluteSize.X, 0, AbsoluteSize.Y);
            table.insert(u1, u156.MouseButton1Click:Connect(function() -- Line: 481
                -- upvalues: SoundModule (ref), u156 (copy), ToggleSelectServer (ref), v (copy)
                SoundModule.PlaySound("Click");

                if u156:GetAttribute("IsVIP") and not shared.HasVIP then
                    return;
                end;

                ToggleSelectServer(v, true);
            end));
            table.insert(u1, u156.MouseEnter:Connect(function() -- Line: 486
                -- upvalues: SoundModule (ref), ToggleServerFrameHover (ref), u156 (copy)
                SoundModule.PlaySound("Hover");
                ToggleServerFrameHover(u156, true);
            end));
            table.insert(u1, u156.MouseLeave:Connect(function() -- Line: 490
                -- upvalues: ToggleServerFrameHover (ref), u156 (copy)
                ToggleServerFrameHover(u156, false);
            end));
        end;

        shared_UIConstants2.SERVERLIST_SCROLLFRAME.CanvasSize = UDim2.new(0, 0, 0, UIListLayout.AbsoluteContentSize.Y + UIListLayout.Padding.Offset);

        if v143 then
            shared_UIConstants2.SERVERLIST_SCROLLFRAME.CanvasPosition = v143;
        end;

        UpdateServerList();
        u2 = nil;
        ToggleSelectServer(v142, true);
    end);
end);
script:GetAttributeChangedSignal("SelectedPlatform"):Connect(function() -- Line: 548
    -- upvalues: u4 (ref), u2 (ref), u1 (ref), CalculateTagsRaw (copy), u16 (copy), SoundModule (copy), ToggleSelectServer (copy), ToggleServerFrameHover (copy), UpdateServerList (copy)
    if u4 then
        task.cancel(u4);
    end;

    if not shared.FetchedServers then
        return;
    end;

    local u157 = nil;
    u4 = task.defer(function() -- Line: 404
        -- upvalues: u2 (ref), u157 (copy), u1 (ref), CalculateTagsRaw (ref), u16 (ref), SoundModule (ref), ToggleSelectServer (ref), ToggleServerFrameHover (ref), UpdateServerList (ref)
        local shared_UIConstants2 = shared.UIConstants;

        if not shared_UIConstants2 then
            return;
        end;

        local v158 = u2;
        local v159;

        if u157 then
            v159 = shared_UIConstants2.SERVERLIST_SCROLLFRAME.CanvasPosition or nil;
        else
            v159 = nil;
        end;

        for _, v in pairs(u1) do
            if v then
                v:Disconnect();
            end;
        end;

        u1 = {};

        for _, child in pairs(shared_UIConstants2.SERVERLIST_SCROLLFRAME:GetChildren()) do
            if child:IsA("TextButton") and not child.Name:find("Template") then
                child:Destroy();
            end;
        end;

        local v160 = {};
        local v161 = {};

        for i, v in pairs(shared.FetchedServers) do
            if type(v) == "table" then
                local v162, v163 = CalculateTagsRaw(v);
                local IsModded = v162.IsModded;

                if not IsModded then
                    if v162.GameMode == "SURVIVAL" then
                        IsModded = false;
                    else
                        IsModded = v162.GameMode ~= "ZOMBIE";
                    end;
                end;

                v162.IsModded = IsModded;
                v162.IsPVP = v162.GameMode ~= "CREATIVE";
                v162.HasTeams = not u16[v162.GameMode];
                local v164;

                if type(v[13]) == "table" then
                    v164 = v[13].Branch ~= nil;
                else
                    v164 = false;
                end;

                if not (v[3] ~= script:GetAttribute("SelectedRegion") and not v164 or (table.find(v160, i) or not v) or ((v[6] or {}).ServerType == "GunGame" or script:GetAttribute("HideFull") and v163 <= v[4] or script:GetAttribute("HideEmpty") and v[4] <= 0)) then
                    local Platform = v162.Platform;
                    local Attribute = script:GetAttribute("SelectedPlatform");

                    if Attribute ~= "Mobile" and Attribute ~= "Console" then
                        Attribute = nil;
                    end;

                    if Platform == Attribute or v164 then
                        local Attribute2 = script:GetAttribute("SelectedCategory");

                        if Attribute2 == "Vanilla" then
                            if v162.IsModded and not v164 then
                                table.insert(v161, i);
                            else
                                table.insert(v160, i);
                            end;
                        elseif Attribute2 == "Modded" then
                            if v162.IsModded or v164 then
                                table.insert(v160, i);
                            else
                                table.insert(v161, i);
                            end;
                        elseif Attribute2 ~= "Community" then
                            if Attribute2 ~= "History" then
                                if Attribute2 ~= "Friends" then
                                    if Attribute2 ~= "Favorited" then
                                        if Attribute2 ~= "Trading" then
                                            table.insert(v160, i);
                                        end;
                                    end;
                                end;
                            end;
                        end;
                    end;
                end;
            end;
        end;

        shared_UIConstants2.SERVERLIST_SCROLLFRAME.CanvasSize = UDim2.new(0, 0, 1, 0);
        shared_UIConstants2.SERVERLIST_SCROLLFRAME.Template.Visible = true;
        local AbsoluteSize = shared_UIConstants2.SERVERLIST_SCROLLFRAME.Template.AbsoluteSize;
        shared_UIConstants2.SERVERLIST_SCROLLFRAME.Template.Visible = false;
        local UIListLayout = shared_UIConstants2.SERVERLIST_SCROLLFRAME:FindFirstChild("UIListLayout");

        if #v161 > 0 and #v160 + #v161 <= 8 then
            table.move(v161, 1, #v161, #v160 + 1, v160);
        end;

        shared_UIConstants2.SERVERLIST_SCROLLFRAME.Fetching.Visible = #v160 <= 0;
        table.sort(v160, function(p165, p166) -- Line: 463
            local v167 = shared.FetchedServers[p165];
            local v168 = shared.FetchedServers[p166];
            local v169 = v167[13];
            local v170 = v168[13];

            if type(v169) == "table" and type(v170) == "table" then
                return (v169.Order or 0) < (v170.Order or 0);
            end;

            local v171;

            if v167[6].IsTest == true then
                v171 = true;
            elseif tonumber(p165) < tonumber(p166) then
                v171 = v168[6].IsTest ~= true;
            else
                v171 = false;
            end;

            return v171;
        end);
        UDim2.new(0, UIListLayout.AbsoluteContentSize.X, 0, UIListLayout.AbsoluteContentSize.Y);

        for _, v in pairs(v160) do
            local u172 = shared_UIConstants2.SERVERLIST_SCROLLFRAME:FindFirstChild(shared.FetchedServers[v][5] and "TemplateVIP" or "Template"):Clone();
            u172.Name = "Server" .. v;
            u172.Parent = shared_UIConstants2.SERVERLIST_SCROLLFRAME;
            u172.Visible = true;
            u172.Size = UDim2.new(0, AbsoluteSize.X, 0, AbsoluteSize.Y);
            table.insert(u1, u172.MouseButton1Click:Connect(function() -- Line: 481
                -- upvalues: SoundModule (ref), u172 (copy), ToggleSelectServer (ref), v (copy)
                SoundModule.PlaySound("Click");

                if u172:GetAttribute("IsVIP") and not shared.HasVIP then
                    return;
                end;

                ToggleSelectServer(v, true);
            end));
            table.insert(u1, u172.MouseEnter:Connect(function() -- Line: 486
                -- upvalues: SoundModule (ref), ToggleServerFrameHover (ref), u172 (copy)
                SoundModule.PlaySound("Hover");
                ToggleServerFrameHover(u172, true);
            end));
            table.insert(u1, u172.MouseLeave:Connect(function() -- Line: 490
                -- upvalues: ToggleServerFrameHover (ref), u172 (copy)
                ToggleServerFrameHover(u172, false);
            end));
        end;

        shared_UIConstants2.SERVERLIST_SCROLLFRAME.CanvasSize = UDim2.new(0, 0, 0, UIListLayout.AbsoluteContentSize.Y + UIListLayout.Padding.Offset);

        if v159 then
            shared_UIConstants2.SERVERLIST_SCROLLFRAME.CanvasPosition = v159;
        end;

        UpdateServerList();
        u2 = nil;
        ToggleSelectServer(v158, true);
    end);
end);
script:GetAttributeChangedSignal("HideFull"):Connect(function() -- Line: 551
    -- upvalues: u4 (ref), u2 (ref), u1 (ref), CalculateTagsRaw (copy), u16 (copy), SoundModule (copy), ToggleSelectServer (copy), ToggleServerFrameHover (copy), UpdateServerList (copy)
    if u4 then
        task.cancel(u4);
    end;

    if not shared.FetchedServers then
        return;
    end;

    local u173 = nil;
    u4 = task.defer(function() -- Line: 404
        -- upvalues: u2 (ref), u173 (copy), u1 (ref), CalculateTagsRaw (ref), u16 (ref), SoundModule (ref), ToggleSelectServer (ref), ToggleServerFrameHover (ref), UpdateServerList (ref)
        local shared_UIConstants2 = shared.UIConstants;

        if not shared_UIConstants2 then
            return;
        end;

        local v174 = u2;
        local v175;

        if u173 then
            v175 = shared_UIConstants2.SERVERLIST_SCROLLFRAME.CanvasPosition or nil;
        else
            v175 = nil;
        end;

        for _, v in pairs(u1) do
            if v then
                v:Disconnect();
            end;
        end;

        u1 = {};

        for _, child in pairs(shared_UIConstants2.SERVERLIST_SCROLLFRAME:GetChildren()) do
            if child:IsA("TextButton") and not child.Name:find("Template") then
                child:Destroy();
            end;
        end;

        local v176 = {};
        local v177 = {};

        for i, v in pairs(shared.FetchedServers) do
            if type(v) == "table" then
                local v178, v179 = CalculateTagsRaw(v);
                local IsModded = v178.IsModded;

                if not IsModded then
                    if v178.GameMode == "SURVIVAL" then
                        IsModded = false;
                    else
                        IsModded = v178.GameMode ~= "ZOMBIE";
                    end;
                end;

                v178.IsModded = IsModded;
                v178.IsPVP = v178.GameMode ~= "CREATIVE";
                v178.HasTeams = not u16[v178.GameMode];
                local v180;

                if type(v[13]) == "table" then
                    v180 = v[13].Branch ~= nil;
                else
                    v180 = false;
                end;

                if not (v[3] ~= script:GetAttribute("SelectedRegion") and not v180 or (table.find(v176, i) or not v) or ((v[6] or {}).ServerType == "GunGame" or script:GetAttribute("HideFull") and v179 <= v[4] or script:GetAttribute("HideEmpty") and v[4] <= 0)) then
                    local Platform = v178.Platform;
                    local Attribute = script:GetAttribute("SelectedPlatform");

                    if Attribute ~= "Mobile" and Attribute ~= "Console" then
                        Attribute = nil;
                    end;

                    if Platform == Attribute or v180 then
                        local Attribute2 = script:GetAttribute("SelectedCategory");

                        if Attribute2 == "Vanilla" then
                            if v178.IsModded and not v180 then
                                table.insert(v177, i);
                            else
                                table.insert(v176, i);
                            end;
                        elseif Attribute2 == "Modded" then
                            if v178.IsModded or v180 then
                                table.insert(v176, i);
                            else
                                table.insert(v177, i);
                            end;
                        elseif Attribute2 ~= "Community" then
                            if Attribute2 ~= "History" then
                                if Attribute2 ~= "Friends" then
                                    if Attribute2 ~= "Favorited" then
                                        if Attribute2 ~= "Trading" then
                                            table.insert(v176, i);
                                        end;
                                    end;
                                end;
                            end;
                        end;
                    end;
                end;
            end;
        end;

        shared_UIConstants2.SERVERLIST_SCROLLFRAME.CanvasSize = UDim2.new(0, 0, 1, 0);
        shared_UIConstants2.SERVERLIST_SCROLLFRAME.Template.Visible = true;
        local AbsoluteSize = shared_UIConstants2.SERVERLIST_SCROLLFRAME.Template.AbsoluteSize;
        shared_UIConstants2.SERVERLIST_SCROLLFRAME.Template.Visible = false;
        local UIListLayout = shared_UIConstants2.SERVERLIST_SCROLLFRAME:FindFirstChild("UIListLayout");

        if #v177 > 0 and #v176 + #v177 <= 8 then
            table.move(v177, 1, #v177, #v176 + 1, v176);
        end;

        shared_UIConstants2.SERVERLIST_SCROLLFRAME.Fetching.Visible = #v176 <= 0;
        table.sort(v176, function(p181, p182) -- Line: 463
            local v183 = shared.FetchedServers[p181];
            local v184 = shared.FetchedServers[p182];
            local v185 = v183[13];
            local v186 = v184[13];

            if type(v185) == "table" and type(v186) == "table" then
                return (v185.Order or 0) < (v186.Order or 0);
            end;

            local v187;

            if v183[6].IsTest == true then
                v187 = true;
            elseif tonumber(p181) < tonumber(p182) then
                v187 = v184[6].IsTest ~= true;
            else
                v187 = false;
            end;

            return v187;
        end);
        UDim2.new(0, UIListLayout.AbsoluteContentSize.X, 0, UIListLayout.AbsoluteContentSize.Y);

        for _, v in pairs(v176) do
            local u188 = shared_UIConstants2.SERVERLIST_SCROLLFRAME:FindFirstChild(shared.FetchedServers[v][5] and "TemplateVIP" or "Template"):Clone();
            u188.Name = "Server" .. v;
            u188.Parent = shared_UIConstants2.SERVERLIST_SCROLLFRAME;
            u188.Visible = true;
            u188.Size = UDim2.new(0, AbsoluteSize.X, 0, AbsoluteSize.Y);
            table.insert(u1, u188.MouseButton1Click:Connect(function() -- Line: 481
                -- upvalues: SoundModule (ref), u188 (copy), ToggleSelectServer (ref), v (copy)
                SoundModule.PlaySound("Click");

                if u188:GetAttribute("IsVIP") and not shared.HasVIP then
                    return;
                end;

                ToggleSelectServer(v, true);
            end));
            table.insert(u1, u188.MouseEnter:Connect(function() -- Line: 486
                -- upvalues: SoundModule (ref), ToggleServerFrameHover (ref), u188 (copy)
                SoundModule.PlaySound("Hover");
                ToggleServerFrameHover(u188, true);
            end));
            table.insert(u1, u188.MouseLeave:Connect(function() -- Line: 490
                -- upvalues: ToggleServerFrameHover (ref), u188 (copy)
                ToggleServerFrameHover(u188, false);
            end));
        end;

        shared_UIConstants2.SERVERLIST_SCROLLFRAME.CanvasSize = UDim2.new(0, 0, 0, UIListLayout.AbsoluteContentSize.Y + UIListLayout.Padding.Offset);

        if v175 then
            shared_UIConstants2.SERVERLIST_SCROLLFRAME.CanvasPosition = v175;
        end;

        UpdateServerList();
        u2 = nil;
        ToggleSelectServer(v174, true);
    end);
end);
script:GetAttributeChangedSignal("HideEmpty"):Connect(function() -- Line: 554
    -- upvalues: u4 (ref), u2 (ref), u1 (ref), CalculateTagsRaw (copy), u16 (copy), SoundModule (copy), ToggleSelectServer (copy), ToggleServerFrameHover (copy), UpdateServerList (copy)
    if u4 then
        task.cancel(u4);
    end;

    if not shared.FetchedServers then
        return;
    end;

    local u189 = nil;
    u4 = task.defer(function() -- Line: 404
        -- upvalues: u2 (ref), u189 (copy), u1 (ref), CalculateTagsRaw (ref), u16 (ref), SoundModule (ref), ToggleSelectServer (ref), ToggleServerFrameHover (ref), UpdateServerList (ref)
        local shared_UIConstants2 = shared.UIConstants;

        if not shared_UIConstants2 then
            return;
        end;

        local v190 = u2;
        local v191;

        if u189 then
            v191 = shared_UIConstants2.SERVERLIST_SCROLLFRAME.CanvasPosition or nil;
        else
            v191 = nil;
        end;

        for _, v in pairs(u1) do
            if v then
                v:Disconnect();
            end;
        end;

        u1 = {};

        for _, child in pairs(shared_UIConstants2.SERVERLIST_SCROLLFRAME:GetChildren()) do
            if child:IsA("TextButton") and not child.Name:find("Template") then
                child:Destroy();
            end;
        end;

        local v192 = {};
        local v193 = {};

        for i, v in pairs(shared.FetchedServers) do
            if type(v) == "table" then
                local v194, v195 = CalculateTagsRaw(v);
                local IsModded = v194.IsModded;

                if not IsModded then
                    if v194.GameMode == "SURVIVAL" then
                        IsModded = false;
                    else
                        IsModded = v194.GameMode ~= "ZOMBIE";
                    end;
                end;

                v194.IsModded = IsModded;
                v194.IsPVP = v194.GameMode ~= "CREATIVE";
                v194.HasTeams = not u16[v194.GameMode];
                local v196;

                if type(v[13]) == "table" then
                    v196 = v[13].Branch ~= nil;
                else
                    v196 = false;
                end;

                if not (v[3] ~= script:GetAttribute("SelectedRegion") and not v196 or (table.find(v192, i) or not v) or ((v[6] or {}).ServerType == "GunGame" or script:GetAttribute("HideFull") and v195 <= v[4] or script:GetAttribute("HideEmpty") and v[4] <= 0)) then
                    local Platform = v194.Platform;
                    local Attribute = script:GetAttribute("SelectedPlatform");

                    if Attribute ~= "Mobile" and Attribute ~= "Console" then
                        Attribute = nil;
                    end;

                    if Platform == Attribute or v196 then
                        local Attribute2 = script:GetAttribute("SelectedCategory");

                        if Attribute2 == "Vanilla" then
                            if v194.IsModded and not v196 then
                                table.insert(v193, i);
                            else
                                table.insert(v192, i);
                            end;
                        elseif Attribute2 == "Modded" then
                            if v194.IsModded or v196 then
                                table.insert(v192, i);
                            else
                                table.insert(v193, i);
                            end;
                        elseif Attribute2 ~= "Community" then
                            if Attribute2 ~= "History" then
                                if Attribute2 ~= "Friends" then
                                    if Attribute2 ~= "Favorited" then
                                        if Attribute2 ~= "Trading" then
                                            table.insert(v192, i);
                                        end;
                                    end;
                                end;
                            end;
                        end;
                    end;
                end;
            end;
        end;

        shared_UIConstants2.SERVERLIST_SCROLLFRAME.CanvasSize = UDim2.new(0, 0, 1, 0);
        shared_UIConstants2.SERVERLIST_SCROLLFRAME.Template.Visible = true;
        local AbsoluteSize = shared_UIConstants2.SERVERLIST_SCROLLFRAME.Template.AbsoluteSize;
        shared_UIConstants2.SERVERLIST_SCROLLFRAME.Template.Visible = false;
        local UIListLayout = shared_UIConstants2.SERVERLIST_SCROLLFRAME:FindFirstChild("UIListLayout");

        if #v193 > 0 and #v192 + #v193 <= 8 then
            table.move(v193, 1, #v193, #v192 + 1, v192);
        end;

        shared_UIConstants2.SERVERLIST_SCROLLFRAME.Fetching.Visible = #v192 <= 0;
        table.sort(v192, function(p197, p198) -- Line: 463
            local v199 = shared.FetchedServers[p197];
            local v200 = shared.FetchedServers[p198];
            local v201 = v199[13];
            local v202 = v200[13];

            if type(v201) == "table" and type(v202) == "table" then
                return (v201.Order or 0) < (v202.Order or 0);
            end;

            local v203;

            if v199[6].IsTest == true then
                v203 = true;
            elseif tonumber(p197) < tonumber(p198) then
                v203 = v200[6].IsTest ~= true;
            else
                v203 = false;
            end;

            return v203;
        end);
        UDim2.new(0, UIListLayout.AbsoluteContentSize.X, 0, UIListLayout.AbsoluteContentSize.Y);

        for _, v in pairs(v192) do
            local u204 = shared_UIConstants2.SERVERLIST_SCROLLFRAME:FindFirstChild(shared.FetchedServers[v][5] and "TemplateVIP" or "Template"):Clone();
            u204.Name = "Server" .. v;
            u204.Parent = shared_UIConstants2.SERVERLIST_SCROLLFRAME;
            u204.Visible = true;
            u204.Size = UDim2.new(0, AbsoluteSize.X, 0, AbsoluteSize.Y);
            table.insert(u1, u204.MouseButton1Click:Connect(function() -- Line: 481
                -- upvalues: SoundModule (ref), u204 (copy), ToggleSelectServer (ref), v (copy)
                SoundModule.PlaySound("Click");

                if u204:GetAttribute("IsVIP") and not shared.HasVIP then
                    return;
                end;

                ToggleSelectServer(v, true);
            end));
            table.insert(u1, u204.MouseEnter:Connect(function() -- Line: 486
                -- upvalues: SoundModule (ref), ToggleServerFrameHover (ref), u204 (copy)
                SoundModule.PlaySound("Hover");
                ToggleServerFrameHover(u204, true);
            end));
            table.insert(u1, u204.MouseLeave:Connect(function() -- Line: 490
                -- upvalues: ToggleServerFrameHover (ref), u204 (copy)
                ToggleServerFrameHover(u204, false);
            end));
        end;

        shared_UIConstants2.SERVERLIST_SCROLLFRAME.CanvasSize = UDim2.new(0, 0, 0, UIListLayout.AbsoluteContentSize.Y + UIListLayout.Padding.Offset);

        if v191 then
            shared_UIConstants2.SERVERLIST_SCROLLFRAME.CanvasPosition = v191;
        end;

        UpdateServerList();
        u2 = nil;
        ToggleSelectServer(v190, true);
    end);
end);
shared_UIConstants.NAV_BUTTON_PLAY.MouseButton1Click:Connect(function() -- Line: 558
    -- upvalues: u5 (ref), u4 (ref), u2 (ref), u1 (ref), CalculateTagsRaw (copy), u16 (copy), SoundModule (copy), ToggleSelectServer (copy), ToggleServerFrameHover (copy), UpdateServerList (copy)
    if u5 then
        return;
    end;

    u5 = true;

    if u4 then
        task.cancel(u4);
    end;

    if not shared.FetchedServers then
        return;
    end;

    local u205 = nil;
    u4 = task.defer(function() -- Line: 404
        -- upvalues: u2 (ref), u205 (copy), u1 (ref), CalculateTagsRaw (ref), u16 (ref), SoundModule (ref), ToggleSelectServer (ref), ToggleServerFrameHover (ref), UpdateServerList (ref)
        local shared_UIConstants2 = shared.UIConstants;

        if not shared_UIConstants2 then
            return;
        end;

        local v206 = u2;
        local v207;

        if u205 then
            v207 = shared_UIConstants2.SERVERLIST_SCROLLFRAME.CanvasPosition or nil;
        else
            v207 = nil;
        end;

        for _, v in pairs(u1) do
            if v then
                v:Disconnect();
            end;
        end;

        u1 = {};

        for _, child in pairs(shared_UIConstants2.SERVERLIST_SCROLLFRAME:GetChildren()) do
            if child:IsA("TextButton") and not child.Name:find("Template") then
                child:Destroy();
            end;
        end;

        local v208 = {};
        local v209 = {};

        for i, v in pairs(shared.FetchedServers) do
            if type(v) == "table" then
                local v210, v211 = CalculateTagsRaw(v);
                local IsModded = v210.IsModded;

                if not IsModded then
                    if v210.GameMode == "SURVIVAL" then
                        IsModded = false;
                    else
                        IsModded = v210.GameMode ~= "ZOMBIE";
                    end;
                end;

                v210.IsModded = IsModded;
                v210.IsPVP = v210.GameMode ~= "CREATIVE";
                v210.HasTeams = not u16[v210.GameMode];
                local v212;

                if type(v[13]) == "table" then
                    v212 = v[13].Branch ~= nil;
                else
                    v212 = false;
                end;

                if not (v[3] ~= script:GetAttribute("SelectedRegion") and not v212 or (table.find(v208, i) or not v) or ((v[6] or {}).ServerType == "GunGame" or script:GetAttribute("HideFull") and v211 <= v[4] or script:GetAttribute("HideEmpty") and v[4] <= 0)) then
                    local Platform = v210.Platform;
                    local Attribute = script:GetAttribute("SelectedPlatform");

                    if Attribute ~= "Mobile" and Attribute ~= "Console" then
                        Attribute = nil;
                    end;

                    if Platform == Attribute or v212 then
                        local Attribute2 = script:GetAttribute("SelectedCategory");

                        if Attribute2 == "Vanilla" then
                            if v210.IsModded and not v212 then
                                table.insert(v209, i);
                            else
                                table.insert(v208, i);
                            end;
                        elseif Attribute2 == "Modded" then
                            if v210.IsModded or v212 then
                                table.insert(v208, i);
                            else
                                table.insert(v209, i);
                            end;
                        elseif Attribute2 ~= "Community" then
                            if Attribute2 ~= "History" then
                                if Attribute2 ~= "Friends" then
                                    if Attribute2 ~= "Favorited" then
                                        if Attribute2 ~= "Trading" then
                                            table.insert(v208, i);
                                        end;
                                    end;
                                end;
                            end;
                        end;
                    end;
                end;
            end;
        end;

        shared_UIConstants2.SERVERLIST_SCROLLFRAME.CanvasSize = UDim2.new(0, 0, 1, 0);
        shared_UIConstants2.SERVERLIST_SCROLLFRAME.Template.Visible = true;
        local AbsoluteSize = shared_UIConstants2.SERVERLIST_SCROLLFRAME.Template.AbsoluteSize;
        shared_UIConstants2.SERVERLIST_SCROLLFRAME.Template.Visible = false;
        local UIListLayout = shared_UIConstants2.SERVERLIST_SCROLLFRAME:FindFirstChild("UIListLayout");

        if #v209 > 0 and #v208 + #v209 <= 8 then
            table.move(v209, 1, #v209, #v208 + 1, v208);
        end;

        shared_UIConstants2.SERVERLIST_SCROLLFRAME.Fetching.Visible = #v208 <= 0;
        table.sort(v208, function(p213, p214) -- Line: 463
            local v215 = shared.FetchedServers[p213];
            local v216 = shared.FetchedServers[p214];
            local v217 = v215[13];
            local v218 = v216[13];

            if type(v217) == "table" and type(v218) == "table" then
                return (v217.Order or 0) < (v218.Order or 0);
            end;

            local v219;

            if v215[6].IsTest == true then
                v219 = true;
            elseif tonumber(p213) < tonumber(p214) then
                v219 = v216[6].IsTest ~= true;
            else
                v219 = false;
            end;

            return v219;
        end);
        UDim2.new(0, UIListLayout.AbsoluteContentSize.X, 0, UIListLayout.AbsoluteContentSize.Y);

        for _, v in pairs(v208) do
            local u220 = shared_UIConstants2.SERVERLIST_SCROLLFRAME:FindFirstChild(shared.FetchedServers[v][5] and "TemplateVIP" or "Template"):Clone();
            u220.Name = "Server" .. v;
            u220.Parent = shared_UIConstants2.SERVERLIST_SCROLLFRAME;
            u220.Visible = true;
            u220.Size = UDim2.new(0, AbsoluteSize.X, 0, AbsoluteSize.Y);
            table.insert(u1, u220.MouseButton1Click:Connect(function() -- Line: 481
                -- upvalues: SoundModule (ref), u220 (copy), ToggleSelectServer (ref), v (copy)
                SoundModule.PlaySound("Click");

                if u220:GetAttribute("IsVIP") and not shared.HasVIP then
                    return;
                end;

                ToggleSelectServer(v, true);
            end));
            table.insert(u1, u220.MouseEnter:Connect(function() -- Line: 486
                -- upvalues: SoundModule (ref), ToggleServerFrameHover (ref), u220 (copy)
                SoundModule.PlaySound("Hover");
                ToggleServerFrameHover(u220, true);
            end));
            table.insert(u1, u220.MouseLeave:Connect(function() -- Line: 490
                -- upvalues: ToggleServerFrameHover (ref), u220 (copy)
                ToggleServerFrameHover(u220, false);
            end));
        end;

        shared_UIConstants2.SERVERLIST_SCROLLFRAME.CanvasSize = UDim2.new(0, 0, 0, UIListLayout.AbsoluteContentSize.Y + UIListLayout.Padding.Offset);

        if v207 then
            shared_UIConstants2.SERVERLIST_SCROLLFRAME.CanvasPosition = v207;
        end;

        UpdateServerList();
        u2 = nil;
        ToggleSelectServer(v206, true);
    end);
end);

local function AddSouthAmerica() -- Line: 566
    -- upvalues: shared_UIConstants (copy), SoundModule (copy)
    local Region = shared_UIConstants.FRAME_SERVERLIST:FindFirstChild("Region");

    if not (Region and (not Region:FindFirstChild("SA") and Region:FindFirstChild("OC"))) then
        return;
    end;

    local v221 = Region.OC:Clone();
    v221.Name = "SA";
    v221.Position = Region.OC.Position + UDim2.fromScale(0, 1);
    local TextLabel = v221:FindFirstChild("TextLabel", true);

    if TextLabel then
        TextLabel.Text = "South America";
    end;

    v221.Parent = Region;
    v221.MouseButton1Click:Connect(function() -- Line: 576
        -- upvalues: SoundModule (ref), Region (copy), shared_UIConstants (ref)
        SoundModule.PlaySound("Click");

        for _, child in Region:GetChildren() do
            if child:IsA("ImageButton") then
                child.Visible = false;
            end;
        end;

        Region.Detail.Frame.TextLabel.Text = "Select Region : <font color=\"rgb(59, 217, 59)\">SA</font>";
        shared_UIConstants.FRAME_SERVERLIST.TopNav.Region.Text = "Region : <font color=\"rgb(59, 217, 59)\">SA</font>";
        script:SetAttribute("SelectedRegion", "SA");
    end);
end;

local function ShowNotice() -- Line: 588
    -- upvalues: Remotes (copy), shared_UIConstants (copy), Color3_new_ret (copy)
    local Attribute = Remotes:GetAttribute("ServerListNotice");
    local FrameworkNotice = shared_UIConstants.FRAME_SERVERLIST:FindFirstChild("FrameworkNotice");

    if type(Attribute) ~= "string" or Attribute == "" then
        if FrameworkNotice then
            FrameworkNotice.Visible = false;
        end;

        return;
    end;

    if not FrameworkNotice then
        FrameworkNotice = Instance.new("TextLabel");
        FrameworkNotice.Name = "FrameworkNotice";
        FrameworkNotice.AnchorPoint = Vector2.new(0.5, 0);
        FrameworkNotice.Position = UDim2.fromScale(0.5, 0.01);
        FrameworkNotice.Size = UDim2.fromScale(0.6, 0.05);
        FrameworkNotice.BackgroundColor3 = Color3.fromRGB(120, 30, 25);
        FrameworkNotice.BackgroundTransparency = 0.15;
        FrameworkNotice.TextColor3 = Color3_new_ret;
        FrameworkNotice.TextScaled = true;
        FrameworkNotice.Font = Enum.Font.GothamBold;
        FrameworkNotice.ZIndex = 50;
        FrameworkNotice.Parent = shared_UIConstants.FRAME_SERVERLIST;
    end;

    FrameworkNotice.Text = Attribute;
    FrameworkNotice.Visible = true;
end;

local function FrameworkUI() -- Line: 613
    -- upvalues: Remotes (copy), AddSouthAmerica (copy), ShowNotice (copy), PlatformInfo (copy)
    if Remotes:GetAttribute("ServerFrameworkOn") ~= true then
        return;
    end;

    AddSouthAmerica();
    ShowNotice();
    task.spawn(PlatformInfo.Report);
end;

if Remotes:GetAttribute("ServerFrameworkOn") == true then
    AddSouthAmerica();
    ShowNotice();
    task.spawn(PlatformInfo.Report);
end;

Remotes:GetAttributeChangedSignal("ServerFrameworkOn"):Connect(FrameworkUI);
Remotes:GetAttributeChangedSignal("ServerListNotice"):Connect(ShowNotice);
local success, result = pcall(function() -- Line: 625
    -- upvalues: LocalizationService (copy), LocalPlayer (copy)
    return LocalizationService:GetCountryRegionForPlayerAsync(LocalPlayer);
end);
playerRegion = success and result and result or "US";

for i, v in pairs(RegionModule.Regions) do
    if table.find(v, playerRegion) then
        local v222 = i == "SA" and Remotes:GetAttribute("ServerFrameworkOn") == true and "SA" or RegionModule.CombinedRegions[i];
        script:SetAttribute("SelectedRegion", v222 or "NA");
    end;
end;

while true do
    task.wait(7);

    if u4 then
        task.cancel(u4);
    end;

    if shared.FetchedServers then
        local u223 = true;
        u4 = task.defer(function() -- Line: 404
            -- upvalues: u2 (ref), u223 (copy), u1 (ref), CalculateTagsRaw (copy), u16 (copy), SoundModule (copy), ToggleSelectServer (copy), ToggleServerFrameHover (copy), UpdateServerList (copy)
            local shared_UIConstants2 = shared.UIConstants;

            if not shared_UIConstants2 then
                return;
            end;

            local v224 = u2;
            local v225;

            if u223 then
                v225 = shared_UIConstants2.SERVERLIST_SCROLLFRAME.CanvasPosition or nil;
            else
                v225 = nil;
            end;

            for _, v in pairs(u1) do
                if v then
                    v:Disconnect();
                end;
            end;

            u1 = {};

            for _, child in pairs(shared_UIConstants2.SERVERLIST_SCROLLFRAME:GetChildren()) do
                if child:IsA("TextButton") and not child.Name:find("Template") then
                    child:Destroy();
                end;
            end;

            local v226 = {};
            local v227 = {};

            for i, v in pairs(shared.FetchedServers) do
                if type(v) == "table" then
                    local v228, v229 = CalculateTagsRaw(v);
                    local IsModded = v228.IsModded;

                    if not IsModded then
                        if v228.GameMode == "SURVIVAL" then
                            IsModded = false;
                        else
                            IsModded = v228.GameMode ~= "ZOMBIE";
                        end;
                    end;

                    v228.IsModded = IsModded;
                    v228.IsPVP = v228.GameMode ~= "CREATIVE";
                    v228.HasTeams = not u16[v228.GameMode];
                    local v230;

                    if type(v[13]) == "table" then
                        v230 = v[13].Branch ~= nil;
                    else
                        v230 = false;
                    end;

                    if not (v[3] ~= script:GetAttribute("SelectedRegion") and not v230 or (table.find(v226, i) or not v) or ((v[6] or {}).ServerType == "GunGame" or script:GetAttribute("HideFull") and v229 <= v[4] or script:GetAttribute("HideEmpty") and v[4] <= 0)) then
                        local Platform = v228.Platform;
                        local Attribute = script:GetAttribute("SelectedPlatform");

                        if Attribute ~= "Mobile" and Attribute ~= "Console" then
                            Attribute = nil;
                        end;

                        if Platform == Attribute or v230 then
                            local Attribute2 = script:GetAttribute("SelectedCategory");

                            if Attribute2 == "Vanilla" then
                                if v228.IsModded and not v230 then
                                    table.insert(v227, i);
                                else
                                    table.insert(v226, i);
                                end;
                            elseif Attribute2 == "Modded" then
                                if v228.IsModded or v230 then
                                    table.insert(v226, i);
                                else
                                    table.insert(v227, i);
                                end;
                            elseif Attribute2 ~= "Community" then
                                if Attribute2 ~= "History" then
                                    if Attribute2 ~= "Friends" then
                                        if Attribute2 ~= "Favorited" then
                                            if Attribute2 ~= "Trading" then
                                                table.insert(v226, i);
                                            end;
                                        end;
                                    end;
                                end;
                            end;
                        end;
                    end;
                end;
            end;

            shared_UIConstants2.SERVERLIST_SCROLLFRAME.CanvasSize = UDim2.new(0, 0, 1, 0);
            shared_UIConstants2.SERVERLIST_SCROLLFRAME.Template.Visible = true;
            local AbsoluteSize = shared_UIConstants2.SERVERLIST_SCROLLFRAME.Template.AbsoluteSize;
            shared_UIConstants2.SERVERLIST_SCROLLFRAME.Template.Visible = false;
            local UIListLayout = shared_UIConstants2.SERVERLIST_SCROLLFRAME:FindFirstChild("UIListLayout");

            if #v227 > 0 and #v226 + #v227 <= 8 then
                table.move(v227, 1, #v227, #v226 + 1, v226);
            end;

            shared_UIConstants2.SERVERLIST_SCROLLFRAME.Fetching.Visible = #v226 <= 0;
            table.sort(v226, function(p231, p232) -- Line: 463
                local v233 = shared.FetchedServers[p231];
                local v234 = shared.FetchedServers[p232];
                local v235 = v233[13];
                local v236 = v234[13];

                if type(v235) == "table" and type(v236) == "table" then
                    return (v235.Order or 0) < (v236.Order or 0);
                end;

                local v237;

                if v233[6].IsTest == true then
                    v237 = true;
                elseif tonumber(p231) < tonumber(p232) then
                    v237 = v234[6].IsTest ~= true;
                else
                    v237 = false;
                end;

                return v237;
            end);
            UDim2.new(0, UIListLayout.AbsoluteContentSize.X, 0, UIListLayout.AbsoluteContentSize.Y);

            for _, v in pairs(v226) do
                local u238 = shared_UIConstants2.SERVERLIST_SCROLLFRAME:FindFirstChild(shared.FetchedServers[v][5] and "TemplateVIP" or "Template"):Clone();
                u238.Name = "Server" .. v;
                u238.Parent = shared_UIConstants2.SERVERLIST_SCROLLFRAME;
                u238.Visible = true;
                u238.Size = UDim2.new(0, AbsoluteSize.X, 0, AbsoluteSize.Y);
                table.insert(u1, u238.MouseButton1Click:Connect(function() -- Line: 481
                    -- upvalues: SoundModule (ref), u238 (copy), ToggleSelectServer (ref), v (copy)
                    SoundModule.PlaySound("Click");

                    if u238:GetAttribute("IsVIP") and not shared.HasVIP then
                        return;
                    end;

                    ToggleSelectServer(v, true);
                end));
                table.insert(u1, u238.MouseEnter:Connect(function() -- Line: 486
                    -- upvalues: SoundModule (ref), ToggleServerFrameHover (ref), u238 (copy)
                    SoundModule.PlaySound("Hover");
                    ToggleServerFrameHover(u238, true);
                end));
                table.insert(u1, u238.MouseLeave:Connect(function() -- Line: 490
                    -- upvalues: ToggleServerFrameHover (ref), u238 (copy)
                    ToggleServerFrameHover(u238, false);
                end));
            end;

            shared_UIConstants2.SERVERLIST_SCROLLFRAME.CanvasSize = UDim2.new(0, 0, 0, UIListLayout.AbsoluteContentSize.Y + UIListLayout.Padding.Offset);

            if v225 then
                shared_UIConstants2.SERVERLIST_SCROLLFRAME.CanvasPosition = v225;
            end;

            UpdateServerList();
            u2 = nil;
            ToggleSelectServer(v224, true);
        end);
    end;
end;