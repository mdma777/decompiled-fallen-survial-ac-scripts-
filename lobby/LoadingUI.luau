-- Players.Togglewidget0157.PlayerGui.MainMenu.Loading.LoadingUI
-- Decompiled with Potassium's decompiler.

local Players = game:GetService("Players");
local ReplicatedStorage = game:GetService("ReplicatedStorage");
local TweenService = game:GetService("TweenService");
local Vector2_new_ret = Vector2.new(1920, 1080);
local u1 = {
    Default = "SURVIVAL",
    Survival = "SURVIVAL",
    Zombie = "ZOMBIES",
    Combat = "COMBAT",
    Build = "BUILD",
    GunGame = "GUN GAME"
};
local u2 = {
    Vanilla = Color3.fromRGB(70, 70, 74),
    Modded = Color3.fromRGB(226, 122, 36),
    Rate = Color3.fromRGB(204, 52, 46),
    Team = Color3.fromRGB(104, 62, 196),
    Pvp = Color3.fromRGB(212, 160, 30),
    Vip = Color3.fromRGB(196, 160, 0),
    Official = Color3.fromRGB(44, 108, 178),
    Mobile = Color3.fromRGB(28, 150, 138),
    Console = Color3.fromRGB(58, 148, 64)
};
local u3 = {
    MODE_NAMES = u1
};
local u4 = {
    Default = true,
    Survival = true,
    Zombie = true
};
local u5 = {
    Combat = true,
    Build = true,
    GunGame = true
};
local u6 = {
    Build = true
};

function u3.ServerTags(p7: table) -- Line: 53
    -- upvalues: u4 (copy), u5 (copy), u6 (copy)
    local v8 = tostring(p7.Mode or "Default");
    local v9 = tonumber(p7.Rate) or 1;
    local v10 = v9 > 1 and true or not u4[v8];
    local v11 = {};

    if p7.Official ~= false then
        table.insert(v11, { "OFFICIAL", "Official" });
    end;

    if p7.Platform == "Mobile" or p7.Platform == "Console" then
        local v12 = { `{string.upper(p7.Platform)} ONLY`, p7.Platform };
        table.insert(v11, v12);
    end;

    table.insert(v11, { v10 and "MODDED" or "VANILLA", v10 and "Modded" or "Vanilla" });

    if u4[v8] then
        local v13 = { `{v9}X`, "Rate" };
        table.insert(v11, v13);
    end;

    if not u5[v8] then
        local v14 = tonumber(p7.TeamSize) or 0;
        local v15 = { v14 <= 0 and "NO TEAM LIMIT" or `MAX TEAM: {v14}`, "Team" };
        table.insert(v11, v15);
    end;

    if (tonumber(p7.Hours) or 0) > 0 then
        local v16 = { `HOUR LIMIT: {p7.Hours}`, "Team" };
        table.insert(v11, v16);
    end;

    if not u6[v8] then
        table.insert(v11, { "PVP", "Pvp" });
    end;

    if p7.VipOnly then
        table.insert(v11, { "VIP ONLY", "Vip" });
    end;

    return v11;
end;

local function alive(p17: userdata) -- Line: 74
    return p17.Parent ~= nil;
end;

local function fitToScreen(u18: userdata) -- Line: 78
    -- upvalues: Vector2_new_ret (copy)
    local u19 = {};

    for _, child in u18:GetChildren() do
        if child:IsA("GuiObject") and child:GetAttribute("RefAnchor") then
            table.insert(u19, child);
        end;
    end;

    local function layout() -- Line: 85
        -- upvalues: u18 (copy), Vector2_new_ret (ref), u19 (copy)
        local AbsoluteSize = u18.AbsoluteSize;

        if AbsoluteSize.X < 2 or AbsoluteSize.Y < 2 then
            local workspace_CurrentCamera = workspace.CurrentCamera;
            AbsoluteSize = workspace_CurrentCamera and workspace_CurrentCamera.ViewportSize or Vector2_new_ret;
        end;

        local math_min_ret = math.min(AbsoluteSize.X / Vector2_new_ret.X, AbsoluteSize.Y / Vector2_new_ret.Y);
        local math_clamp_ret = math.clamp(math_min_ret, 0.35, 3);

        for _, v in u19 do
            local Attribute = v:GetAttribute("RefAnchor");
            local v20 = v:GetAttribute("RefOffset") or Vector2.zero;
            local RefScale = v:FindFirstChild("RefScale");

            if RefScale then
                RefScale.Scale = math_clamp_ret;
            end;

            v.Position = UDim2.new(Attribute.X, v20.X * math_clamp_ret, Attribute.Y, v20.Y * math_clamp_ret);

            if v:GetAttribute("FullWidth") then
                v.Size = UDim2.new(1 / math_clamp_ret, 0, 0, v:GetAttribute("RefHeight") or v.Size.Y.Offset);
            end;
        end;
    end;

    layout();
    u18:GetPropertyChangedSignal("AbsoluteSize"):Connect(layout);

    for _, v in u19 do
        v:GetAttributeChangedSignal("RefOffset"):Connect(layout);
    end;

    local workspace_CurrentCamera = workspace.CurrentCamera;

    if workspace_CurrentCamera then
        workspace_CurrentCamera:GetPropertyChangedSignal("ViewportSize"):Connect(layout);
    end;
