-- Players.Togglewidget0157.PlayerScripts.HomingLauncherController
-- Decompiled with Potassium's decompiler.

local Players = game:GetService("Players");
local RunService = game:GetService("RunService");
local ReplicatedStorage = game:GetService("ReplicatedStorage");
local Lighting = game:GetService("Lighting");
local SoundService = game:GetService("SoundService");
local ContextActionService = game:GetService("ContextActionService");
local ClientSignals = ReplicatedStorage:WaitForChild("ClientSignals");
local Modules = ReplicatedStorage:WaitForChild("Modules");
local Bases = workspace:WaitForChild("Bases");
local Monuments = workspace:WaitForChild("Monuments");
local VFX = workspace:WaitForChild("VFX");
local VFX2 = ReplicatedStorage:WaitForChild("VFX");
local ToolInfo = require(Modules:WaitForChild("ToolInfo"));
local BenchInfo = require(Modules:WaitForChild("BenchInfo"));
local u1 = require(Modules:WaitForChild("AssetContainer"))();
local HomingLauncher = ClientSignals:WaitForChild("HomingLauncher");
local Homing = ToolInfo["Verba Manpad"].Homing;
local math_rad_ret = math.rad(Homing.LockCone);
local math_cos_ret = math.cos(math_rad_ret);
local math_rad_ret2 = math.rad(Homing.LockCone * 1.6);
local math_cos_ret2 = math.cos(math_rad_ret2);
local math_rad_ret3 = math.rad(Homing.HoldCone);
local math_cos_ret3 = math.cos(math_rad_ret3);
local Color3_fromRGB_ret = Color3.fromRGB(235, 235, 235);
local X = Enum.KeyCode.X;
local u2 = {};
local u3 = {};
local u4 = { "NVGVignette", "NVGFilmGrain", "NVGStencil" };
local u5 = { 0.96, 1.06 };
local u6 = {
    {
        Lighting,
        {
            ExposureCompensation = -1.6
        }
    }
};
local u7 = {
    {
        Lighting,
        { "Brightness", "OutdoorAmbient" }
    },
    { "Atmosphere", { "Density", "Haze", "Glare" } }
};
local u8 = { 3, 9 };
local u9 = { 28, 240 };

for i, v in BenchInfo do
    if type(v) == "table" and v.Type == "Vehicle" then
        table.insert(u2, i);
        u3[i] = v.Helicopter == true;
    end;
end;

local LocalPlayer = Players.LocalPlayer;
local u10 = "Idle";
local u11 = nil;
local u12 = nil;
local u13 = 0;
local u14 = 0;
local u15 = 0;
local u16 = 0;
local u17 = 0;
local u18 = {};
local u19 = {};
local u20 = nil;
local u21 = {};
local u22 = false;
local u23 = false;
local u24 = nil;
local u25 = false;
local u26 = 0;
local u27 = {};
local RaycastParams_new_ret = RaycastParams.new();
RaycastParams_new_ret.FilterType = Enum.RaycastFilterType.Include;
RaycastParams_new_ret.FilterDescendantsInstances = { Bases, Monuments, workspace.Terrain };
RaycastParams_new_ret.IgnoreWater = true;
local Sound = Instance.new("Sound");
Sound.Name = "VerbaAcquiring";
Sound.SoundId = "rbxassetid://93754842653930";
Sound.Looped = true;
Sound.Volume = 0.45;
Sound.SoundGroup = SoundService:FindFirstChild("General");
Sound.Parent = SoundService;
local Sound2 = Instance.new("Sound");
Sound2.Name = "VerbaLocked";
Sound2.SoundId = "rbxassetid://129057547965864";
Sound2.Looped = true;
Sound2.Volume = 0.5;
Sound2.SoundGroup = Sound.SoundGroup;
Sound2.Parent = SoundService;
local ColorCorrectionEffect = Instance.new("ColorCorrectionEffect");
ColorCorrectionEffect.Name = "ThermalColour";
ColorCorrectionEffect.Archivable = false;
ColorCorrectionEffect.Saturation = -1;
ColorCorrectionEffect.Contrast = 0.6;
ColorCorrectionEffect.Brightness = -0.02;
ColorCorrectionEffect.TintColor = Color3.new(1, 1, 1);
ColorCorrectionEffect.Enabled = false;
ColorCorrectionEffect.Parent = Lighting;
local BlurEffect = Instance.new("BlurEffect");
BlurEffect.Name = "ThermalBlur";
BlurEffect.Archivable = false;
BlurEffect.Size = 2.5;
BlurEffect.Enabled = false;
BlurEffect.Parent = Lighting;

local function controller() -- Line: 163
    -- upvalues: LocalPlayer (copy)
    local Character = LocalPlayer.Character;

    if Character then
        Character = Character:FindFirstChild("ViewmodelController");
    end;

    return Character;
end;

local function lookInstance(p28) -- Line: 168
    -- upvalues: Lighting (copy)
    if typeof(p28[1]) == "Instance" then
        return p28[1];
    end;

    return Lighting:FindFirstChild(p28[1]);
end;

local function holdThermalLook() -- Line: 172
    -- upvalues: u6 (copy), Lighting (copy)
    for _, v in u6 do
        local v29;

        if typeof(v[1]) == "Instance" then
            v29 = v[1];
        else
            v29 = Lighting:FindFirstChild(v[1]);
        end;

        if v29 then
            for i, v2 in v[2] do
                if math.abs(v29[i] - v2) > 0.0001 then
                    v29[i] = v2;
                end;
            end;
        end;
    end;
end;

local function restoreThermalLook() -- Line: 184
    -- upvalues: u6 (copy), Lighting (copy)
    for _, v in u6 do
        local v30;

        if typeof(v[1]) == "Instance" then
            v30 = v[1];
        else
            v30 = Lighting:FindFirstChild(v[1]);
        end;

        if v30 then
            for i in v[2] do
                local Attribute = v30:GetAttribute(i);

                if Attribute ~= nil then
                    v30[i] = Attribute;
                end;
            end;
        end;
    end;
end;

local function seatedIn(p31) -- Line: 198
    local Character = p31.Character;

    if Character then
        Character = Character:FindFirstChildOfClass("Humanoid");
    end;

    if Character then
        Character = Character.SeatPart;
    end;

    if Character then
        Character = Character.Parent;
    end;

    return Character;
end;

local function isAttackHeli(p32) -- Line: 206
    local Parent = p32.Parent;
    local v33;

    if p32.Name == "AttackHeli" and (Parent ~= nil and Parent.Name == "Events") then
        v33 = Parent.Parent == workspace;
    else
        v33 = false;
    end;

    return v33;
end;

