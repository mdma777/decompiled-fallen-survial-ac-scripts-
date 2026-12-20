-- Players.Togglewidget0157.PlayerScripts.SamSiteController
-- Decompiled with Potassium's decompiler.

local Players = game:GetService("Players");
local RunService = game:GetService("RunService");
local ReplicatedStorage = game:GetService("ReplicatedStorage");
local Debris = game:GetService("Debris");
local ClientSignals = ReplicatedStorage:WaitForChild("ClientSignals");
local VFX = ReplicatedStorage:WaitForChild("VFX");
local VFX2 = workspace:WaitForChild("VFX");
local Bases = workspace:WaitForChild("Bases");
local Modules = ReplicatedStorage:WaitForChild("Modules");
local VFXModule = require(Modules:WaitForChild("VFXModule"));
local SamSite = ClientSignals:WaitForChild("SamSite");
local SamSiteStream = ClientSignals:WaitForChild("SamSiteStream");
local SamMissile = VFX:WaitForChild("SamMissile");
local SamSiteFX = VFX:WaitForChild("SamSiteFX");
local SmokeTrail = SamMissile:WaitForChild("SmokeTrail");
local u1 = { "Salvaged S.A.M Site", "Monument S.A.M Site" };
local VerbaLaunchFX = VFX:WaitForChild("VerbaLaunchFX");
local HeliFlare = VFX:WaitForChild("HeliFlare");
local v2 = -HeliFlare:GetAttribute("Gravity");
local u3 = Vector3.new(0, v2, 0) / HeliFlare:GetAttribute("Drag");
local Attribute = HeliFlare:GetAttribute("Drag");
local Attribute2 = HeliFlare:GetAttribute("Burn");
local u4 = HeliFlare:GetAttribute("SmokeSpread") or 7;
local Lifetime = HeliFlare.Smoke.Lifetime;
local Width0 = HeliFlare.Core.Width0;
local Width02 = HeliFlare.Halo.Width0;
local Width1 = HeliFlare.Core.Width1;
local Width12 = HeliFlare.Halo.Width1;
local LocalPlayer = Players.LocalPlayer;
local u5 = {};
local u6 = SamMissile:GetAttribute("TrailLife") or 3;
local v7 = SamMissile:GetAttribute("TrailBaseTransparency") or 0.2;
local v8 = SamMissile:GetAttribute("TrailWidth") or 0.7;
local u9 = SamMissile:GetAttribute("TrailSpread") or 4.5;

local function wrap(p10) -- Line: 91
    return (p10 + 180) % 360 - 180;
end;

local function emit(p11) -- Line: 95
    p11:Emit(p11:GetAttribute("EmitCount") or 5);
end;

local function addSite(p12) -- Line: 101
    -- upvalues: u5 (copy)
    if u5[p12] then
        return u5[p12];
    end;

    local Main = p12:FindFirstChild("Main");
    local TurningBase = p12:FindFirstChild("TurningBase");
    local v13;

    if Main then
        v13 = Main:FindFirstChild("YawMotor");
    else
        v13 = Main;
    end;

    if TurningBase then
        TurningBase = TurningBase:FindFirstChild("PitchMotor");
    end;

    local Pods = p12:FindFirstChild("Pods");

    if not (v13 and (TurningBase and Pods)) then
        return nil;
    end;

    local v14 = {
        Model = p12,
        Main = Main,
        YawMotor = v13,
        PitchMotor = TurningBase,
        Pods = Pods,
        Rigged = {}
    };
    local Attribute3 = p12:GetAttribute("SamAim");
    v14.Yaw = typeof(Attribute3) ~= "Vector2" and 0 or Attribute3.X;
    local v15;

    if typeof(Attribute3) == "Vector2" then
        v15 = Attribute3.Y;
    else
        v15 = p12:GetAttribute("ElevIdle") or 18;
    end;

    v14.Elev = v15;
    v14.Dirty = true;
    u5[p12] = v14;

    return v14;
end;