end;

local function scaleOf(p21: userdata?) -- Line: 118
    local v22 = 1;

    while p21 do
        local v23 = p21:FindFirstChildOfClass("UIScale");

        if v23 then
            v22 = v22 * v23.Scale;
        end;

        p21 = p21.Parent;
    end;

    return v22;
end;

local function fitFringes(u24: userdata) -- Line: 130
    local Info = u24:FindFirstChild("Info");

    if Info then
        Info = Info:FindFirstChild("Columns");
    end;

    if not Info then
        return;
    end;

    for _, child in Info:GetChildren() do
        local Box = child:FindFirstChild("Box");
        local Fringe = child:FindFirstChild("Fringe");

        if Box and (Fringe and (Box:IsA("GuiObject") and Fringe:IsA("GuiObject"))) then
            local u25 = Fringe:GetAttribute("Bleed") or Vector2.new(24, 15);

            local function follow() -- Line: 140
                -- upvalues: Box (copy), Fringe (copy), u25 (copy)
                local AbsoluteSize = Box.AbsoluteSize;
                local v26 = Box;
                local v27 = 1;

                while v26 do
                    local v28 = v26:FindFirstChildOfClass("UIScale");

                    if v28 then
                        v27 = v27 * v28.Scale;
                    end;

                    v26 = v26.Parent;
                end;

                local v29 = AbsoluteSize / math.max(v27, 0.001);
                Fringe.Size = UDim2.fromOffset(v29.X + u25.X * 2, v29.Y + u25.Y * 2);
                Fringe.Position = UDim2.fromOffset(Box.Position.X.Offset - u25.X, Box.Position.Y.Offset - u25.Y);
            end;

            follow();
            Box:GetPropertyChangedSignal("AbsoluteSize"):Connect(follow);

            local function soon() -- Line: 148
                -- upvalues: follow (copy)
                task.defer(follow);
                task.delay(0.1, follow);
            end;

            Box.ChildAdded:Connect(soon);
            Box.ChildRemoved:Connect(soon);
            local Value = Box:FindFirstChild("Value");

            if Value then
                Value:GetPropertyChangedSignal("Text"):Connect(soon);
                Value:GetPropertyChangedSignal("TextBounds"):Connect(soon);
            end;

            local u30 = nil;
            u30 = game:GetService("RunService").Heartbeat:Connect(function() -- Line: 164
                -- upvalues: u24 (copy), u30 (ref), follow (copy)
                if not u24.Parent then
                    u30:Disconnect();

                    return;
                end;

                if u24:IsA("ScreenGui") and not u24.Enabled then
                    return;
                end;

                follow();
            end);
        end;
    end;
end;

local function skipButton(p31: userdata) -- Line: 179
    local v32 = p31:FindFirstChild("Skip") or p31:FindFirstChild("LeaveQueue");

    if v32 and v32:IsA("GuiButton") then
        return v32;
    end;

    return nil;
end;