local function isAircraft(p34) -- Line: 211
    -- upvalues: u3 (copy)
    local v35 = u3[p34.Name];

    if not v35 then
        if p34:GetAttribute("Helicopter") == true then
            v35 = true;
        else
            local Parent = p34.Parent;

            if p34.Name == "AttackHeli" and (Parent ~= nil and Parent.Name == "Events") then
                v35 = Parent.Parent == workspace;
            else
                v35 = false;
            end;
        end;
    end;

    return v35;
end;

local function isRunning(p36) -- Line: 215
    local Parent = p36.Parent;
    local v37;

    if p36.Name == "AttackHeli" and (Parent ~= nil and Parent.Name == "Events") then
        v37 = Parent.Parent == workspace;
    else
        v37 = false;
    end;

    if v37 then
        return (p36:GetAttribute("Health") or 0) > 0;
    end;

    if p36:GetAttribute("EngineRunning") == true then
        return true;
    end;

    local VehicleSeat = p36:FindFirstChild("VehicleSeat");
    local v38;

    if VehicleSeat == nil then
        v38 = false;
    else
        v38 = VehicleSeat:IsA("VehicleSeat") and VehicleSeat.Occupant ~= nil;
    end;

    return v38;
end;

local function scanVehicles() -- Line: 222
    -- upvalues: u18 (copy), Bases (copy), u2 (copy), Players (copy)
    table.clear(u18);

    for _, child in Bases:GetChildren() do
        local v39 = child;

        for _, v in u2 do
            local v40 = v39:FindFirstChild(v);

            if v40 then
                local v41 = v;

                for _, child2 in v40:GetChildren() do
                    if child2:IsA("Model") and child2.Name == v41 then
                        local v42 = child2.PrimaryPart or child2:FindFirstChild("Main");

                        if v42 then
                            u18[child2] = v42;
                        end;
                    end;
                end;
            end;
        end;
    end;

    local Events = workspace:FindFirstChild("Events");

    for _, v in not Events and {} or Events:GetChildren() do
        if v:IsA("Model") then
            local Parent = v.Parent;
            local v43;

            if v.Name == "AttackHeli" and (Parent ~= nil and Parent.Name == "Events") then
                v43 = Parent.Parent == workspace;
            else
                v43 = false;
            end;

            if v43 then
                local v44 = v.PrimaryPart or v:FindFirstChild("Main");

                if v44 then
                    u18[v] = v44;
                end;
            end;
        end;
    end;

    for _, v in Players:GetPlayers() do
        local Character = v.Character;

        if Character then
            Character = Character:FindFirstChildOfClass("Humanoid");
        end;

        if Character then
            Character = Character.SeatPart;
        end;

        if Character then
            Character = Character.Parent;
        end;

        if Character and (Character:GetAttribute("Helicopter") == true and not u18[Character]) then
            local v45 = Character.PrimaryPart or Character:FindFirstChild("Main");

            if v45 then
                u18[Character] = v45;
            end;
        end;
    end;
end;

local function aircraft(p46) -- Line: 260
    -- upvalues: LocalPlayer (copy), u18 (copy), u3 (copy), isRunning (copy), Homing (copy)
    local v47 = {};
    local Character = LocalPlayer.Character;

    if Character then
        Character = Character:FindFirstChildOfClass("Humanoid");
    end;

    if Character then
        Character = Character.SeatPart;
    end;

    if Character then
        Character = Character.Parent;
    end;

    for i, v in u18 do
        if i ~= Character and v.Parent then
            local v48 = u3[i.Name];

            if not v48 then
                if i:GetAttribute("Helicopter") == true then
                    v48 = true;
                else
                    local Parent = i.Parent;

                    if i.Name == "AttackHeli" and (Parent ~= nil and Parent.Name == "Events") then
                        v48 = Parent.Parent == workspace;
                    else
                        v48 = false;
                    end;
                end;
            end;

            if v48 and ((i:GetAttribute("Health") or 1) > 0 and (isRunning(i) and (v.Position - p46).Magnitude <= Homing.LockRange)) then
                table.insert(v47, { i, v });
            end;
        end;
    end;

    return v47;
end;

local function blocksView(p49) -- Line: 274
    -- upvalues: Monuments (copy), Bases (copy), BenchInfo (copy)
    if p49:IsA("Terrain") then
        return true;
    end;

    if p49:IsDescendantOf(Monuments) then
        return p49.CanCollide and p49.Transparency < 0.9;
    end;

    local Parent = p49.Parent;

    while Parent and (Parent ~= Bases and not BenchInfo[Parent.Name]) do
        Parent = Parent.Parent;
    end;

    local v50;

    if Parent then
        if Parent == Bases then
            v50 = false;
        else
            v50 = BenchInfo[Parent.Name];
        end;
    else
        v50 = Parent;
    end;

    if type(v50) == "table" and Parent.Name ~= "Wall Block" then
        return (v50.Type == "BasePart" or v50.Type == "Door") and true or Parent.Name:sub(1, 9) == "External ";
    end;

    return false;
end;

local function canSee(p51, p52, p53) -- Line: 288
    -- upvalues: RaycastParams_new_ret (copy), blocksView (copy)
    for i = 1, 8 do
        local v54 = p52 - p51;

        if v54.Magnitude < 0.5 then
            return true;
        end;

        local v55 = workspace:Raycast(p51, v54, RaycastParams_new_ret);

        if not v55 then
            return true;
        end;

        local Instance2 = v55.Instance;

        if not (p53 and Instance2:IsDescendantOf(p53)) and blocksView(Instance2) then
            return false;
        end;

        p51 = v55.Position + v54.Unit * 0.05;
        local _ = i;
    end;

    return true;
end;

local function paintMeter(p56, p57) -- Line: 304
    -- upvalues: Color3_fromRGB_ret (copy)
    local v58;

    if p57 then
        v58 = Color3_fromRGB_ret;
    else
        v58 = Color3.new(0, 0, 0);
    end;

    p56.BackgroundColor3 = v58;
    p56.BackgroundTransparency = p57 and 0 or 0.55;
end;