local function rigTube(p16, p17) -- Line: 158
    -- upvalues: SamSiteFX (copy)
    if p16.Rigged[p17] then
        return p16.Rigged[p17];
    end;

    local v18 = p16.Pods:FindFirstChild("Tube" .. p17);
    local v19 = p16.Pods:FindFirstChild("Lid" .. p17);

    if not (v18 and v19) then
        return nil;
    end;

    local v20 = {
        Mouth = v18,
        Lid = v19,
        MouthEmitters = {},
        Leaks = {}
    };

    for _, v in { "MouthFlash", "MouthFire", "MouthSmoke" } do
        local v21 = SamSiteFX[v]:Clone();
        v21.Parent = v18;
        table.insert(v20.MouthEmitters, v21);
    end;

    for i = 0, 5 do
        local v22 = i * 3.141592653589793 / 3 + 0.5235987755982988;
        local math_cos_ret = math.cos(v22);
        local math_sin_ret = math.sin(v22);
        local Vector3_new_ret = Vector3.new(math_cos_ret, math_sin_ret, 0);
        local v23 = Vector3_new_ret * 0.58;
        local Attachment = Instance.new("Attachment");
        Attachment.Name = "Leak";
        Attachment.CFrame = v19.CFrame * CFrame.lookAt(v23, v23 + (Vector3_new_ret * 0.85 + Vector3.new(0, 0, -0.45)).Unit);
        Attachment.Parent = p16.Pods;
        local v24 = SamSiteFX.LidLeak:Clone();
        v24.Parent = Attachment;
        table.insert(v20.Leaks, v24);
        local _ = i;
    end;

    v20.Steam = SamSiteFX.LidSteam:Clone();
    v20.Steam.Parent = v19;
    p16.Rigged[p17] = v20;

    return v20;
end;

local Trail = Instance.new("Trail");
local v25 = {};
local v26 = {};