local function centreStatus(p33: userdata) -- Line: 187
    local Title = p33:FindFirstChild("Title");
    local Load = p33:FindFirstChild("Load");

    if not (Title and (Load and (Title:IsA("TextLabel") and Load:IsA("TextLabel")))) then
        return;
    end;

    local u34 = { Title, Load };
    local LoadExtra = p33:FindFirstChild("LoadExtra");

    if LoadExtra and LoadExtra:IsA("TextLabel") then
        table.insert(u34, LoadExtra);
    end;

    local u35 = p33:FindFirstChild("Skip") or p33:FindFirstChild("LeaveQueue");

    if not (u35 and u35:IsA("GuiButton")) then
        u35 = nil;
    end;

    local u36;

    if u35 then
        u36 = u35:GetAttribute("FollowStatus");
    else
        u36 = u35;
    end;

    for _, v in u34 do
        v.TextXAlignment = Enum.TextXAlignment.Center;
    end;

    local function fit() -- Line: 202
        -- upvalues: Title (copy), u34 (copy), u35 (copy), u36 (copy)
        local v37 = Title;
        local v38 = 1;

        while v37 do
            local v39 = v37:FindFirstChildOfClass("UIScale");

            if v39 then
                v38 = v38 * v39.Scale;
            end;

            v37 = v37.Parent;
        end;

        local math_max_ret = math.max(v38, 0.001);
        local v40 = 0;

        for _, v in u34 do
            v40 = math.max(v40, v.TextBounds.X);
        end;

        local v41 = math.ceil(v40 / math_max_ret / 24) * 24 + 4;

        for _, v in u34 do
            v.Size = UDim2.fromOffset(v41, v.Size.Y.Offset);
        end;

        if u35 and type(u36) == "number" then
            local X = (Title:GetAttribute("RefOffset") or Vector2.new(-90, 0)).X;
            local v42 = u35:GetAttribute("RefOffset") or Vector2.zero;
            local v43 = X - v41 - u36;

            if v42.X ~= v43 then
                u35:SetAttribute("RefOffset", Vector2.new(v43, v42.Y));
            end;
        end;
    end;

    local u44 = false;

    local function v45() -- Line: 223
        -- upvalues: u44 (ref), fit (copy)
        if u44 then
            return;
        end;

        u44 = true;
        task.defer(function() -- Line: 228
            -- upvalues: u44 (ref), fit (ref)
            u44 = false;
            fit();
        end);
    end;

    fit();

    for _, v in u34 do
        v:GetPropertyChangedSignal("Text"):Connect(v45);
        v:GetPropertyChangedSignal("TextBounds"):Connect(v45);
    end;
end;

local function skipHover(p46: userdata) -- Line: 241
    -- upvalues: TweenService (copy)
    local v47 = p46:FindFirstChild("Skip") or p46:FindFirstChild("LeaveQueue");

    if not (v47 and v47:IsA("GuiButton")) then
        v47 = nil;
    end;

    local u48;

    if v47 then
        u48 = v47:FindFirstChild("Fringe");
    else
        u48 = v47;
    end;

    if not u48 then
        return;
    end;

    local ImageColor3 = u48.ImageColor3;
    local u49 = ImageColor3:Lerp(Color3.new(1, 1, 1), 0.14);
    v47.MouseEnter:Connect(function() -- Line: 249
        -- upvalues: TweenService (ref), u48 (copy), u49 (copy)
        TweenService:Create(u48, TweenInfo.new(0.12), {
            ImageColor3 = u49
        }):Play();
    end);
    v47.MouseLeave:Connect(function() -- Line: 252
        -- upvalues: TweenService (ref), u48 (copy), ImageColor3 (copy)
        TweenService:Create(u48, TweenInfo.new(0.12), {
            ImageColor3 = ImageColor3
        }):Play();
    end);
end;