local function findSight() -- Line: 309
    -- upvalues: u20 (ref), LocalPlayer (copy), u25 (ref)
    if u20 and u20.Root.Parent then
        return u20;
    end;

    local v59 = LocalPlayer:FindFirstChildOfClass("PlayerGui");

    if v59 then
        v59 = v59:FindFirstChild("Main");
    end;

    if v59 then
        v59 = v59:FindFirstChild("ThermalSight");
    end;

    if not v59 then
        return nil;
    end;

    local View = v59.View;
    local LockBar = View.LockBar;
    local v60 = {};
    local v61 = {};
    v60[1] = LockBar["Wave" .. 1];
    v60[2] = LockBar["Wave" .. 2];
    v60[3] = LockBar["Wave" .. 3];
    v60[4] = LockBar["Wave" .. 4];
    v60[5] = LockBar["Wave" .. 5];
    v60[6] = LockBar["Wave" .. 6];
    v61[1] = LockBar["Segment" .. 1].Fill;
    v61[2] = LockBar["Segment" .. 2].Fill;
    v61[3] = LockBar["Segment" .. 3].Fill;
    v61[4] = LockBar["Segment" .. 4].Fill;
    v61[5] = LockBar["Segment" .. 5].Fill;
    v61[6] = LockBar["Segment" .. 6].Fill;
    local Text2 = View.Mode.Text2;
    Text2.Text = u25 and "BHOT" or "WHOT";
    u20 = {
        Lit = 0,
        Seeking = false,
        Mode = Text2,
        Root = v59,
        View = View,
        Grain = v59.Grain,
        FineGrain = v59.FineGrain,
        Range = View.Range.Text1,
        Boxes = v61,
        Wave = v60,
        Marks = v59.Marks,
        Pool = {}
    };

    return u20;
end;

local function mark(p62) -- Line: 331
    -- upvalues: u20 (ref)
    local Pool = u20.Pool;
    local v63 = Pool[p62];

    if v63 then
        return v63;
    end;

    local v64 = u20.Marks.MarkTemplate:Clone();
    v64.Name = "Mark";
    local v65 = {
        Arm = 0.26,
        Fade = 0,
        Frame = v64,
        Across = {},
        Down = {}
    };
    table.insert(v65.Across, v64["Across" .. 1]);
    table.insert(v65.Down, v64["Down" .. 1]);
    table.insert(v65.Across, v64["Across" .. 2]);
    table.insert(v65.Down, v64["Down" .. 2]);
    table.insert(v65.Across, v64["Across" .. 3]);
    table.insert(v65.Down, v64["Down" .. 3]);
    table.insert(v65.Across, v64["Across" .. 4]);
    table.insert(v65.Down, v64["Down" .. 4]);
    v64.Parent = u20.Marks;
    Pool[p62] = v65;

    return v65;
end;

local function setMark(p66, p67, p68) -- Line: 347
    if p67 ~= p66.Arm then
        p66.Arm = p67;

        for _, v in p66.Across do
            v.Size = UDim2.new(p67, 0, 0, 3);
        end;

        for _, v in p66.Down do
            v.Size = UDim2.new(0, 3, p67, 0);
        end;
    end;

    if p68 ~= p66.Fade then
        p66.Fade = p68;

        for _, v in { p66.Across, p66.Down } do
            for _, v2 in v do
                v2.BackgroundTransparency = p68;
            end;
        end;
    end;
end;

local u69 = setmetatable({}, {
    __mode = "k"
});

local function markSize(p70) -- Line: 369
    -- upvalues: u69 (copy)
    local v71 = u69[p70];

    if not v71 then
        local ExtentsSize = p70:GetExtentsSize();
        v71 = math.max(ExtentsSize.X, ExtentsSize.Y, ExtentsSize.Z) * 0.6;
        u69[p70] = v71;
    end;

    return v71;
end;

local function heat(p72) -- Line: 381
    -- upvalues: u21 (copy), u25 (ref), VFX (copy)
    local v73 = u21[p72];

    if v73 and v73.Parent then
        return v73;
    end;

    local Highlight = Instance.new("Highlight");
    Highlight.Name = "ThermalHeat";
    local v74;

    if u25 then
        v74 = Color3.new(0, 0, 0);
    else
        v74 = Color3.new(1, 1, 1);
    end;

    Highlight.FillColor = v74;
    Highlight.OutlineColor = Highlight.FillColor;
    Highlight.OutlineTransparency = 0.5;
    Highlight.DepthMode = Enum.HighlightDepthMode.Occluded;
    Highlight.Enabled = false;
    Highlight.Parent = VFX;
    u21[p72] = Highlight;

    return Highlight;
end;

local function clearHeat() -- Line: 396
    -- upvalues: u21 (copy)
    for _, v in u21 do
        v.Enabled = false;
        v.Adornee = nil;
    end;
end;

local u75 = setmetatable({}, {
    __mode = "k"
});
local u76 = nil;

local function heatEffect(p77) -- Line: 410
    -- upvalues: u75 (copy), u25 (ref)
    if not (p77:IsA("ParticleEmitter") or (p77:IsA("Trail") or p77:IsA("Beam"))) then
        return;
    end;

    if p77:FindFirstAncestor("VMs") then
        return;
    end;

    local v78 = u75[p77];

    if not v78 then
        v78 = {
            p77.Color,
            p77.LightEmission,
            p77.LightInfluence,
            p77.Brightness
        };
        u75[p77] = v78;
    end;

    local v79 = v78[2] >= 0.5;
    local v80;

    if u25 then
        p77.LightEmission = 0;
        p77.Brightness = 1;
        v80 = v79 and 0 or 0.25;
    else
        v80 = v79 and 1 or 0.9;
        p77.LightEmission = v79 and 1 or v78[2];
        local v81;

        if v79 then
            v81 = math.max(v78[4], 6);
        else
            v81 = 1.6 + 3 * v78[2];
        end;

        p77.Brightness = v81;
    end;

    p77.Color = ColorSequence.new(Color3.new(v80, v80, v80));
    p77.LightInfluence = 0;
end;

local function heatEffects(p82) -- Line: 433
    -- upvalues: u76 (ref), VFX (copy), heatEffect (copy), u75 (copy)
    if u76 then
        u76:Disconnect();
        u76 = nil;
    end;

    if p82 then
        for _, child in VFX:GetChildren() do
            if child.Name ~= "VMs" then
                for _, descendant in child:GetDescendants() do
                    heatEffect(descendant);
                end;

                heatEffect(child);
            end;
        end;

        u76 = VFX.DescendantAdded:Connect(heatEffect);

        return;
    end;

    for i, v in u75 do
        local v83 = v[2];
        local v84 = v[3];
        local v85 = v[4];
        i.Color = v[1];
        i.LightEmission = v83;
        i.LightInfluence = v84;
        i.Brightness = v85;
    end;

    table.clear(u75);
end;