local function launchEffects(p27, p28) -- Line: 188
    -- upvalues: rigTube (copy), Debris (copy)
    local u29 = rigTube(p27, p28);

    if not u29 then
        return;
    end;

    for _, v in u29.MouthEmitters do
        v:Emit(v:GetAttribute("EmitCount") or 5);
    end;

    for _, v in u29.Leaks do
        v:Emit(v:GetAttribute("EmitCount") or 5);
    end;

    u29.Steam.Rate = u29.Steam:GetAttribute("Rate") or 18;
    u29.Steam.Enabled = true;
    u29.SteamUntil = os.clock() + 1.4;
    task.delay(1.4, function() -- Line: 200
        -- upvalues: u29 (copy)
        if u29.SteamUntil and os.clock() >= u29.SteamUntil - 0.01 then
            u29.Steam.Enabled = false;
        end;
    end);
    local PointLight = Instance.new("PointLight");
    PointLight.Color = Color3.fromRGB(255, 190, 110);
    PointLight.Brightness = 5;
    PointLight.Range = 16;
    PointLight.Parent = u29.Mouth;
    Debris:AddItem(PointLight, 0.12);
    local v30 = {};

    for _, child in p27.Pods:GetChildren() do
        if child:IsA("Sound") and child.Name:sub(1, 6) == "Launch" then
            table.insert(v30, child);
        end;
    end;

    if #v30 > 0 then
        local v31 = v30[math.random(1, #v30)]:Clone();
        v31.Parent = u29.Mouth;
        v31:Play();
        Debris:AddItem(v31, v31.TimeLength / v31.PlaybackSpeed + 0.5);
    end;
end;

local u32 = nil;
local u33 = {};
local u34 = 0;
local u35 = {};
local u36 = {};
local u37 = nil;
local u38 = 0;

local function scanSites() -- Line: 118
    -- upvalues: Bases (copy), u1 (copy), addSite (copy), u5 (copy)
    for _, child in Bases:GetChildren() do
        local v39 = child;

        for _, v in u1 do
            local v40 = v39:FindFirstChild(v);
            local v41 = v;

            for _, v3 in not v40 and {} or v40:GetChildren() do
                if v3.Name == v41 and v3:IsA("Model") then
                    addSite(v3);
                end;
            end;
        end;
    end;

    for i in u5 do
        if not i.Parent then
            u5[i] = nil;
        end;
    end;
end;

local function animateSites(p42, p43) -- Line: 136
    -- upvalues: u5 (copy)
    local v44 = 1 - math.exp(-10 * p42);

    for i, v in u5 do
        if i.Parent and v.Main.Parent then
            if (v.Main.Position - p43).Magnitude <= 1200 then
                local Attribute3 = i:GetAttribute("SamAim");

                if typeof(Attribute3) == "Vector2" then
                    local v45 = (Attribute3.X - v.Yaw + 180) % 360 - 180;
                    local v46 = Attribute3.Y - v.Elev;

                    if math.abs(v45) >= 0.02 or (math.abs(v46) >= 0.02 or v.Dirty) then
                        v.Dirty = false;
                        v.Yaw = (v.Yaw + v45 * v44 + 180) % 360 - 180;
                        v.Elev = v.Elev + v46 * v44;
                        v.YawMotor.Transform = CFrame.Angles(0, math.rad(v.Yaw), 0);
                        local PitchMotor = v.PitchMotor;
                        local CFrame_Angles = CFrame.Angles;
                        local v47 = v.Elev - (i:GetAttribute("ElevRest") or 18);
                        PitchMotor.Transform = CFrame_Angles(math.rad(v47), 0, 0);
                    end;
                end;
            end;
        else
            u5[i] = nil;
        end;
    end;
end;

for i = 0, 9 do
    local v48 = i / 9;
    table.insert(v25, NumberSequenceKeypoint.new(v48, v7 + (1 - v7) * v48 ^ 1.3));
    local NumberSequenceKeypoint_new = NumberSequenceKeypoint.new;
    local v49 = (v8 + (u9 - v8) * math.sqrt(v48)) / u9;
    table.insert(v26, NumberSequenceKeypoint_new(v48, v49));
    local _ = i;
end;

Trail.Transparency = NumberSequence.new(v25);
Trail.WidthScale = NumberSequence.new(v26);
Trail.Lifetime = u6;
Trail.MinLength = 0.1;
Trail.FaceCamera = true;
Trail.Texture = SmokeTrail.Texture;
Trail.TextureMode = Enum.TextureMode.Stretch;
Trail.TextureLength = 1;
Trail.Color = SmokeTrail.Color;
Trail.LightEmission = SmokeTrail.LightEmission;
Trail.LightInfluence = SmokeTrail.LightInfluence;
Trail.Brightness = SmokeTrail.Brightness;

local function addTrail(p50) -- Line: 255
    -- upvalues: u9 (copy), Trail (copy), u6 (copy)
    local Root = p50.Root;
    local Exhaust = Root:FindFirstChild("Exhaust");
    local v51 = not Exhaust and Vector3.new(0, 0, 0) or Exhaust.Position;
    local v52 = p50:GetAttribute("TrailSpread") or u9;
    local Attachment = Instance.new("Attachment");
    local Attachment2 = Instance.new("Attachment");
    Attachment.Name = "TrailTop";
    Attachment2.Name = "TrailBottom";
    Attachment.Position = v51 + Vector3.new(0, v52 / 2, 0);
    Attachment2.Position = v51 - Vector3.new(0, v52 / 2, 0);
    Attachment.Parent = Root;
    Attachment2.Parent = Root;
    local v53 = Trail:Clone();
    v53.Attachment0 = Attachment;
    v53.Attachment1 = Attachment2;
    local Attribute3 = p50:GetAttribute("TrailColor");

    if typeof(Attribute3) == "Color3" then
        v53.Color = ColorSequence.new(Attribute3);
    end;

    v53.Lifetime = p50:GetAttribute("TrailLifeOverride") or u6;
    v53.Parent = Root;

    return v53;
end;

local function removeMissile(p54) -- Line: 279
    -- upvalues: u35 (copy), Debris (copy), u6 (copy)
    local v55 = u35[p54];

    if not v55 then
        return;
    end;

    u35[p54] = nil;
    local Model = v55.Model;

    if v55.Trail then
        v55.Trail.Enabled = false;
    end;

    for _, descendant in Model:GetDescendants() do
        if descendant:IsA("BasePart") then
            descendant.Transparency = 1;
        elseif descendant:IsA("Sound") then
            descendant:Stop();
        elseif descendant:IsA("ParticleEmitter") or descendant:IsA("Light") then
            descendant.Enabled = false;
        end;
    end;

    local v56 = Model:GetAttribute("SmokeLife") or 0;
    local v57 = Model:GetAttribute("TrailLifeOverride") or 0;
    Debris:AddItem(Model, math.max(u6, v56, v57) + 0.5);
end;

local function launchSmoke(p58, p59) -- Line: 302
    -- upvalues: VerbaLaunchFX (copy), VFX2 (copy), Players (copy), Debris (copy)
    if (p58 - workspace.CurrentCamera.CFrame.Position).Magnitude > 1500 then
        return nil;
    end;

    local v60 = VerbaLaunchFX:Clone();
    v60.CFrame = CFrame.new(p58);
    v60.Parent = VFX2;

    local function aim(p61, p62, p63) -- Line: 307
        p61.WorldCFrame = CFrame.lookAt(p62, p62 + p63) * CFrame.Angles(-1.5707963267948966, 0, 0);
    end;

    v60.Eject.WorldCFrame = CFrame.lookAt(p58, p58 + p59) * CFrame.Angles(-1.5707963267948966, 0, 0);
    v60.Eject.Puff:Emit(14);
    local v64 = p58 - p59 * 5.8;
    v60.Backblast.WorldCFrame = CFrame.lookAt(v64, v64 + -p59) * CFrame.Angles(-1.5707963267948966, 0, 0);
    v60.Backblast.Puff:Emit(8);
    local v65 = { VFX2 };

    for _, v in Players:GetPlayers() do
        if v.Character then
            table.insert(v65, v.Character);
        end;
    end;

    local RaycastParams_new_ret = RaycastParams.new();
    RaycastParams_new_ret.FilterType = Enum.RaycastFilterType.Exclude;
    RaycastParams_new_ret.FilterDescendantsInstances = v65;
    local v66 = workspace:Raycast(p58, Vector3.new(0, -8, 0), RaycastParams_new_ret);

    if v66 then
        local v67 = v66.Position + Vector3.new(0, 0.3, 0);
        v60.Dust.WorldCFrame = CFrame.lookAt(v67, v67 + Vector3.new(0, 1, 0)) * CFrame.Angles(-1.5707963267948966, 0, 0);
        v60.Dust.Dust:Emit(16);
    end;

    Debris:AddItem(v60, 7);

    return v60;
end;

local function igniteMissile(p68) -- Line: 333
    p68.IgniteAt = nil;
    local Model = p68.Model;

    for _, descendant in Model:GetDescendants() do
        if descendant:GetAttribute("AfterIgnition") and (descendant:IsA("ParticleEmitter") or descendant:IsA("Light")) then
            descendant.Enabled = true;
        end;
    end;

    if p68.Trail then
        p68.Trail.Enabled = true;
    end;

    local Fly = Model.Root:FindFirstChild("Fly");

    if Fly then
        Fly:Play();
    end;

    local LaunchFX = p68.LaunchFX;

    if LaunchFX and LaunchFX.Parent then
        LaunchFX.Ignition.WorldCFrame = CFrame.new(p68.Render);
        LaunchFX.Ignition.Cloud:Emit(30);
        LaunchFX.Ignition.Flash:Emit(3);
    end;
end;

local function onLaunch(p69, p70, p71, p72, p73) -- Line: 356
    -- upvalues: VFX (copy), SamMissile (copy), VFX2 (copy), addTrail (copy), launchSmoke (copy), u35 (copy), addSite (copy), launchEffects (copy)
    local os_clock_ret = os.clock();
    local v74;

    if type(p71) == "string" then
        v74 = VFX:FindFirstChild(p71);
    else
        v74 = nil;
    end;

    local v75 = (v74 or SamMissile):Clone();
    v75:PivotTo(CFrame.lookAt(p72, p72 + p73));

    for _, child in v75:GetChildren() do
        if child:IsA("Beam") then
            child:Destroy();
        end;
    end;

    v75.Parent = VFX2;
    local Attribute3 = v75:GetAttribute("IgnitionDelay");
    local Fly = v75.Root:FindFirstChild("Fly");

    if Fly and not Attribute3 then
        Fly:Play();
    end;

    local v76 = {
        Acc = Vector3.new(0, 0, 0),
        Offset = Vector3.new(0, 0, 0),
        Id = p69,
        Model = v75,
        Pos = p72,
        Vel = p73,
        StateTime = os_clock_ret,
        LastState = os_clock_ret,
        Render = p72,
        RenderVel = p73,
        Born = os_clock_ret,
        Trail = addTrail(v75)
    };

    if Attribute3 then
        v76.IgniteAt = os_clock_ret + Attribute3;
        v76.Trail.Enabled = false;
        v76.LaunchFX = launchSmoke(p72, p73.Magnitude <= 0.01 and Vector3.new(0, 0, 1) or p73.Unit);
    end;

    local v77 = {};

    for _, child in v75:GetChildren() do
        local Attribute4 = child:GetAttribute("FinFold");

        if child:IsA("BasePart") and type(Attribute4) == "number" then
            local v78 = {
                Part = child,
                Open = v75.Root.CFrame:ToObjectSpace(child.CFrame),
                Pivot = child:GetAttribute("FinPivot"),
                Axis = child:GetAttribute("FinAxis"),
                Fold = Attribute4
            };
            table.insert(v77, v78);
        end;
    end;

    if #v77 > 0 then
        v76.Fins = v77;
    end;

    u35[p69] = v76;

    if p70 and p70.Parent then
        local v79 = addSite(p70);

        if v79 and (v79.Main.Position - workspace.CurrentCamera.CFrame.Position).Magnitude < 1500 then
            launchEffects(v79, p71);
        end;
    end;
end;

local function onBoom(p80, u81, u82) -- Line: 414
    -- upvalues: u35 (copy), removeMissile (copy), VFXModule (copy)
    if u35[p80] then
        removeMissile(p80);
    end;

    task.spawn(function() -- Line: 419
        -- upvalues: VFXModule (ref), u81 (copy), u82 (copy)
        VFXModule:CreateExplosion(CFrame.new(u81), u82 and 1.4 or 1.1, nil, "Rocket");
    end);
end;

local function onKick(p83, p84, p85) -- Line: 425
    -- upvalues: LocalPlayer (copy)
    local Character = LocalPlayer.Character;

    if Character then
        Character = Character:FindFirstChildOfClass("Humanoid");
    end;

    if Character then
        Character = Character.SeatPart;
    end;

    if not (Character and (Character.Name == "VehicleSeat" and Character.Parent == p83)) then
        return;
    end;

    local v86 = p83.PrimaryPart or p83:FindFirstChild("Main");

    if not v86 then
        return;
    end;

    local v87 = math.random() - 0.5;
    local v88 = (math.random() - 0.5) * 0.5;
    local v89 = math.random() - 0.5;
    local Vector3_new_ret = Vector3.new(v87, v88, v89);
    local v90 = Vector3_new_ret.Magnitude <= 0.001 and Vector3.new(1, 0, 0) or Vector3_new_ret.Unit;
    v86.AssemblyLinearVelocity = v86.AssemblyLinearVelocity + (p84 + Vector3.new(0, 0.25, 0)).Unit * 28 * p85;
    v86.AssemblyAngularVelocity = v86.AssemblyAngularVelocity + v90 * 1.8 * p85;
end;

local function whoosh(p91) -- Line: 438
    -- upvalues: SamSiteFX (copy), VFX2 (copy), Debris (copy)
    local v92 = SamSiteFX.SamWhoosh:Clone();
    v92.CFrame = CFrame.new(p91);
    v92.Parent = VFX2;
    local v93 = {};

    for _, child in v92:GetChildren() do
        if child:IsA("Sound") then
            table.insert(v93, child);
        end;
    end;

    if #v93 > 0 then
        v93[math.random(1, #v93)]:Play();
    end;

    Debris:AddItem(v92, 2);
end;

local function stepMissiles(p94, p95, p96, p97) -- Line: 452
    -- upvalues: u35 (copy), removeMissile (copy), igniteMissile (copy), whoosh (copy)
    local math_exp_ret = math.exp(-p94 / 0.12);

    for i, v in u35 do
        if p95 - v.LastState > 2 and p95 - v.Born > 2 then
            removeMissile(i);
        else
            local math_min_ret = math.min(p95 - v.StateTime, 0.35);
            local v98 = v.Vel + v.Acc * math_min_ret;
            v.Offset = v.Offset * math_exp_ret;
            local v99 = v.Pos + v.Vel * math_min_ret + v.Acc * (math_min_ret * 0.5 * math_min_ret) + v.Offset;
            v.Render = v99;
            v.RenderVel = v98;
            v.Model:PivotTo(CFrame.lookAt(v99, v99 + v98));

            if v.IgniteAt and v.IgniteAt <= p95 then
                igniteMissile(v);
            end;

            local v100;

            if v.Fins then
                local math_clamp_ret = math.clamp((p95 - v.Born - 0.06) / 0.14, 0, 1);
                local v101 = (math_clamp_ret - 1) ^ 3 * 2.70158 + 1 + (math_clamp_ret - 1) ^ 2 * 1.70158;
                local CFrame2 = v.Model.Root.CFrame;
                v100 = v;

                for _, v3 in v.Fins do
                    local CFrame_new_ret = CFrame.new(v3.Pivot);
                    v3.Part.CFrame = CFrame2 * CFrame_new_ret * CFrame.fromAxisAngle(v3.Axis, v3.Fold * (1 - v101)) * CFrame_new_ret:Inverse() * v3.Open;
                end;

                if math_clamp_ret >= 1 then
                    v100.Fins = nil;
                end;
            else
                v100 = v;
            end;

            if not v100.Whooshed and p95 - v100.Born > 0.5 then
                local v102 = v99 - p96;
                local v103 = v98 - p97;
                local v104 = v103:Dot(v103);

                if v104 > 1 then
                    local v105 = -v102:Dot(v103) / v104;

                    if v105 > 0 and v105 < 0.3 then
                        local Magnitude = (v102 + v103 * v105).Magnitude;

                        if Magnitude < 40 then
                            v100.Whooshed = true;

                            if Magnitude > 8 then
                                whoosh(p96 + v102 + v103 * v105);
                            end;
                        end;
                    end;
                end;
            end;
        end;
    end;
end;

local function flareAt(p106, p107) -- Line: 505
    -- upvalues: Attribute (copy), u3 (copy)
    local math_exp_ret = math.exp(-Attribute * p107);
    local v108 = p106.V0 - u3;

    return p106.P0 + u3 * p107 + v108 * ((1 - math_exp_ret) / Attribute), u3 + v108 * math_exp_ret;
end;

local function holder() -- Line: 511
    -- upvalues: u32 (ref), VFX2 (copy)
    if u32 and u32.Parent then
        return u32;
    end;

    u32 = Instance.new("Part");
    u32.Name = "HeliFlares";
    u32.Anchored = true;
    u32.CanCollide = false;
    u32.CanQuery = false;
    u32.CanTouch = false;
    u32.Transparency = 1;
    u32.Size = Vector3.new(0.2, 0.2, 0.2);
    u32.CFrame = CFrame.identity;
    u32.Parent = VFX2;

    return u32;
end;

local function takeFlarePieces(p109) -- Line: 524
    -- upvalues: u36 (copy), HeliFlare (copy)
    while #u36 > 0 do
        local table_remove_ret = table.remove(u36);

        if table_remove_ret.Head.Parent == p109 then
            return table_remove_ret;
        end;
    end;

    local v110 = {};
    local v111 = {};

    for i = 1, 4 do
        local Attachment = Instance.new("Attachment");
        Attachment.Name = "Flare";
        Attachment.Parent = p109;
        v110[i] = Attachment;
        local _ = i;
    end;

    local v112 = v110[2];
    local v113 = v110[3];
    local v114 = v110[4];
    v111.Head = v110[1];
    v111.Tail = v112;
    v111.Top = v113;
    v111.Bottom = v114;
    local v115 = HeliFlare.Core:Clone();
    local v116 = HeliFlare.Halo:Clone();
    local v117 = HeliFlare.Smoke:Clone();
    v111.Core = v115;
    v111.Halo = v116;
    v111.Smoke = v117;
    local Core = v111.Core;
    local Tail = v111.Tail;
    v111.Core.Attachment0 = v111.Head;
    Core.Attachment1 = Tail;
    local Halo = v111.Halo;
    local Tail2 = v111.Tail;
    v111.Halo.Attachment0 = v111.Head;
    Halo.Attachment1 = Tail2;
    local Smoke = v111.Smoke;
    local Bottom = v111.Bottom;
    v111.Smoke.Attachment0 = v111.Top;
    Smoke.Attachment1 = Bottom;
    local Halo2 = v111.Halo;
    local Smoke2 = v111.Smoke;
    v111.Core.Parent = p109;
    Halo2.Parent = p109;
    Smoke2.Parent = p109;
    v111.Sparks = HeliFlare.Sparks:Clone();
    v111.Sparks.Parent = v111.Head;

    return v111;
end;

local function onFlares(p118, p119) -- Line: 551
    -- upvalues: u32 (ref), VFX2 (copy), takeFlarePieces (copy), u33 (copy)
    if typeof(p118) ~= "Instance" or (not p118:IsA("Model") or type(p119) ~= "table") then
        return;
    end;

    if (p118:GetPivot().Position - workspace.CurrentCamera.CFrame.Position).Magnitude > 3000 then
        return;
    end;

    local v120;

    if u32 and u32.Parent then
        v120 = u32;
    else
        u32 = Instance.new("Part");
        u32.Name = "HeliFlares";
        u32.Anchored = true;
        u32.CanCollide = false;
        u32.CanQuery = false;
        u32.CanTouch = false;
        u32.Transparency = 1;
        u32.Size = Vector3.new(0.2, 0.2, 0.2);
        u32.CFrame = CFrame.identity;
        u32.Parent = VFX2;
        v120 = u32;
    end;

    for i = 1, #p119 - 2, 3 do
        local v121 = p119[i];
        local v122 = p119[i + 1];
        local v123 = p119[i + 2];
        local v124;

        if typeof(v121) == "Vector3" and (typeof(v122) == "Vector3" and type(v123) == "number") then
            local v125 = takeFlarePieces(v120);
            v125.P0 = v121;
            v125.V0 = v122;
            v125.T0 = v123;
            v125.Index = (i + 2) / 3;
            v125.Lit = nil;
            v125.Out = nil;
            local Tail = v125.Tail;
            local Top = v125.Top;
            local Bottom = v125.Bottom;
            v125.Head.Position = v121;
            Tail.Position = v121;
            Top.Position = v121;
            Bottom.Position = v121;
            v125.Smoke:Clear();
            v125.Sparks:Clear();
            table.insert(u33, v125);
            v124 = i;
        else
            v124 = i;
        end;
    end;
end;

local function removeFlare(p126) -- Line: 568
    -- upvalues: u36 (copy)
    if #u36 < 48 then
        table.insert(u36, p126);

        return;
    end;

    for _, v in {
        p126.Core,
        p126.Halo,
        p126.Smoke,
        p126.Head,
        p126.Tail,
        p126.Top,
        p126.Bottom
    } do
        v:Destroy();
    end;
end;

local function stepFlares(p127) -- Line: 578
    -- upvalues: u33 (copy), HeliFlare (copy), Attribute2 (copy), Attribute (copy), u3 (copy), u4 (copy), Width0 (copy), Width1 (copy), Width02 (copy), Width12 (copy), Lifetime (copy), removeFlare (copy)
    local ServerTimeNow = workspace:GetServerTimeNow();

    for i = #u33, 1, -1 do
        local v128 = u33[i];
        local v129 = ServerTimeNow - v128.T0;
        local v130;

        if v129 < 0 then
            v130 = i;
        else
            if not v128.Lit then
                v128.Lit = true;
                local Halo = v128.Halo;
                local Smoke = v128.Smoke;
                local Sparks = v128.Sparks;
                v128.Core.Enabled = true;
                Halo.Enabled = true;
                Smoke.Enabled = true;
                Sparks.Enabled = true;

                if v128.Index == 1 then
                    if not v128.Pop then
                        v128.Pop = HeliFlare.Pop:Clone();
                        v128.Pop.Parent = v128.Head;
                    end;

                    v128.Pop:Play();
                end;
            end;

            if v129 < Attribute2 then
                local math_exp_ret = math.exp(-Attribute * v129);
                local v131 = v128.V0 - u3;
                local v132 = v128.P0 + u3 * v129 + v131 * ((1 - math_exp_ret) / Attribute);
                local v133 = u3 + v131 * math_exp_ret;
                local Magnitude = v133.Magnitude;
                local v134 = Magnitude <= 0.01 and Vector3.new(-0, -1, -0) or v133 / Magnitude;
                local v135 = v132 - p127;
                local math_max_ret = math.max(1, v135.Magnitude / 110);
                v128.Head.Position = v132;
                v128.Tail.Position = v132 - v134 * (math.clamp(Magnitude * 0.04, 0.8, 3.5) * math_max_ret);
                local v136 = v134:Cross(v135);
                local v137 = v136.Magnitude <= 0.001 and Vector3.new(0, 1, 0) or v136.Unit;
                local v138 = u4 * math.sqrt(math_max_ret) / 2;
                v128.Top.Position = v132 + v137 * v138;
                v128.Bottom.Position = v132 - v137 * v138;
                local v139 = math.clamp((Attribute2 - v129) / 0.5, 0, 1) * (0.8 + 0.4 * math.random());
                local Core = v128.Core;
                v128.Core.Width0 = Width0 * v139 * math_max_ret;
                Core.Width1 = Width1 * math_max_ret;
                local Halo = v128.Halo;
                v128.Halo.Width0 = Width02 * v139 * math_max_ret;
                Halo.Width1 = Width12 * math_max_ret;
                v130 = i;
            elseif v128.Out then
                if Attribute2 + Lifetime + 0.3 < v129 then
                    removeFlare(v128);
                    table.remove(u33, i);
                    v130 = i;
                else
                    v130 = i;
                end;
            else
                v128.Out = true;
                local Halo = v128.Halo;
                local Sparks = v128.Sparks;
                local Smoke = v128.Smoke;
                v128.Core.Enabled = false;
                Halo.Enabled = false;
                Sparks.Enabled = false;
                Smoke.Enabled = false;
                v130 = i;
            end;
        end;
    end;
end;

local function stepAlarm(p140) -- Line: 625
    -- upvalues: LocalPlayer (copy), u34 (ref)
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

    if not Character or Character:GetAttribute("Helicopter") ~= true then
        return;
    end;

    local Attribute3 = Character:GetAttribute("SamLock");

    if not Attribute3 then
        return;
    end;

    if (Attribute3 >= 2 and 0.14 or 0.5) > p140 - u34 then
        return;
    end;

    u34 = p140;
    local v141 = Character:FindFirstChild("Main") or Character.PrimaryPart;

    if v141 then
        v141 = v141:FindFirstChild("MissileLockAlarm");
    end;

    if not v141 then
        return;
    end;

    v141:Play();
end;

local u142 = {
    VehicleSeat = true,
    PassengerSeat1 = true
};
local u143 = { { true, false }, { false, true }, { true, true }, { false, false }, { true, false }, { true, true }, { false, true }, { true, false }, { false, false }, { true, true }, { false, true }, { true, false } };
local u144 = nil;

local function setLamp(p145, p146) -- Line: 660
    local v147 = p146 and 0 or 1;

    if p145.Transparency ~= v147 then
        p145.Transparency = v147;
    end;
end;

local function releasePanel() -- Line: 667
    -- upvalues: u144 (ref)
    if not u144 then
        return;
    end;

    for i in u144.Lamps do
        if i.Transparency ~= 1 then
            i.Transparency = 1;
        end;
    end;

    local Glow = u144.Glow;

    if Glow then
        Glow.Brightness = 0;
        Glow.Enabled = false;
    end;

    u144 = nil;
end;

local function stepPanel(p148, p149) -- Line: 680
    -- upvalues: LocalPlayer (copy), u142 (copy), u144 (ref), u143 (copy), u34 (ref)
    local Character = LocalPlayer.Character;

    if Character then
        Character = Character:FindFirstChildOfClass("Humanoid");
    end;

    if Character then
        Character = Character.SeatPart;
    end;

    local v150 = Character and u142[Character.Name] and Character.Parent;
    local v151;

    if v150 then
        v151 = v150:FindFirstChild("PanelLights");
    else
        v151 = v150;
    end;

    if not v151 then
        if not u144 then
            return;
        end;

        for i in u144.Lamps do
            if i.Transparency ~= 1 then
                i.Transparency = 1;
            end;
        end;

        local Glow = u144.Glow;

        if Glow then
            Glow.Brightness = 0;
            Glow.Enabled = false;
        end;

        u144 = nil;

        return;
    end;

    if not u144 or u144.Heli ~= v150 then
        if u144 then
            for i in u144.Lamps do
                if i.Transparency ~= 1 then
                    i.Transparency = 1;
                end;
            end;

            local Glow = u144.Glow;

            if Glow then
                Glow.Brightness = 0;
                Glow.Enabled = false;
            end;

            u144 = nil;
        end;

        local v152 = {};

        for _, child in v151:GetChildren() do
            local v153 = child:IsA("BasePart") and child:GetAttribute("PanelLight");

            if v153 then
                v152[child] = v153;
            end;
        end;

        u144 = {
            Heli = v150,
            Lamps = v152,
            Glow = v151:FindFirstChild("RwrLight", true)
        };
    end;

    local v154;

    if v150:GetAttribute("EngineRunning") == true then
        v154 = v150:GetAttribute("WeaponMode");
    else
        v154 = false;
    end;

    local v155 = v150:GetAttribute("SamLock") or 0;
    local v156 = false;
    local v157 = false;

    if v155 >= 2 then
        local v158 = u143[math.floor(p148 * 12) % #u143 + 1];
        v156 = v158[1];
        v157 = v158[2];
    elseif v155 >= 1 then
        if p148 - u34 < 0.3 then
            v156 = true;
        else
            v156 = false;
        end;
    end;

    for i, v in u144.Lamps do
        local v159 = (v == "RwrOuter" and v156 and v156 or (v == "RwrInner" and v157 and v157 or v == v154)) and 0 or 1;

        if i.Transparency ~= v159 then
            i.Transparency = v159;
        end;
    end;

    local Glow = u144.Glow;

    if Glow then
        local v160 = ((v156 and 1 or 0) + (v157 and 1 or 0)) * 1.5;
        local v161 = Glow.Brightness + (v160 - Glow.Brightness) * math.min(1, p149 * 25);
        local v162 = v161 < 0.02 and v160 == 0 and 0 or v161;

        if v162 ~= Glow.Brightness then
            Glow.Brightness = v162;
        end;

        local v163 = v162 > 0;

        if Glow.Enabled ~= v163 then
            Glow.Enabled = v163;
        end;
    end;
end;

SamSite.OnClientEvent:Connect(function(p164, ...) -- Line: 732
    -- upvalues: onLaunch (copy), u35 (copy), removeMissile (copy), VFXModule (copy), onKick (copy), onFlares (copy)
    if p164 == "Launch" then
        onLaunch(...);

        return;
    end;

    if p164 ~= "Boom" then
        if p164 == "Kick" then
            onKick(...);

            return;
        end;

        if p164 == "Flares" then
            onFlares(...);
        end;

        return;
    end;

    local v165, u166, u167 = ...;

    if u35[v165] then
        removeMissile(v165);
    end;

    task.spawn(function() -- Line: 419
        -- upvalues: VFXModule (ref), u166 (copy), u167 (copy)
        VFXModule:CreateExplosion(CFrame.new(u166), u167 and 1.4 or 1.1, nil, "Rocket");
    end);
end);
SamSiteStream.OnClientEvent:Connect(function(p168) -- Line: 402, Name: onState
    -- upvalues: u35 (copy)
    local os_clock_ret = os.clock();

    for i = 1, #p168, 4 do
        local v169 = u35[p168[i]];
        local v170;

        if v169 then
            v169.Offset = v169.Render - p168[i + 1];
            local v171 = p168[i + 2];
            local v172 = p168[i + 3];
            v169.Pos = p168[i + 1];
            v169.Vel = v171;
            v169.Acc = v172;
            v169.StateTime = os_clock_ret;
            v169.LastState = os_clock_ret;
            v170 = i;
        else
            v170 = i;
        end;
    end;
end);
RunService.RenderStepped:Connect(function(p173) -- Line: 746
    -- upvalues: u37 (ref), u38 (ref), scanSites (copy), u5 (copy), animateSites (copy), u35 (copy), stepMissiles (copy), u33 (copy), stepFlares (copy), stepAlarm (copy), stepPanel (copy)
    local os_clock_ret = os.clock();
    local Position = workspace.CurrentCamera.CFrame.Position;
    local v174 = (not u37 or p173 <= 0) and Vector3.new(0, 0, 0) or (Position - u37) / p173;
    local v175 = v174.Magnitude > 400 and Vector3.new(0, 0, 0) or v174;
    u37 = Position;

    if os_clock_ret - u38 >= 2 then
        u38 = os_clock_ret;
        scanSites();
    end;

    if next(u5) then
        animateSites(p173, Position);
    end;

    if next(u35) then
        stepMissiles(p173, os_clock_ret, Position, v175);
    end;

    if #u33 > 0 then
        stepFlares(Position);
    end;

    stepAlarm(os_clock_ret);
    stepPanel(os_clock_ret, p173);
end);