function u3.ShowServer(p50: userdata, p51: table) -- Line: 259
    -- upvalues: u2 (copy)
    local Info = p50:FindFirstChild("Info");
    local u52;

    if Info then
        u52 = Info:FindFirstChild("Columns");
    else
        u52 = Info;
    end;

    if not u52 then
        return;
    end;

    local function setValue(p53: string, p54: string?) -- Line: 265
        -- upvalues: u52 (copy)
        local v55 = u52:FindFirstChild(p53) and u52[p53]:FindFirstChild("Box");

        if v55 then
            v55 = v55:FindFirstChild("Value");
        end;

        if v55 and p54 then
            v55.Text = p54;
        end;
    end;

    local v56 = p51.Name and Info:FindFirstChild("ServerName");

    if v56 then
        v56.Text = string.upper(p51.Name == "" and "FALLEN SERVER" or p51.Name);
    end;

    local Players2 = p51.Players;
    local v57 = u52:FindFirstChild("Players") and u52.Players:FindFirstChild("Box");

    if v57 then
        v57 = v57:FindFirstChild("Value");
    end;

    if v57 and Players2 then
        v57.Text = Players2;
    end;

    local Mode = p51.Mode;
    local v58 = u52:FindFirstChild("Mode") and u52.Mode:FindFirstChild("Box");

    if v58 then
        v58 = v58:FindFirstChild("Value");
    end;

    if v58 and Mode then
        v58.Text = Mode;
    end;

    local Map = p51.Map;
    local v59 = u52:FindFirstChild("Map") and u52.Map:FindFirstChild("Box");

    if v59 then
        v59 = v59:FindFirstChild("Value");
    end;

    if v59 and Map then
        v59.Text = Map;
    end;

    local Templates = p50:FindFirstChild("Templates");
    local v60 = u52:FindFirstChild("Tags") and u52.Tags:FindFirstChild("Box");

    if Templates then
        Templates = Templates:FindFirstChild("Chip");
    end;

    if p51.Tags and (v60 and Templates) then
        local v61 = {};

        for _, v in p51.Tags do
            local v62 = tostring(v[1]);
            table.insert(v61, v62);
        end;

        local table_concat_ret = table.concat(v61, "|");

        if v60:GetAttribute("Shown") == table_concat_ret then
            return;
        end;

        v60:SetAttribute("Shown", table_concat_ret);

        for _, child in v60:GetChildren() do
            if child:IsA("TextLabel") then
                child:Destroy();
            end;
        end;

        for i, v in p51.Tags do
            local v63;

            if typeof(v[2]) == "Color3" then
                v63 = v[2];
            else
                v63 = u2[v[2]] or u2.Vanilla;
            end;

            local v64 = Templates:Clone();
            v64.Text = v[1];
            v64.BackgroundColor3 = v63;
            local StyleEdge = v64:FindFirstChild("StyleEdge");

            if StyleEdge then
                StyleEdge.Color = v63:Lerp(Color3.new(1, 1, 1), 0.38);
            end;

            v64.LayoutOrder = i;
            v64.Visible = true;
            v64.Parent = v60;
        end;
    end;
end;

local function fillInfo(u65: userdata) -- Line: 317
    -- upvalues: u3 (copy), Players (copy), u1 (copy), ReplicatedStorage (copy)
    local function players() -- Line: 318
        -- upvalues: u3 (ref), u65 (copy), Players (ref)
        u3.ShowServer(u65, {
            Players = `{#Players:GetPlayers()}/{Players.MaxPlayers}`
        });
    end;

    u3.ShowServer(u65, {
        Players = `{#Players:GetPlayers()}/{Players.MaxPlayers}`
    });
    Players.PlayerAdded:Connect(players);
    Players.PlayerRemoving:Connect(function() -- Line: 323
        -- upvalues: players (copy)
        task.defer(players);
    end);
    u3.ShowServer(u65, {
        Map = "PROCEDURAL MAP"
    });

    local function fromValues(u66: userdata) -- Line: 328
        -- upvalues: u3 (ref), u65 (copy), u1 (ref)
        local function get(p67: string, p68: any) -- Line: 329
            -- upvalues: u66 (copy)
            local v69 = u66:FindFirstChild(p67);

            if v69 and v69:IsA("ValueBase") then
                return v69.Value;
            end;

            return p68;
        end;

        local ServerType = u66:FindFirstChild("ServerType");
        local v70 = not (ServerType and ServerType:IsA("ValueBase")) and "Default" or ServerType.Value;
        local v71 = tostring(v70);
        local ShowServer = u3.ShowServer;
        local v72 = {};
        local ServerName = u66:FindFirstChild("ServerName");
        local v73 = not (ServerName and ServerName:IsA("ValueBase")) and "" or ServerName.Value;
        v72.Name = tostring(v73);
        v72.Mode = u1[v71] or string.upper(v71);
        local ServerTags = u3.ServerTags;
        local v74 = {
            Mode = v71
        };
        local CraftSpeedMult = u66:FindFirstChild("CraftSpeedMult");
        v74.Rate = not (CraftSpeedMult and CraftSpeedMult:IsA("ValueBase")) and 1 or CraftSpeedMult.Value;
        local Attribute = u66:GetAttribute("TeamLimit");

        if not Attribute then
            local TeamSize = u66:FindFirstChild("TeamSize");
            Attribute = not (TeamSize and TeamSize:IsA("ValueBase")) and 0 or TeamSize.Value;
        end;

        v74.TeamSize = Attribute;
        v74.Platform = u66:GetAttribute("Platform");
        v72.Tags = ServerTags(v74);
        ShowServer(u65, v72);
    end;

    task.spawn(function() -- Line: 342
        -- upvalues: ReplicatedStorage (ref), u65 (copy), fromValues (copy)
        local Values = ReplicatedStorage:WaitForChild("Values", 60);

        if not Values or u65.Parent == nil then
            return;
        end;

        for _, v in { "ServerName", "ServerType", "TeamSize", "CraftSpeedMult" } do
            local v75 = Values:WaitForChild(v, 10);

            if v75 and v75:IsA("ValueBase") then
                v75.Changed:Connect(function() -- Line: 350
                    -- upvalues: fromValues (ref), Values (copy)
                    fromValues(Values);
                end);
            end;
        end;

        Values:GetAttributeChangedSignal("Platform"):Connect(function() -- Line: 356
            -- upvalues: fromValues (ref), Values (copy)
            fromValues(Values);
        end);
        fromValues(Values);
    end);