local function assignHeat(u86) -- Line: 457
    -- upvalues: u18 (copy), u3 (copy), isRunning (copy), u21 (copy), heat (copy)
    local u87 = {};

    local function add(p88, p89, p90) -- Line: 459
        -- upvalues: u86 (copy), u87 (copy)
        local Magnitude = (p89.Position - u86).Magnitude;

        if Magnitude <= 1500 then
            table.insert(u87, { p88, Magnitude, p90 });
        end;
    end;

    for i, v in u18 do
        if v.Parent then
            local v91 = u3[i.Name];

            if not v91 then
                if i:GetAttribute("Helicopter") == true then
                    v91 = true;
                else
                    local Parent = i.Parent;

                    if i.Name == "AttackHeli" and (Parent ~= nil and Parent.Name == "Events") then
                        v91 = Parent.Parent == workspace;
                    else
                        v91 = false;
                    end;
                end;
            end;

            if v91 and isRunning(i) then
                local Magnitude = (v.Position - u86).Magnitude;

                if Magnitude <= 1500 then
                    table.insert(u87, { i, Magnitude, 0 });
                end;
            end;
        end;
    end;

    table.sort(u87, function(p92, p93) -- Line: 470
        return p92[2] < p93[2];
    end);

    for i = 1, 20 do
        local v94 = u87[i];
        local v95 = (v94 or u21[i]) and heat(i);
        local v96;

        if v95 then
            local v97;

            if v94 then
                v97 = v94[1] or nil;
            else
                v97 = nil;
            end;

            v95.Adornee = v97;
            v95.FillTransparency = v94 and (v94[3] or 1) or 1;
            v95.Enabled = v94 ~= nil;
            v96 = i;
        else
            v96 = i;
        end;
    end;
end;

local u98 = { { "VerbaRightHandIK", "RightUpperArm", "RightHand", "RightGripAttachment", "RightGrip", "RightPole" }, { "VerbaLeftHandIK", "LeftUpperArm", "LeftHand", "LeftGripAttachment", "LeftGrip", "LeftPole" } };

local function removeHands(p99) -- Line: 488
    -- upvalues: u98 (copy), u27 (copy)
    local v100 = p99:FindFirstChildOfClass("Humanoid");

    for _, v in u98 do
        local v101;

        if v100 then
            v101 = v100:FindFirstChild(v[1]);
        else
            v101 = v100;
        end;

        if v101 then
            v101:Destroy();
        end;
    end;

    u27[p99] = nil;
end;

local function updateHands() -- Line: 500
    -- upvalues: Players (copy), u27 (copy), u98 (copy), removeHands (copy)
    for _, v in Players:GetPlayers() do
        local Character = v.Character;
        local v102;

        if Character then
            v102 = Character:FindFirstChildOfClass("Humanoid");
        else
            v102 = Character;
        end;

        local v103;

        if Character then
            v103 = Character:FindFirstChild("Verba Manpad");
        else
            v103 = Character;
        end;

        if v103 then
            v103 = v103:FindFirstChild("Handle");
        end;

        if v102 and (v103 and v103:FindFirstChild("RightGrip")) then
            if u27[Character] ~= v103 then
                for _, v2 in u98 do
                    local v104 = Character:FindFirstChild(v2[2]);
                    local v105 = Character:FindFirstChild(v2[3]);

                    if v104 and v105 then
                        local v106 = v102:FindFirstChild(v2[1]) or Instance.new("IKControl");
                        v106.Name = v2[1];
                        v106.Type = Enum.IKControlType.Position;
                        v106.ChainRoot = v104;
                        v106.EndEffector = v105:FindFirstChild(v2[4]) or v105;
                        v106.Target = v103:FindFirstChild(v2[5]);
                        v106.Pole = v103:FindFirstChild(v2[6]);
                        v106.Parent = v102;
                    end;
                end;

                u27[Character] = v103;
            end;
        elseif Character and u27[Character] then
            removeHands(Character);
        end;
    end;

    for i in u27 do
        if not i.Parent then
            u27[i] = nil;
        end;
    end;
end;