end;

local function fitTip(u76: userdata, u77: userdata) -- Line: 370
    u77.TextScaled = true;
    u77.TextWrapped = true;
    local v78 = u77:FindFirstChildOfClass("UITextSizeConstraint");

    if not v78 then
        v78 = Instance.new("UITextSizeConstraint");
        v78.MaxTextSize = math.max(u77.TextSize, 1);
        v78.Parent = u77;
    end;

    v78.MinTextSize = math.min(9, v78.MaxTextSize);
    local u79 = {};

    for _, v in { "Title", "Load", "LoadExtra" } do
        local v80 = u76:FindFirstChild(v);

        if v80 and v80:IsA("GuiObject") then
            table.insert(u79, v80);
        end;
    end;

    local v81 = u76:FindFirstChild("Skip") or u76:FindFirstChild("LeaveQueue");

    if not (v81 and v81:IsA("GuiButton")) then
        v81 = nil;
    end;

    if v81 then
        table.insert(u79, v81);
    end;

    local function u88() -- Line: 388
        -- upvalues: u77 (copy), u79 (copy)
        local v82 = u77;
        local v83 = 1;

        while v82 do
            local v84 = v82:FindFirstChildOfClass("UIScale");

            if v84 then
                v83 = v83 * v84.Scale;
            end;

            v82 = v82.Parent;
        end;

        local math_max_ret = math.max(v83, 0.001);
        local v85 = (1 / 0);

        for _, v in u79 do
            local Visible = v.Visible;

            if Visible then
                local v86 = v:IsA("TextLabel") and v.Text == "";
                Visible = not v86;
            end;

            if Visible then
                v85 = math.min(v85, v.AbsolutePosition.X);
            end;
        end;

        local v87 = v85 >= (1 / 0) and 1300 or math.min(1300, (v85 - u77.AbsolutePosition.X) / math_max_ret - 36);
        local math_floor_ret = math.floor(v87);
        local math_max_ret2 = math.max(math_floor_ret, 120);

        if u77.Size.X.Offset ~= math_max_ret2 then
            u77.Size = UDim2.new(0, math_max_ret2, u77.Size.Y.Scale, u77.Size.Y.Offset);
        end;
    end;

    local u89 = false;

    local function v90() -- Line: 405
        -- upvalues: u89 (ref), u76 (copy), u88 (copy)
        if u89 then
            return;
        end;

        u89 = true;
        task.defer(function() -- Line: 408
            -- upvalues: u89 (ref), u76 (ref), u88 (ref)
            u89 = false;

            if u76.Parent ~= nil then
                u88();
            end;
        end);
    end;

    u88();
    u76:GetPropertyChangedSignal("AbsoluteSize"):Connect(v90);
    u77:GetPropertyChangedSignal("AbsolutePosition"):Connect(v90);

    for _, v in u79 do
        v:GetPropertyChangedSignal("AbsolutePosition"):Connect(v90);
        v:GetPropertyChangedSignal("Visible"):Connect(v90);

        if v:IsA("TextLabel") then
            v:GetPropertyChangedSignal("Text"):Connect(v90);
        end;
    end;
end;