local ProceduralReload = ToolInfo["Verba Manpad"].Weapon.ProceduralReload;
local u107 = ProceduralReload[#ProceduralReload][1];
local CFrame_lookAt_ret = CFrame.lookAt(Vector3.new(-1.3618641, 0.55, 0), Vector3.new(-0.3618641, 0.55, 0));
local u108 = {};

local function reloadKeysAt(p109) -- Line: 543
    -- upvalues: ProceduralReload (copy)
    local v110 = 1;

    while v110 < #ProceduralReload and ProceduralReload[v110][1] <= p109 do
        v110 = v110 + 1;
    end;

    local v111 = ProceduralReload[v110 - 1];
    local v112 = ProceduralReload[v110];
    local v113 = v111 and (v111[1] or 0) or 0;
    local math_clamp_ret = math.clamp((p109 - v113) / (v112[1] - v113), 0, 1);
    local v114 = math_clamp_ret * math_clamp_ret * (3 - math_clamp_ret * 2);
    local v115;

    if v111 then
        v115 = v111.Missile;
    else
        v115 = v111;
    end;

    local Missile = v112.Missile;
    local v116 = v111 and v111.Hand or Vector3.new(0, 0, 0);
    local v117 = v112.Hand or Vector3.new(0, 0, 0);
    local v118;

    if v115 and Missile then
        v118 = v115:Lerp(Missile, v114);
    else
        v118 = nil;
    end;

    return v118, v116:Lerp(v117, v114);
end;

local u119 = {
    [350] = "SalvagedMissile",
    [351] = "MilitaryMissile"
};

local function reloadMissile(p120) -- Line: 560
    -- upvalues: VFX2 (copy), u119 (copy), VFX (copy)
    local v121 = VFX2:WaitForChild(u119[p120] or "SalvagedMissile"):Clone();
    local CFrame2 = v121.Root.CFrame;

    for _, descendant in v121:GetDescendants() do
        if descendant:IsA("ParticleEmitter") or (descendant:IsA("Light") or descendant:IsA("Beam")) then
            descendant.Enabled = false;
        elseif descendant:IsA("Sound") then
            descendant:Destroy();
        end;
    end;

    for _, child in v121:GetChildren() do
        local Attribute = child:GetAttribute("FinFold");

        if Attribute and child:IsA("BasePart") then
            local CFrame_new_ret = CFrame.new(child:GetAttribute("FinPivot"));
            child.CFrame = CFrame2 * CFrame_new_ret * CFrame.fromAxisAngle(child:GetAttribute("FinAxis"), Attribute) * CFrame_new_ret:Inverse() * CFrame2:ToObjectSpace(child.CFrame);
        end;
    end;

    v121.Parent = VFX;

    return v121;
end;

local function endReload(p122, p123) -- Line: 581
    -- upvalues: u108 (copy)
    u108[p122] = nil;

    if p123.Weld.Parent then
        p123.Weld.C0 = p123.Base;
    end;

    if p123.Missile then
        p123.Missile:Destroy();
    end;

    if p123.IK and p123.IK.Parent then
        p123.IK.Target = p123.Handle:FindFirstChild("LeftGrip");
    end;

    if p123.HandTarget then
        p123.HandTarget:Destroy();
    end;
end;

local function stepReloads() -- Line: 597
    -- upvalues: u27 (copy), u108 (copy), u107 (copy), endReload (copy), reloadKeysAt (copy), reloadMissile (copy), CFrame_lookAt_ret (copy), VFX (copy)
    local ServerTimeNow = workspace:GetServerTimeNow();

    for i, v in u27 do
        local Attribute = i:GetAttribute("ProceduralReload");
        local v124 = type(Attribute) ~= "number" and (1 / 0) or ServerTimeNow - Attribute;
        local v125 = u108[i];

        if v124 < 0 or (u107 < v124 or not v.Parent) then
            if v125 then
                endReload(i, v125);
            end;
        else
            local UpperTorso = i:FindFirstChild("UpperTorso");

            if UpperTorso then
                local v126, v127, v128, v129, v130, v131, v132, v133, v134, v135;

                if v125 then
                    v126 = i;
                    v127 = math.min(v124 / 0.75, (u107 - v124) / 0.85);
                    v128 = math.clamp(v127, 0, 1);
                    v129 = v128 * v128 * (3 - v128 * 2);
                    v130 = v125.Base * CFrame.new(v129 * -0.85, v129 * -0.8, 0) * CFrame.Angles(0, 0, v129 * 0.3839724354387525);
                    v125.Weld.C0 = v130;
                    v131 = UpperTorso.CFrame * v130 * v125.Weld.C1:Inverse();
                    v132, v133 = reloadKeysAt(v124);

                    if v132 then
                        if not v125.Missile then
                            v125.Missile = reloadMissile(v126:GetAttribute("ProceduralReloadAmmo"));
                            v125.Seen = nil;
                        end;

                        v125.Missile:PivotTo(v131 * CFrame.new(0, v132.Y / 1.0772, v132.Z / 1.0772) * CFrame_lookAt_ret * CFrame.new(0, 0, -v132.X / 1.0772));
                        v134 = not v125.Shell and 0 or v125.Shell.LocalTransparencyModifier;

                        if v134 ~= v125.Seen then
                            v125.Seen = v134;

                            for i2, descendant in v125.Missile:GetDescendants() do
                                if descendant:IsA("BasePart") or descendant:IsA("Decal") then
                                    descendant.LocalTransparencyModifier = v134;
                                end;
                            end;
                        end;
                    elseif v125.Missile then
                        v125.Missile:Destroy();
                        v125.Missile = nil;
                    end;

                    if v125.IK and v125.IK.Parent then
                        if not v125.HandTarget then
                            v135 = Instance.new("Part");
                            v135.Name = "VerbaReloadHand";
                            v135.Anchored = true;
                            v135.CanCollide = false;
                            v135.CanQuery = false;
                            v135.CanTouch = false;
                            v135.CastShadow = false;
                            v135.Transparency = 1;
                            v135.Size = Vector3.new(0.1, 0.1, 0.1);
                            v135.Parent = VFX;
                            v125.HandTarget = v135;
                        end;

                        v125.HandTarget.CFrame = v131 * CFrame.new((v133 + Vector3.new(1.2, -0.02, -0.05)) / 1.0772);

                        if v125.IK.Target ~= v125.HandTarget then
                            v125.IK.Target = v125.HandTarget;
                        end;
                    end;
                else
                    local v136 = v;
                    v126 = i;
                    local v137 = nil;

                    for _, child in v:GetChildren() do
                        if child:IsA("Weld") and child.Part0 == UpperTorso then
                            v137 = child;
                            break;
                        end;
                    end;

                    if v137 then
                        local v138 = v126:FindFirstChildOfClass("Humanoid");
                        local v139 = nil;

                        for _, descendant in v136.Parent:GetDescendants() do
                            if descendant:IsA("BasePart") and descendant.Transparency < 1 then
                                v139 = descendant;
                                break;
                            end;
                        end;

                        v125 = {
                            Weld = v137,
                            Base = v137.C0,
                            Handle = v136
                        };

                        if v138 then
                            v138 = v138:FindFirstChild("VerbaLeftHandIK");
                        end;

                        v125.IK = v138;
                        v125.Shell = v139;
                        u108[v126] = v125;
                        v127 = math.min(v124 / 0.75, (u107 - v124) / 0.85);
                        v128 = math.clamp(v127, 0, 1);
                        v129 = v128 * v128 * (3 - v128 * 2);
                        v130 = v125.Base * CFrame.new(v129 * -0.85, v129 * -0.8, 0) * CFrame.Angles(0, 0, v129 * 0.3839724354387525);
                        v125.Weld.C0 = v130;
                        v131 = UpperTorso.CFrame * v130 * v125.Weld.C1:Inverse();
                        v132, v133 = reloadKeysAt(v124);

                        if v132 then
                            if not v125.Missile then
                                v125.Missile = reloadMissile(v126:GetAttribute("ProceduralReloadAmmo"));
                                v125.Seen = nil;
                            end;

                            v125.Missile:PivotTo(v131 * CFrame.new(0, v132.Y / 1.0772, v132.Z / 1.0772) * CFrame_lookAt_ret * CFrame.new(0, 0, -v132.X / 1.0772));
                            v134 = not v125.Shell and 0 or v125.Shell.LocalTransparencyModifier;

                            if v134 ~= v125.Seen then
                                v125.Seen = v134;

                                for i2, descendant in v125.Missile:GetDescendants() do
                                    if descendant:IsA("BasePart") or descendant:IsA("Decal") then
                                        descendant.LocalTransparencyModifier = v134;
                                    end;
                                end;
                            end;
                        elseif v125.Missile then
                            v125.Missile:Destroy();
                            v125.Missile = nil;
                        end;

                        if v125.IK and v125.IK.Parent then
                            if not v125.HandTarget then
                                v135 = Instance.new("Part");
                                v135.Name = "VerbaReloadHand";
                                v135.Anchored = true;
                                v135.CanCollide = false;
                                v135.CanQuery = false;
                                v135.CanTouch = false;
                                v135.CastShadow = false;
                                v135.Transparency = 1;
                                v135.Size = Vector3.new(0.1, 0.1, 0.1);
                                v135.Parent = VFX;
                                v125.HandTarget = v135;
                            end;

                            v125.HandTarget.CFrame = v131 * CFrame.new((v133 + Vector3.new(1.2, -0.02, -0.05)) / 1.0772);

                            if v125.IK.Target ~= v125.HandTarget then
                                v125.IK.Target = v125.HandTarget;
                            end;
                        end;
                    end;
                end;
            end;
        end;
    end;

    for i, v in u108 do
        if not u27[i] then
            endReload(i, v);
        end;
    end;
end;

local function setState(p140, p141, p142) -- Line: 685
    -- upvalues: u10 (ref), u1 (copy), u11 (ref), u12 (ref), u13 (ref), LocalPlayer (copy)
    if p140 == "Idle" and u10 ~= "Idle" then
        u1(
            "Fire",
            "k@\218v4\1\236\153i\187\169v\148\191\230\193\216\130\176g",
            "\160\15N\r\2260\150\241\242G\140\153\199\163\234\243\1|O\245",
            "Unlock"
        );
    elseif p140 == "Locking" then
        u1("Fire", "k@\218v4\1\236\153i\187\169v\148\191\230\193\216\130\176g", "\160\15N\r\2260\150\241\242G\140\153\199\163\234\243\1|O\245", "Locking", p141);
    elseif p140 == "Locked" then
        u1("Fire", "k@\218v4\1\236\153i\187\169v\148\191\230\193\216\130\176g", "\160\15N\r\2260\150\241\242G\140\153\199\163\234\243\1|O\245", "Locked", p141);
    end;

    u10 = p140;
    u11 = p141;
    u12 = p142;
    u13 = 0;
    local Character = LocalPlayer.Character;

    if Character then
        Character = Character:FindFirstChild("ViewmodelController");
    end;

    if Character then
        Character:SetAttribute("HomingLocked", p140 == "Locked" and true or nil);
    end;
end;

local u143 = 0;
HomingLauncher.OnClientEvent:Connect(function(p144, p145) -- Line: 704
    -- upvalues: LocalPlayer (copy), u143 (ref), u10 (ref), u1 (copy), u11 (ref), u12 (ref), u13 (ref)
    if p144 == "Ammo" then
        local Character = LocalPlayer.Character;

        if Character then
            Character = Character:FindFirstChild("ViewmodelController");
        end;

        if Character and type(p145) == "number" then
            Character:SetAttribute("LocalAmmo", p145);
        end;

        return;
    end;

    if p144 ~= "Reject" then
        return;
    end;

    u143 = os.clock() + 1;

    if u10 ~= "Idle" then
        if u10 ~= "Idle" then
            u1(
                "Fire",
                "k@\218v4\1\236\153i\187\169v\148\191\230\193\216\130\176g",
                "\160\15N\r\2260\150\241\242G\140\153\199\163\234\243\1|O\245",
                "Unlock"
            );
        end;

        u10 = "Idle";
        u11 = nil;
        u12 = nil;
        u13 = 0;
        local Character = LocalPlayer.Character;

        if Character then
            Character = Character:FindFirstChild("ViewmodelController");
        end;

        if Character then
            Character:SetAttribute("HomingLocked", nil);
        end;
    end;
end);

local function nvGui(p146) -- Line: 720
    -- upvalues: LocalPlayer (copy), u4 (copy), Lighting (copy)
    local v147 = LocalPlayer:FindFirstChildOfClass("PlayerGui");

    if v147 then
        v147 = v147:FindFirstChild("Main");
    end;

    for _, v in u4 do
        local v148;

        if v147 then
            v148 = v147:FindFirstChild(v);
        else
            v148 = v147;
        end;

        if v148 and v148.Visible ~= p146 then
            v148.Visible = p146;
        end;
    end;

    local NVG = Lighting:FindFirstChild("NVG");

    if NVG and NVG.Enabled ~= p146 then
        NVG.Enabled = p146;
    end;
end;

local function holdNightVisionOff() -- Line: 737
    -- upvalues: nvGui (copy), u7 (copy), Lighting (copy)
    nvGui(false);

    for _, v in u7 do
        local v149;

        if typeof(v[1]) == "Instance" then
            v149 = v[1];
        else
            v149 = Lighting:FindFirstChild(v[1]);
        end;

        if v149 then
            for _, v2 in v[2] do
                local Attribute = v149:GetAttribute(v2);

                if Attribute ~= nil and v149[v2] ~= Attribute then
                    v149[v2] = Attribute;
                end;
            end;
        end;
    end;
end;

local function holdGameColourOff() -- Line: 753
    -- upvalues: u24 (ref), Lighting (copy), ColorCorrectionEffect (copy)
    local v150 = u24 or Lighting:FindFirstChild("ColorCorrection");

    if v150 and (v150 ~= ColorCorrectionEffect and v150:IsA("ColorCorrectionEffect")) then
        u24 = v150;

        if v150.Enabled then
            v150.Enabled = false;
        end;
    end;
end;

local function applyPolarity() -- Line: 764
    -- upvalues: u25 (ref), u21 (copy), u6 (copy), u75 (copy), heatEffect (copy), ColorCorrectionEffect (copy), u20 (ref)
    local v151;

    if u25 then
        v151 = Color3.new(0, 0, 0);
    else
        v151 = Color3.new(1, 1, 1);
    end;

    for _, v in u21 do
        v.FillColor = v151;
        v.OutlineColor = v151;
    end;

    u6[1][2].ExposureCompensation = u25 and -0.3 or -1.6;

    for i in u75 do
        heatEffect(i);
    end;

    ColorCorrectionEffect.Brightness = u25 and 0.04 or -0.02;

    if u20 then
        u20.Mode.Text = u25 and "BHOT" or "WHOT";
    end;
end;

local function onPolarityKey(p152, p153) -- Line: 779
    -- upvalues: u25 (ref), applyPolarity (copy)
    if p153 ~= Enum.UserInputState.Begin then
        return Enum.ContextActionResult.Sink;
    end;

    u25 = not u25;
    applyPolarity();

    return Enum.ContextActionResult.Sink;
end;

local function setThermal(p154) -- Line: 786
    -- upvalues: u22 (ref), ColorCorrectionEffect (copy), BlurEffect (copy), applyPolarity (copy), holdThermalLook (copy), u24 (ref), Lighting (copy), heatEffects (copy), ContextActionService (copy), onPolarityKey (copy), X (copy), LocalPlayer (copy), u23 (ref), nvGui (copy), restoreThermalLook (copy), u21 (copy), u76 (ref), u75 (copy), Sound (copy), Sound2 (copy)
    if u22 == p154 then
        return;
    end;

    u22 = p154;
    ColorCorrectionEffect.Enabled = p154;
    BlurEffect.Enabled = p154;

    if p154 then
        applyPolarity();
        holdThermalLook();
        local v155 = u24 or Lighting:FindFirstChild("ColorCorrection");

        if v155 and (v155 ~= ColorCorrectionEffect and v155:IsA("ColorCorrectionEffect")) then
            u24 = v155;

            if v155.Enabled then
                v155.Enabled = false;
            end;
        end;

        heatEffects(true);
        ContextActionService:BindActionAtPriority("ThermalPolarity", onPolarityKey, false, Enum.ContextActionPriority.High.Value + 50, X);

        return;
    end;

    ContextActionService:UnbindAction("ThermalPolarity");

    if u24 then
        u24.Enabled = true;
        u24 = nil;
    end;

    local Character = LocalPlayer.Character;

    if Character then
        Character = Character:FindFirstChild("ViewmodelController");
    end;

    if u23 and (Character and Character:GetAttribute("NVGOn")) then
        nvGui(true);
    else
        restoreThermalLook();
    end;

    u23 = false;

    for _, v in u21 do
        v.Enabled = false;
        v.Adornee = nil;
    end;

    if u76 then
        u76:Disconnect();
        u76 = nil;
    end;

    for i, v in u75 do
        local v156 = v[2];
        local v157 = v[3];
        local v158 = v[4];
        i.Color = v[1];
        i.LightEmission = v156;
        i.LightInfluence = v157;
        i.Brightness = v158;
    end;

    table.clear(u75);
    Sound:Stop();
    Sound2:Stop();
end;

local function shutdown() -- Line: 819
    -- upvalues: u10 (ref), u1 (copy), u11 (ref), u12 (ref), u13 (ref), LocalPlayer (copy), setThermal (copy), u20 (ref)
    if u10 ~= "Idle" then
        if u10 ~= "Idle" then
            u1(
                "Fire",
                "k@\218v4\1\236\153i\187\169v\148\191\230\193\216\130\176g",
                "\160\15N\r\2260\150\241\242G\140\153\199\163\234\243\1|O\245",
                "Unlock"
            );
        end;

        u10 = "Idle";
        u11 = nil;
        u12 = nil;
        u13 = 0;
        local Character = LocalPlayer.Character;

        if Character then
            Character = Character:FindFirstChild("ViewmodelController");
        end;

        if Character then
            Character:SetAttribute("HomingLocked", nil);
        end;
    end;

    setThermal(false);

    if u20 then
        u20.Root.Visible = false;
    end;
end;

RunService:BindToRenderStep("ThermalSight", Enum.RenderPriority.Last.Value + 2, function() -- Line: 831
    -- upvalues: u22 (ref), holdThermalLook (copy), u24 (ref), Lighting (copy), ColorCorrectionEffect (copy), LocalPlayer (copy), holdNightVisionOff (copy), u23 (ref)
    if not u22 then
        return;
    end;

    holdThermalLook();
    local v159 = u24 or Lighting:FindFirstChild("ColorCorrection");

    if v159 and (v159 ~= ColorCorrectionEffect and v159:IsA("ColorCorrectionEffect")) then
        u24 = v159;

        if v159.Enabled then
            v159.Enabled = false;
        end;
    end;

    local Character = LocalPlayer.Character;

    if Character then
        Character = Character:FindFirstChild("ViewmodelController");
    end;

    if Character and Character:GetAttribute("NVGOn") then
        holdNightVisionOff();
        u23 = true;
    end;
end);
RunService.RenderStepped:Connect(function(p160) -- Line: 842
    -- upvalues: u26 (ref), updateHands (copy), u27 (copy), u108 (copy), stepReloads (copy), LocalPlayer (copy), u22 (ref), u10 (ref), u20 (ref), u1 (copy), u11 (ref), u12 (ref), u13 (ref), setThermal (copy), u16 (ref), scanVehicles (copy), findSight (copy), u17 (ref), assignHeat (copy), aircraft (copy), u15 (ref), u19 (copy), canSee (copy), math_cos_ret3 (copy), math_cos_ret2 (copy), Homing (copy), u143 (ref), math_cos_ret (copy), Sound (copy), Sound2 (copy), u5 (copy), u14 (ref), u8 (copy), mark (copy), u69 (copy), u9 (copy), setMark (copy), Color3_fromRGB_ret (copy)
    if os.clock() - u26 >= 0.5 then
        u26 = os.clock();
        updateHands();
    end;

    if next(u27) or next(u108) then
        stepReloads();
    end;

    local Character = LocalPlayer.Character;

    if Character then
        Character = Character:FindFirstChild("ViewmodelController");
    end;

    local Character2 = LocalPlayer.Character;

    if Character2 then
        Character2 = Character2:FindFirstChildOfClass("Humanoid");
    end;

    if Character then
        if Character:GetAttribute("EquippedName") == "Verba Manpad" and (Character:GetAttribute("Equipped") or 0) > 0 then
            if Character2 then
                Character2 = Character2.Health > 0;
            end;
        else
            Character2 = false;
        end;
    else
        Character2 = Character;
    end;

    if not Character2 then
        if u22 or (u10 ~= "Idle" or u20 and u20.Root.Visible) then
            if u10 ~= "Idle" then
                if u10 ~= "Idle" then
                    u1(
                        "Fire",
                        "k@\218v4\1\236\153i\187\169v\148\191\230\193\216\130\176g",
                        "\160\15N\r\2260\150\241\242G\140\153\199\163\234\243\1|O\245",
                        "Unlock"
                    );
                end;

                u10 = "Idle";
                u11 = nil;
                u12 = nil;
                u13 = 0;
                local Character3 = LocalPlayer.Character;

                if Character3 then
                    Character3 = Character3:FindFirstChild("ViewmodelController");
                end;

                if Character3 then
                    Character3:SetAttribute("HomingLocked", nil);
                end;
            end;

            setThermal(false);

            if u20 then
                u20.Root.Visible = false;
            end;
        end;

        return;
    end;

    local os_clock_ret = os.clock();
    local workspace_CurrentCamera = workspace.CurrentCamera;
    local CFrame2 = workspace_CurrentCamera.CFrame;
    local Position = CFrame2.Position;
    local LookVector = CFrame2.LookVector;
    local v161 = Character:GetAttribute("ThermalSightIn") or 0;
    local v162 = v161 >= 0.99;

    if os_clock_ret - u16 >= 1 then
        u16 = os_clock_ret;
        scanVehicles();
    end;

    local v163 = findSight();

    if v163 then
        v163.Root.Visible = v161 > 0;
        v163.Root.GroupTransparency = 1 - v161;
    end;

    setThermal(v161 > 0.5);

    if u22 then
        if os_clock_ret - u17 >= 0.4 then
            u17 = os_clock_ret;
            assignHeat(Position);
        end;

        if v163 then
            v163.Grain.Position = UDim2.fromOffset(-math.random(0, 511), -math.random(0, 511));
            v163.FineGrain.Position = UDim2.fromOffset(-math.random(0, 255), -math.random(0, 255));
        end;
    end;

    local v164 = not v162 and u10 == "Idle" and {} or aircraft(Position);

    if os_clock_ret - u15 >= 0.2 then
        u15 = os_clock_ret;
        table.clear(u19);

        for _, v in v164 do
            u19[v[1]] = canSee(Position, v[2].Position, v[1]);
        end;
    end;

    if u10 ~= "Idle" then
        local v165;

        if v162 then
            if u11.Parent == nil or u12.Parent == nil then
                v165 = false;
            else
                v165 = u19[u11] == true;
            end;
        else
            v165 = v162;
        end;

        if v165 then
            local v166 = u12.Position - Position;
            local v167;

            if u10 == "Locked" then
                v167 = math_cos_ret3;
            else
                v167 = math_cos_ret2;
            end;

            if v166.Magnitude <= Homing.LockRange * 1.15 then
                v165 = v167 <= LookVector:Dot(v166.Unit);
            else
                v165 = false;
            end;
        end;

        if not v165 then
            if u10 ~= "Idle" then
                u1(
                    "Fire",
                    "k@\218v4\1\236\153i\187\169v\148\191\230\193\216\130\176g",
                    "\160\15N\r\2260\150\241\242G\140\153\199\163\234\243\1|O\245",
                    "Unlock"
                );
            end;

            u10 = "Idle";
            u11 = nil;
            u12 = nil;
            u13 = 0;
            local Character3 = LocalPlayer.Character;

            if Character3 then
                Character3 = Character3:FindFirstChild("ViewmodelController");
            end;

            if Character3 then
                Character3:SetAttribute("HomingLocked", nil);
            end;
        end;
    end;

    if u10 == "Idle" and (v162 and u143 <= os_clock_ret) then
        local v168 = math_cos_ret;
        local v169 = nil;
        local v170 = nil;

        for _, v in v164 do
            local v171 = LookVector:Dot((v[2].Position - Position).Unit);

            if v168 <= v171 and u19[v[1]] then
                v169 = v[1];
                v170 = v[2];
                v168 = v171;
            end;
        end;

        if v169 then
            u1("Fire", "k@\218v4\1\236\153i\187\169v\148\191\230\193\216\130\176g", "\160\15N\r\2260\150\241\242G\140\153\199\163\234\243\1|O\245", "Locking", v169);
            u10 = "Locking";
            u11 = v169;
            u12 = v170;
            u13 = 0;
            local Character3 = LocalPlayer.Character;

            if Character3 then
                Character3 = Character3:FindFirstChild("ViewmodelController");
            end;

            if Character3 then
                Character3:SetAttribute("HomingLocked", nil);
            end;
        end;
    end;

    if u10 == "Locking" then
        u13 = u13 + p160;

        if u13 >= Homing.LockTime then
            local v172 = u11;
            u1("Fire", "k@\218v4\1\236\153i\187\169v\148\191\230\193\216\130\176g", "\160\15N\r\2260\150\241\242G\140\153\199\163\234\243\1|O\245", "Locked", v172);
            u10 = "Locked";
            u11 = v172;
            u12 = u12;
            u13 = 0;
            local Character3 = LocalPlayer.Character;

            if Character3 then
                Character3 = Character3:FindFirstChild("ViewmodelController");
            end;

            if Character3 then
                Character3:SetAttribute("HomingLocked", true);
            end;
        end;
    end;

    local v173 = u10 == "Locking";
    local v174 = u10 == "Locked";

    if v173 and not Sound.Playing then
        Sound.TimePosition = 0;
        Sound:Play();
    elseif not v173 and Sound.Playing then
        Sound:Stop();
    end;

    if v174 and not Sound2.Playing then
        Sound2.TimePosition = 0;
        Sound2:Play();
    elseif not v174 and Sound2.Playing then
        Sound2:Stop();
    end;

    if v173 then
        Sound.PlaybackSpeed = u5[1] + (u5[2] - u5[1]) * (u13 / Homing.LockTime);
    end;

    if u10 ~= "Idle" and os_clock_ret - u14 >= 0.1 then
        u14 = os_clock_ret;
        u1("Fire", "k@\218v4\1\236\153i\187\169v\148\191\230\193\216\130\176g", "\160\15N\r\2260\150\241\242G\140\153\199\163\234\243\1|O\245", "Aim", LookVector);
    end;

    if v163 and v161 > 0 then
        local Y = workspace_CurrentCamera.ViewportSize.Y;
        local v175 = math.rad(workspace_CurrentCamera.FieldOfView) / 2;
        local v176 = Y / (math.tan(v175) * 2);
        local v177 = u8[1] + (u8[2] - u8[1]) * math.clamp(u13 / Homing.LockTime, 0, 1);
        local v178 = os.clock() * v177 % 1 < 0.6;
        local v179 = 0;

        for _, v in v164 do
            if u19[v[1]] then
                local v180, v181 = workspace_CurrentCamera:WorldToViewportPoint(v[2].Position);

                if v181 then
                    v179 = v179 + 1;
                    local v182 = mark(v179);
                    local v183 = v[1] == u11;
                    local v184;

                    if v183 then
                        v184 = u10 == "Locked";
                    else
                        v184 = v183;
                    end;

                    local v185 = v[1];
                    local v186 = u69[v185];

                    if not v186 then
                        local ExtentsSize = v185:GetExtentsSize();
                        v186 = math.max(ExtentsSize.X, ExtentsSize.Y, ExtentsSize.Z) * 0.6;
                        u69[v185] = v186;
                    end;

                    local v187 = v186 * v176 / math.max(v180.Z, 1);
                    local math_clamp_ret = math.clamp(v187, u9[1], u9[2]);
                    v182.Frame.Position = UDim2.fromOffset(v180.X, v180.Y);
                    v182.Frame.Size = UDim2.fromOffset(math_clamp_ret, math_clamp_ret);
                    setMark(v182, v184 and 0.5 or 0.26, v184 and 0 or (v183 and (v178 and 0 or 1) or 0.4));
                    v182.Frame.Visible = true;
                end;
            end;
        end;

        for i = v179 + 1, #v163.Pool do
            v163.Pool[i].Frame.Visible = false;
            local _ = i;
        end;

        local v188 = u10 == "Locked" and 6 or (u10 ~= "Locking" and 0 or math.floor(u13 / Homing.LockTime * 6));
        local v189 = u10 == "Locking" and true or u10 == "Locked";

        if v188 ~= v163.Lit or v189 ~= v163.Seeking then
            v163.Lit = v188;
            v163.Seeking = v189;

            for i, v in v163.Boxes do
                local v190 = i <= v188;
                local v191;

                if v190 then
                    v191 = Color3_fromRGB_ret;
                else
                    v191 = Color3.new(0, 0, 0);
                end;

                v.BackgroundColor3 = v191;
                v.BackgroundTransparency = v190 and 0 or 0.55;
            end;

            for _, v in v163.Wave do
                local v192;

                if v189 then
                    v192 = Color3_fromRGB_ret;
                else
                    v192 = Color3.new(0, 0, 0);
                end;

                v.BackgroundColor3 = v192;
                v.BackgroundTransparency = v189 and 0 or 0.55;
            end;
        end;

        local Range = v163.Range;
        local v193;

        if u12 then
            local math_round_ret = math.round((u12.Position - Position).Magnitude);
            v193 = tostring(math_round_ret);
        else
            v193 = "----";
        end;

        Range.Text = v193;
    end;
end);