local function runTips(u91: userdata) -- Line: 423
    -- upvalues: fitTip (copy), TweenService (copy)
    local Bar = u91:FindFirstChild("Bar");

    if Bar then
        Bar = Bar:FindFirstChild("Tip");
    end;

    local string_split = string.split;
    local v92 = u91:GetAttribute("Tips") or "";
    local u93 = string_split(tostring(v92), "|");

    if not (Bar and (#u93 ~= 0 and u93[1] ~= "")) then
        return;
    end;

    if Bar:IsA("TextLabel") then
        fitTip(u91, Bar);
    end;

    local math_random_ret = math.random(#u93);
    Bar.Text = string.upper(u93[math_random_ret]);
    task.spawn(function() -- Line: 435
        -- upvalues: u91 (copy), TweenService (ref), Bar (copy), math_random_ret (ref), u93 (copy)
        while true do
            local v94;

            if true then
                if u91.Parent == nil then
                    v94 = false;
                else
                    v94 = true;
                end;
            end;

            if not v94 then
                break;
            end;

            task.wait(8);
            local v95;

            if u91.Parent == nil then
                v95 = false;
            else
                v95 = true;
            end;

            if not v95 then
                break;
            end;

            TweenService:Create(Bar, TweenInfo.new(0.35), {
                TextTransparency = 1
            }):Play();
            task.wait(0.35);
            math_random_ret = math_random_ret % #u93 + 1;
            Bar.Text = string.upper(u93[math_random_ret]);
            TweenService:Create(Bar, TweenInfo.new(0.35), {
                TextTransparency = 0
            }):Play();
        end;
    end);
end;

local function runPictures(u96: userdata) -- Line: 450
    -- upvalues: TweenService (copy)
    local BG = u96:FindFirstChild("BG");
    local u97;

    if BG then
        u97 = BG:FindFirstChild("Background");
    else
        u97 = BG;
    end;

    if BG then
        BG = BG:FindFirstChild("Background2");
    end;

    local v98;

    if u97 then
        v98 = u97:GetAttribute("Choices");
    else
        v98 = u97;
    end;

    if not (u97 and (BG and type(v98) == "string")) then
        return;
    end;

    local string_split_ret = string.split(v98, ",");

    if #string_split_ret < 2 then
        return;
    end;

    task.spawn(function() -- Line: 462
        -- upvalues: u96 (copy), u97 (copy), string_split_ret (copy), BG (copy), TweenService (ref)
        while u96.Parent ~= nil do
            task.wait(7);

            if u96.Parent == nil then
                break;
            end;

            local Image = u97.Image;
            local v99 = Image;

            for i = 1, 10 do
                v99 = string_split_ret[math.random(#string_split_ret)];

                if v99 ~= Image then
                    break;
                end;

                local _ = i;
            end;

            BG.Image = Image;
            BG.ImageTransparency = 0;
            u97.Image = v99;
            TweenService:Create(BG, TweenInfo.new(1.2, Enum.EasingStyle.Sine), {
                ImageTransparency = 1
            }):Play();
        end;
    end);
end;

function u3.Init(p100: userdata, p101: table?) -- Line: 486
    -- upvalues: fitToScreen (copy), fitFringes (copy), centreStatus (copy), skipHover (copy), fillInfo (copy), runTips (copy), runPictures (copy)
    local v102 = p101 or {};

    if p100:GetAttribute("LoadingUIReady") then
        return;
    end;

    p100:SetAttribute("LoadingUIReady", true);
    fitToScreen(p100);
    fitFringes(p100);
    centreStatus(p100);
    skipHover(p100);

    for _, v in { "Load" } do
        local u103 = p100:FindFirstChild(v);

        if u103 and u103:IsA("TextLabel") then
            local function upper() -- Line: 502
                -- upvalues: u103 (copy)
                if u103.RichText and u103.Text:find("<") then
                    return;
                end;

                local string_upper_ret = string.upper(u103.Text);

                if u103.Text ~= string_upper_ret then
                    u103.Text = string_upper_ret;
                end;
            end;

            if not (u103.RichText and u103.Text:find("<")) then
                local string_upper_ret = string.upper(u103.Text);

                if u103.Text ~= string_upper_ret then
                    u103.Text = string_upper_ret;
                end;
            end;

            u103:GetPropertyChangedSignal("Text"):Connect(upper);
        end;
    end;

    if v102.Info ~= "Manual" then
        fillInfo(p100);
    end;

    runTips(p100);
    runPictures(p100);
end;

return u3;