-- Players.Togglewidget0157.PlayerScripts.MilitaryController
-- Decompiled with Potassium's decompiler.

local ReplicatedStorage = game:GetService("ReplicatedStorage");
local RunService = game:GetService("RunService");
local Lighting = game:GetService("Lighting");
local CollectionService = game:GetService("CollectionService");
local UserInputService = game:GetService("UserInputService");
local GuiService = game:GetService("GuiService");
local Modules = ReplicatedStorage:WaitForChild("Modules");
local ClientSignals = ReplicatedStorage:WaitForChild("ClientSignals");
local MilitaryRigs = ReplicatedStorage:WaitForChild("MilitaryRigs", (1 / 0));

if not MilitaryRigs:GetAttribute("Ready") then
    MilitaryRigs:GetAttributeChangedSignal("Ready"):Wait();
end;

local VMs = ReplicatedStorage:WaitForChild("VMs");
local Animals = workspace:WaitForChild("Animals");
local MilitaryInfo = require(Modules:WaitForChild("MilitaryInfo"));
local MilitaryState = require(Modules:WaitForChild("MilitaryState"));
local VFXModule = require(Modules:WaitForChild("VFXModule"));
local ToolInfo = require(Modules:WaitForChild("ToolInfo"));
local MilitaryStream = ClientSignals:WaitForChild("MilitaryStream");
local MilitaryEvents = ClientSignals:WaitForChild("MilitaryEvents");
local Replication = MilitaryInfo.Replication;
local Client = MilitaryInfo.Client;
local u1;

if UserInputService.TouchEnabled and (not UserInputService.KeyboardEnabled and Client.Mobile) then
    u1 = table.clone(Client);

    for i, v in Client.Mobile do
        u1[i] = v;
    end;
else
    u1 = Client;
end;

if GuiService:IsTenFootInterface() and u1.Mobile then
    u1 = table.clone(u1);
    u1.PrewarmRigs = u1.Mobile.PrewarmRigs;
end;

local CFrame_new_ret = CFrame.new(0, -5000, 0);
local GlobalAnims = VMs:WaitForChild("Small Medkit"):WaitForChild("GlobalAnims");
local u2 = {};
local u3 = {
    Crouch = true,
    Heal = true
};
local u4 = { Vector3.new(0, 0, 0), Vector3.new(3, 0, 0), Vector3.new(-3, 0, 0), Vector3.new(0, 0, 3), Vector3.new(0, 0, -3) };
local u5 = {
    UpperTorso = true,
    LowerTorso = true
};

for i = 0, 7 do
    local v6 = i * 3.141592653589793 / 4;
    local math_cos_ret = math.cos(v6);
    local math_sin_ret = math.sin(v6);
    local v7 = Vector3.new(math_cos_ret, 0, math_sin_ret) * 60;
    table.insert(u2, v7);
    local _ = i;
end;

local workspace_CurrentCamera = workspace.CurrentCamera;
local MilitaryVisuals = Animals:WaitForChild("MilitaryVisuals", (1 / 0));
local Entries = MilitaryState.Entries;
local u8 = {};
local u9 = {};
local u10 = {};
local u11 = {};
local u12 = {};
local u13 = {};
local u14 = {};
local u15 = {};
local u16 = {};

local function PrepareParts(p17, p18) -- Line: 111
    -- upvalues: u5 (copy)
    local v19 = {};

    for _, descendant in p17:GetDescendants() do
        if descendant:IsA("BasePart") then
            table.insert(v19, descendant);
            descendant.Anchored = descendant.Name == "HumanoidRootPart";
            local v20;

            if p18 then
                v20 = u5[descendant.Name] == true;
            else
                v20 = p18;
            end;

            descendant.CanCollide = v20;
            descendant.CanTouch = false;
        end;
    end;

    return v19;
end;

local function GunOf(p21) -- Line: 126
    for _, child in p21:GetChildren() do
        if child.Name == "Default" and (child:FindFirstChild("Attachments") or child:FindFirstChild("FlashPart", true)) then
            return child;
        end;
    end;

    return nil;
end;

local function FlashlightOf(p22) -- Line: 137
    -- upvalues: GunOf (copy)
    local v23 = GunOf(p22);

    if v23 then
        v23 = v23:FindFirstChild("Attachments");
    end;

    if v23 then
        v23 = v23:FindFirstChild("Weapon Flashlight");
    end;

    return v23;
end;

local function FlashlightGlare(p24) -- Line: 143
    -- upvalues: GunOf (copy), CollectionService (copy)
    local v25 = GunOf(p24);

    if v25 then
        v25 = v25:FindFirstChild("Attachments");
    end;

    if v25 then
        v25 = v25:FindFirstChild("Weapon Flashlight");
    end;

    if v25 then
        v25 = v25:FindFirstChild("Base");
    end;

    if v25 then
        v25 = v25:FindFirstChild("Glare");
    end;

    if not v25 then
        return nil;
    end;

    v25.Enabled = false;
    CollectionService:AddTag(p24, "FlashlightHolder");

    return v25;
end;

local function WaitForFlashlight(p26) -- Line: 155
    -- upvalues: GunOf (copy)
    if not p26:GetAttribute("Flashlight") then
        return;
    end;

    local os_clock_ret = os.clock();

    while os.clock() - os_clock_ret < 5 do
        local v27 = GunOf(p26);

        if v27 then
            v27 = v27:FindFirstChild("Attachments");
        end;

        if v27 then
            v27 = v27:FindFirstChild("Weapon Flashlight");
        end;

        if v27 then
            v27 = v27:FindFirstChild("Base");
        end;

        if v27 and v27:FindFirstChild("Glare") then
            return;
        end;

        task.wait();
    end;
end;

local function SetFlashlight(p28, p29) -- Line: 166
    if p28.Glare and p28.Glare.Enabled ~= p29 then
        p28.Glare.Enabled = p29;
    end;
end;

local function BuildRig(p30) -- Line: 172
    -- upvalues: MilitaryRigs (copy), WaitForFlashlight (copy), CFrame_new_ret (copy), PrepareParts (copy), MilitaryVisuals (copy), u1 (ref), VMs (copy), GlobalAnims (copy), GunOf (copy), MilitaryInfo (copy), ToolInfo (copy), u12 (copy), CollectionService (copy)
    local v31 = MilitaryRigs:WaitForChild(p30);
    v31:WaitForChild("HumanoidRootPart");
    v31:WaitForChild("AnimationController");
    v31:WaitForChild("Animations");
    WaitForFlashlight(v31);
    local v32 = v31:Clone();
    v32.Name = "MilitaryHitbox";
    local HumanoidRootPart = v32.HumanoidRootPart;
    HumanoidRootPart.CFrame = CFrame_new_ret;
    local v33 = PrepareParts(v32, true);
    v32.Parent = MilitaryVisuals;
    local u34 = v32:FindFirstChildOfClass("AnimationController"):FindFirstChildOfClass("Animator");
    local u35 = {};

    local function Load(p36, p37) -- Line: 195
        -- upvalues: u34 (copy), u1 (ref), u35 (copy)
        for _, child in p36:GetChildren() do
            if child:IsA("Animation") then
                local v38 = p37 .. child.Name;
                local v39 = u34:LoadAnimation(child);
                local v40 = u1.ClipPriority[v38];

                if v40 then
                    v39.Priority = v40;
                end;

                u35[v38] = v39;
            end;
        end;
    end;

    Load(v32:WaitForChild("Animations"), "");
    Load(VMs[p30].GlobalAnims, "Weapon");
    Load(GlobalAnims, "Medkit");
    local v41 = {};

    for _, descendant in v32:GetDescendants() do
        if descendant:IsA("Motor6D") then
            v41[descendant.Name] = descendant;
        end;
    end;

    local v42 = GunOf(v32);
    local v43 = {};
    local v44 = {};

    if not MilitaryInfo.Weapons[p30].Boss then
        local v45 = MilitaryRigs:WaitForChild("Medkit"):Clone();
        local Weld = Instance.new("Weld");
        Weld.Part0 = v32.RightHand;
        Weld.Part1 = v45.PrimaryPart;
        Weld.C0 = ToolInfo["Small Medkit"].Offsets.Global;
        Weld.Parent = v45.PrimaryPart;

        for _, descendant in v45:GetDescendants() do
            if descendant:IsA("BasePart") then
                descendant.Anchored = false;
                descendant.CanCollide = false;
                descendant.CanTouch = false;
                descendant.Massless = true;
                descendant.LocalTransparencyModifier = 1;
                table.insert(v43, descendant);
            end;
        end;

        v45.Parent = v32;

        for _, v in v42 and (v42:GetDescendants() or {}) or {} do
            if v:IsA("BasePart") then
                table.insert(v44, v);
            end;
        end;
    end;

    local v46 = {
        Kind = "Rig",
        Shadows = true,
        PoolKey = "Rig:" .. p30,
        RigName = p30,
        MedkitParts = v43,
        GunParts = v44,
        Root = HumanoidRootPart,
        Parts = v33,
        Tracks = u35,
        Waist = v41.Waist
    };
    v46.WaistC0 = v41.Waist and v41.Waist.C0;
    v46.Neck = v41.Neck;
    v46.NeckC0 = v41.Neck and v41.Neck.C0;

    if v42 then
        v42 = v42:FindFirstChild("FlashPart", true);
    end;

    v46.FlashPart = v42;
    v46.Walk = HumanoidRootPart:FindFirstChild("Walk");
    local v47 = GunOf(v32);

    if v47 then
        v47 = v47:FindFirstChild("Attachments");
    end;

    if v47 then
        v47 = v47:FindFirstChild("Weapon Flashlight");
    end;

    if v47 then
        v47 = v47:FindFirstChild("Base");
    end;

    if v47 then
        v47 = v47:FindFirstChild("Glare");
    end;

    if v47 then
        v47.Enabled = false;
        CollectionService:AddTag(v32, "FlashlightHolder");
    else
        v47 = nil;
    end;

    v46.Glare = v47;
    u12[v32] = v46;

    return v32;
end;

local function ApplyPose(p48) -- Line: 250
    -- upvalues: u16 (copy)
    local v49 = u16[p48.RigName];

    if not v49 then
        return;
    end;

    for _, v in p48.Motors do
        local v50 = v49[v[1].Name];

        if v50 then
            v[1].C0 = v[2] * v50;
        end;
    end;
end;

local function BuildImpostor(p51) -- Line: 261
    -- upvalues: MilitaryRigs (copy), WaitForFlashlight (copy), CFrame_new_ret (copy), PrepareParts (copy), GunOf (copy), CollectionService (copy), ApplyPose (copy), u12 (copy), MilitaryVisuals (copy)
    local v52 = MilitaryRigs:WaitForChild(p51);
    WaitForFlashlight(v52);
    local v53 = v52:Clone();
    v53.Name = "MilitaryHitbox";
    v53:FindFirstChildOfClass("AnimationController"):Destroy();
    local HumanoidRootPart = v53.HumanoidRootPart;
    HumanoidRootPart.CFrame = CFrame_new_ret;
    local v54 = PrepareParts(v53, false);

    for _, v in v54 do
        v.CastShadow = false;
    end;

    local v55 = {};

    for _, descendant in v53:GetDescendants() do
        if descendant:IsA("Motor6D") then
            table.insert(v55, { descendant, descendant.C0 });
        end;
    end;

    local v56 = {
        Kind = "Impostor",
        PoolKey = "Impostor:" .. p51,
        RigName = p51,
        Root = HumanoidRootPart,
        Parts = v54,
        Motors = v55
    };
    local v57 = GunOf(v53);

    if v57 then
        v57 = v57:FindFirstChild("Attachments");
    end;

    if v57 then
        v57 = v57:FindFirstChild("Weapon Flashlight");
    end;

    if v57 then
        v57 = v57:FindFirstChild("Base");
    end;

    if v57 then
        v57 = v57:FindFirstChild("Glare");
    end;

    if v57 then
        v57.Enabled = false;
        CollectionService:AddTag(v53, "FlashlightHolder");
    else
        v57 = nil;
    end;

    v56.Glare = v57;
    ApplyPose(v56);
    u12[v53] = v56;
    v53.Parent = MilitaryVisuals;

    return v53;
end;

local function CapturePose(p58) -- Line: 287
    -- upvalues: u16 (copy), u12 (copy), ApplyPose (copy)
    if u16[p58.RigName] or p58.Playing ~= "Idle" then
        return;
    end;

    local Idle = p58.Tracks.Idle;

    if not (Idle and (Idle.IsPlaying and Idle.TimePosition > 0.2)) then
        return;
    end;

    local v59 = {};

    for _, descendant in p58.Root.Parent:GetDescendants() do
        if descendant:IsA("Motor6D") then
            v59[descendant.Name] = descendant.Transform;
        end;
    end;

    u16[p58.RigName] = v59;

    for _, v in u12 do
        if v.Kind == "Impostor" and v.RigName == p58.RigName then
            ApplyPose(v);
        end;
    end;
end;

local function Acquire(p60, p61) -- Line: 303
    -- upvalues: u8 (copy), u10 (copy), u11 (copy), BuildRig (copy), BuildImpostor (copy), u12 (copy)
    local v62 = p60 .. ":" .. p61;
    local v63 = u8[v62];
    local v64;

    if v63 then
        v64 = table.remove(v63);
    else
        v64 = v63;
    end;

    if v63 then
        u10[v62] = math.min(u10[v62] or 0, #v63);
        u11[v62] = nil;
    end;

    local v65 = v64 or (p60 == "Rig" and BuildRig(p61) or BuildImpostor(p61));
    local v66 = u12[v65];
    v65.Name = "MilitaryHitbox";

    if v66.Faded then
        v66.Faded = nil;

        for _, v in v66.Parts do
            v.LocalTransparencyModifier = 0;
        end;
    end;

    return v65, v66;
end;

local function SetHealVisual(p67, p68) -- Line: 326
    if p67.Healing == p68 or not p67.MedkitParts then
        return;
    end;

    p67.Healing = p68;

    for _, v in p67.MedkitParts do
        v.LocalTransparencyModifier = p68 and 0 or 1;
    end;

    for _, v in p67.GunParts do
        v.LocalTransparencyModifier = p68 and 1 or 0;
    end;
end;

local function StopTracks(p69) -- Line: 337
    for _, v in p69.Tracks do
        if v.IsPlaying then
            v:Stop(0);
        end;
    end;

    p69.Playing = nil;
    p69.PlayingArms = nil;
    p69.Throttled = false;

    if p69.Walk then
        p69.Walk:Stop();
    end;
end;

local function Release(p70) -- Line: 347
    -- upvalues: u12 (copy), StopTracks (copy), CFrame_new_ret (copy), u8 (copy), u10 (copy), MilitaryInfo (copy), u9 (copy), u1 (ref)
    local v71 = u12[p70];

    if not v71 then
        return;
    end;

    if v71.Glare and v71.Glare.Enabled ~= false then
        v71.Glare.Enabled = false;
    end;

    if v71.Kind == "Rig" then
        StopTracks(v71);

        if v71.Healing ~= false and v71.MedkitParts then
            v71.Healing = false;

            for _, v in v71.MedkitParts do
                v.LocalTransparencyModifier = 1;
            end;

            for _, v in v71.GunParts do
                v.LocalTransparencyModifier = 0;
            end;
        end;

        v71.FlinchT = nil;

        if v71.Waist then
            v71.Waist.C0 = v71.WaistC0;
        end;

        if v71.Neck then
            v71.Neck.C0 = v71.NeckC0;
        end;
    end;

    v71.Root.CFrame = CFrame_new_ret;
    local v72 = u8[v71.PoolKey];

    if not v72 then
        v72 = {};
        u8[v71.PoolKey] = v72;
        u10[v71.PoolKey] = 0;
        local v73 = MilitaryInfo.Weapons[v71.RigName];
        u9[v71.PoolKey] = v71.Kind == "Rig" and (v73 and v73.Boss and 1 or (u1.PrewarmRigs or 2)) or 2;
    end;

    table.insert(v72, p70);
end;

local os_clock_ret = os.clock();

local function TrimPools(p74) -- Line: 375
    -- upvalues: os_clock_ret (ref), u8 (copy), u10 (copy), u9 (copy), u11 (copy), u12 (copy)
    if p74 - os_clock_ret >= 60 then
        os_clock_ret = p74;

        for i, v in u8 do
            local v75 = math.min(u10[i] or 0, #v) - (u9[i] or 2);
            u11[i] = v75 > 0 and v75 and v75 or nil;
            u10[i] = #v;
        end;
    end;

    local v76 = 2;

    for i, v in u11 do
        local v77 = u8[i];
        local v78 = u9[i] or 2;
        local v79 = i;
        local v80 = v;

        while v76 > 0 and (v80 > 0 and v78 < #v77) do
            local table_remove_ret = table.remove(v77, 1);
            u12[table_remove_ret] = nil;
            table_remove_ret:Destroy();
            v80 = v80 - 1;
            v76 = v76 - 1;
        end;

        u10[v79] = math.min(u10[v79] or 0, #v77);

        if v80 <= 0 or (v78 >= #v77 or not v80) then
            v80 = nil;
        end;

        u11[v79] = v80;

        if v76 <= 0 then
            break;
        end;
    end;
end;

local function SetShadows(p81, p82) -- Line: 401
    if p81.Shadows == p82 then
        return;
    end;

    p81.Shadows = p82;

    for _, v in p81.Parts do
        if v ~= p81.Root then
            v.CastShadow = p82;
        end;
    end;
end;

local function PlayPose(p83, p84, p85) -- Line: 414
    -- upvalues: u1 (ref)
    local v86 = u1.Poses[p84] or u1.Poses.Idle;
    local v87 = v86[1];
    local v88 = v86[2];

    if not p83.Tracks[v88] then
        v88 = u1.Poses.Idle[2];
    end;

    if p83.Playing ~= v87 then
        local v89 = p83.Playing and p83.Tracks[p83.Playing];

        if v89 then
            v89:Stop(0.2);
        end;

        local v90 = p83.Tracks[v87];

        if v90 then
            v90:Play(0.2);
        end;

        p83.Playing = v87;
        p83.Throttled = false;
    end;

    if p83.PlayingArms ~= v88 then
        local v91 = p83.PlayingArms and p83.Tracks[p83.PlayingArms];

        if v91 then
            v91:Stop(0.2);
        end;

        local v92 = p83.Tracks[v88];

        if v92 then
            v92:Play(0.2);
        end;

        p83.PlayingArms = v88;
    end;

    p83.PlaySpeed = p85 or 1;
    local v93 = p83.Tracks[v87];

    if v93 and (not p83.Throttled and v93.Speed ~= p83.PlaySpeed) then
        v93:AdjustSpeed(p83.PlaySpeed);
    end;
end;

local function AnimFpsFor(p94) -- Line: 442
    -- upvalues: u1 (ref)
    for _, v in u1.AnimFpsTiers do
        if p94 <= v[1] then
            return v[2];
        end;
    end;

    return u1.AnimFpsTiers[#u1.AnimFpsTiers][2];
end;

local function ThrottleAnim(p95, p96, p97) -- Line: 449
    local v98 = p95.Playing and p95.Tracks[p95.Playing];

    if not v98 then
        return;
    end;

    if p96 <= 0 then
        if p95.Throttled then
            p95.Throttled = false;
            v98:AdjustSpeed(p95.PlaySpeed or 1);
        end;

        return;
    end;

    if not p95.Throttled then
        p95.Throttled = true;
        p95.AnimAccum = math.random() / p96;
        v98:AdjustSpeed(0);
    end;

    p95.AnimAccum = p95.AnimAccum + p97;

    if p95.AnimAccum >= 1 / p96 then
        if v98.Length > 0 then
            v98.TimePosition = (v98.TimePosition + p95.AnimAccum * (p95.PlaySpeed or 1)) % v98.Length;
        end;

        p95.AnimAccum = 0;
    end;
end;

local function UpdateFlinch(p99, p100) -- Line: 475
    -- upvalues: u1 (ref)
    local FlinchT = p99.FlinchT;

    if not FlinchT then
        return;
    end;

    local v101 = FlinchT + p100;
    local v102 = u1.FlinchTime <= v101;
    local v103 = v102 and 0 or math.sin(3.141592653589793 * v101 / u1.FlinchTime);

    if p99.Waist then
        p99.Waist.C0 = p99.WaistC0 * CFrame.Angles(math.rad(u1.FlinchAngle) * v103, 0, 0);
    end;

    if p99.Neck then
        p99.Neck.C0 = p99.NeckC0 * CFrame.Angles(math.rad(p99.FlinchHead and u1.HeadFlinchAngle or u1.FlinchAngle * 0.5) * v103, 0, 0);
    end;

    if v102 or not v101 then
        v101 = nil;
    end;

    p99.FlinchT = v101;
end;

local function WalkClip(p104, p105) -- Line: 498
    -- upvalues: u1 (ref)
    local MoveDir = p104.MoveDir;

    if not MoveDir then
        return "Walk";
    end;

    local Target = p104.Target;
    local v106 = Target.LookVector:Dot(MoveDir);
    local v107 = Target.RightVector:Dot(MoveDir);
    local DirHysteresis = u1.DirHysteresis;
    local WalkClip = p104.WalkClip;
    local v108;

    if math.abs(v107) > math.abs(v106) + DirHysteresis then
        v108 = v107 > 0 and "WalkRight" or "WalkLeft";
    else
        v108 = v106 < -DirHysteresis and "WalkBack" or (math.abs(v107) + DirHysteresis < v106 and "Walk" or WalkClip);
    end;

    local v109 = not (v108 and p105.Tracks[u1.Poses[v108][1]]) and "Walk" or v108;
    p104.WalkClip = v109;

    return v109;
end;

local function Animate(p110, p111, p112, p113) -- Line: 518
    -- upvalues: PlayPose (copy), WalkClip (copy), u1 (ref), ThrottleAnim (copy), SetHealVisual (copy), CapturePose (copy)
    local Pose = p110.Pose;

    if Pose == "Walk" then
        PlayPose(p111, WalkClip(p110, p111), (math.clamp(p110.Speed / u1.WalkClipSpeed, 0.6, 1.8)));
    elseif Pose == "Run" then
        p110.WalkClip = nil;
        PlayPose(p111, Pose, (math.clamp(p110.Speed / u1.RunClipSpeed, 0.6, 1.6)));
    elseif Pose == "Reload" and p110.Speed > u1.ReloadRunSpeed then
        p110.WalkClip = nil;
        PlayPose(p111, "RunReload", (math.clamp(p110.Speed / u1.RunClipSpeed, 0.6, 1.6)));
    else
        p110.WalkClip = nil;
        PlayPose(p111, Pose);
    end;

    local v114 = p111;
    local v115;

    for _, v in u1.AnimFpsTiers do
        if p112 <= v[1] then
            v115 = v[2];
            break;
        end;
    end;

    v115 = u1.AnimFpsTiers[#u1.AnimFpsTiers][2];
    ThrottleAnim(p111, v115, p113);
    SetHealVisual(v114, Pose == "Heal");
    local Walk = v114.Walk;

    if Walk then
        local v116;

        if Pose == "Walk" or (Pose == "Run" or Pose == "Reload" and p110.Speed > u1.ReloadRunSpeed) then
            v116 = p112 <= u1.AnimDistance;
        else
            v116 = false;
        end;

        if v116 and not Walk.IsPlaying then
            Walk:Play();
        elseif not v116 and Walk.IsPlaying then
            Walk:Stop();
        end;
    end;

    CapturePose(v114);
end;

local function DropVisual(p117) -- Line: 551
    -- upvalues: Release (copy)
    if p117.Visual then
        Release(p117.Visual);
        p117.Visual = nil;
        p117.Data = nil;
        p117.Kind = nil;
    end;
end;

local function RemoveEntry(p118) -- Line: 560
    -- upvalues: Entries (copy), Release (copy)
    local v119 = Entries[p118];

    if not v119 then
        return;
    end;

    Entries[p118] = nil;

    if v119.Visual then
        Release(v119.Visual);
        v119.Visual = nil;
        v119.Data = nil;
        v119.Kind = nil;
    end;
end;

local function OnDead(p120) -- Line: 569
    -- upvalues: u13 (copy), Entries (copy), u14 (copy)
    u13[p120] = os.clock();
    local v121 = Entries[p120];

    if not v121 then
        return;
    end;

    Entries[p120] = nil;
    local Visual = v121.Visual;
    local Data = v121.Data;

    if not Visual then
        return;
    end;

    Visual.Name = "MilitaryCorpse";

    if Data.Glare and Data.Glare.Enabled ~= false then
        Data.Glare.Enabled = false;
    end;

    if Data.Kind == "Rig" then
        for _, v in Data.Tracks do
            if v.IsPlaying then
                v:AdjustSpeed(0);
            end;
        end;

        if Data.Walk then
            Data.Walk:Stop();
        end;
    end;

    local v122 = { Visual, Data, os.clock() };
    table.insert(u14, v122);
end;

local RaycastParams_new_ret = RaycastParams.new();
RaycastParams_new_ret.FilterType = Enum.RaycastFilterType.Exclude;

local function IsIndoors(p123) -- Line: 590
    -- upvalues: Animals (copy), RaycastParams_new_ret (copy), u4 (copy), u2 (copy)
    local v124 = {
        Animals,
        workspace:FindFirstChild("VFX"),
        workspace:FindFirstChild("Trees"),
        workspace:FindFirstChild("Plants")
    };
    local Character = game:GetService("Players").LocalPlayer.Character;

    if Character then
        table.insert(v124, Character);
    end;

    RaycastParams_new_ret.FilterDescendantsInstances = v124;
    local v125 = p123 + Vector3.new(0, 2, 0);
    local v126 = 0;

    for _, v in u4 do
        if workspace:Raycast(v125 + v, Vector3.new(0, 50, 0), RaycastParams_new_ret) then
            v126 = v126 + 1;
        end;
    end;

    if v126 < 3 then
        return false;
    end;

    local v127 = 0;

    for _, v in u2 do
        if workspace:Raycast(v125, v, RaycastParams_new_ret) then
            v127 = v127 + 1;
        end;
    end;

    return v127 >= 7;
end;

local function UpdateFlashlights() -- Line: 613
    -- upvalues: Lighting (copy), Entries (copy), IsIndoors (copy)
    local ClockTime = Lighting.ClockTime;
    local v128 = ClockTime >= 18.5 and true or ClockTime < 5.5;
    local v129 = 0;

    for _, v in Entries do
        local Data = v.Data;

        if Data and Data.Glare then
            local v130;

            if v128 and not Data.Healing then
                local IndoorCheckedAt = v.IndoorCheckedAt;

                if (not IndoorCheckedAt or (v.TargetPos - IndoorCheckedAt).Magnitude >= 4) and v129 < 3 then
                    v129 = v129 + 1;
                    v.IndoorCheckedAt = v.TargetPos;
                    v.Indoors = IsIndoors(v.TargetPos);
                end;

                if v.Indoors == false then
                    v130 = true;
                else
                    v130 = false;
                end;
            else
                v130 = false;
            end;

            if Data.Glare and Data.Glare.Enabled ~= v130 then
                Data.Glare.Enabled = v130;
            end;
        end;
    end;
end;

local function BodyPosition(p131) -- Line: 634
    local v132 = p131.PrimaryPart or p131:FindFirstChild("UpperTorso");

    if v132 then
        v132 = v132.Position;
    end;

    return v132;
end;

local function UpdateDying(p133) -- Line: 639
    -- upvalues: u15 (copy), u1 (ref), u14 (copy), Release (copy)
    for i, v in u15 do
        if not i.Parent or p133 - v > u1.BodyWaitTime then
            u15[i] = nil;
        end;
    end;

    for i = #u14, 1, -1 do
        local v134 = u14[i];
        local v135 = v134[1];
        local v136 = v134[2];
        local v137 = p133 - v134[3] >= u1.BodyWaitTime;
        local v138;

        if v137 then
            v138 = i;
        else
            local Position = v136.Root.Position;
            v138 = i;

            for i2 in u15 do
                local v139 = i2.PrimaryPart or i2:FindFirstChild("UpperTorso");

                if v139 then
                    v139 = v139.Position;
                end;

                if v139 and (v139 - Position).Magnitude <= u1.BodyMatchRadius then
                    u15[i2] = nil;
                    v137 = true;
                    break;
                end;
            end;
        end;

        if v137 then
            table.remove(u14, v138);

            for _, v in v136.Parts do
                v.LocalTransparencyModifier = 1;
            end;

            v136.Faded = true;
            Release(v135);
        end;
    end;
end;

local function SetTarget(p140, p141, p142) -- Line: 673
    local Position = p141.Position;
    local Magnitude = (Position - p140.TargetPos).Magnitude;
    local v143 = p142 - p140.TargetTime;

    if Magnitude > 0.01 then
        local v144 = (Position - p140.TargetPos) * Vector3.new(1, 0, 1);
        p140.Speed = v144.Magnitude / math.max(v143, 0.03333333333333333);
        p140.MoveDir = v144.Magnitude > 0.001 and v144.Unit or nil;
        p140.MovedTime = p142;
    end;

    if Magnitude > 0.01 or p141.LookVector:Dot(p140.Target.LookVector) < 0.9999 then
        p140.TweenFrom = (p140.CF.Position - Position).Magnitude > 15 and p141 and p141 or p140.CF;
        p140.TweenStart = p142;
        p140.TweenTime = math.clamp(v143, 0.03333333333333333, 0.6);
    end;

    p140.Target = p141;
    p140.TargetPos = Position;
    p140.TargetTime = p142;
end;

MilitaryStream.OnClientEvent:Connect(function(p145) -- Line: 693
    -- upvalues: u13 (copy), Replication (copy), Entries (copy), MilitaryInfo (copy), SetTarget (copy)
    if typeof(p145) ~= "buffer" then
        return;
    end;

    local buffer_len_ret = buffer.len(p145);

    if buffer_len_ret < 2 then
        return;
    end;

    local buffer_readu16_ret = buffer.readu16(p145, 0);

    if buffer_len_ret < buffer_readu16_ret * 10 + 2 then
        return;
    end;

    local os_clock_ret2 = os.clock();

    for i = 0, buffer_readu16_ret - 1 do
        local v146, v147, v148, v149;
        local v150 = 0;

        while true do
            if v150 == 0 then
                v150 = -1;
                v146 = i * 10 + 2;
                v147 = buffer.readu16(p145, v146);
                v148 = u13[v147];

                if v148 then
                    v150 = 2;
                    continue;
                end;

                v150 = 1;
                continue;
            elseif v150 == 1 then
                v150 = -1;
                local v151 = buffer.readi16(p145, v146 + 2) / 4;
                local v152 = buffer.readi16(p145, v146 + 4) / 4;
                local v153 = buffer.readi16(p145, v146 + 6) / 4;
                local v154 = buffer.readu8(p145, v146 + 8) / 255 * 6.283185307179586;
                local buffer_readu8_ret = buffer.readu8(p145, v146 + 9);
                local v155 = Replication.States[buffer_readu8_ret % 8 + 1] or "Idle";
                local v156 = Replication.Rigs[buffer_readu8_ret // 8 + 1] or Replication.Rigs[1];
                local v157 = CFrame.new(v151, v152, v153) * CFrame.Angles(0, v154, 0);
                local v158 = Entries[v147];

                if v158 then
                    SetTarget(v158, v157, os_clock_ret2);
                else
                    v158 = {
                        MovedTime = 0,
                        Speed = 0,
                        FarTimer = 0,
                        Id = v147,
                        Weapon = v156,
                        Boss = MilitaryInfo.Weapons[v156].Boss == true,
                        CF = v157,
                        Target = v157,
                        TargetPos = v157.Position,
                        TargetTime = os_clock_ret2
                    };
                    Entries[v147] = v158;
                end;

                v158.Pose = v155;
                v158.Heard = os_clock_ret2;
                v149 = i;
                v150 = 3;
                continue;
            elseif v150 == 2 then
                v150 = -1;

                if os_clock_ret2 - v148 >= 3 then
                    u13[v147] = nil;
                    v150 = 1;
                    continue;
                end;

                v149 = i;
                v150 = 3;
                continue;
            elseif v150 == 3 then
                v150 = -1;
                break;
            else
                break;
            end;
        end;
    end;
end);

local function HandleEvent(p159, p160, p161, p162) -- Line: 739
    -- upvalues: OnDead (copy), MilitaryState (copy), Entries (copy), u1 (ref), VFXModule (copy)
    if p159 == "D" then
        OnDead(p160);

        return;
    end;

    if p159 == "S" then
        MilitaryState.FireBossSpawned(p161);

        return;
    end;

    local v163 = Entries[p160];
    local v164;

    if v163 then
        v164 = v163.Data;
    else
        v164 = v163;
    end;

    if not (v164 and (v164.Kind == "Rig" and (v163.Dist and v163.Dist <= u1.AnimDistance))) then
        return;
    end;

    if p159 ~= "F" then
        if p159 == "H" then
            v164.FlinchT = 0;
            v164.FlinchHead = p161 == true;
        end;

        return;
    end;

    local FlashPart = v164.FlashPart;

    if not FlashPart then
        return;
    end;

    for i = 0, (tonumber(p161) or 1) - 1 do
        task.delay(i * (tonumber(p162) or 0.1), VFXModule.FlashPart, VFXModule, FlashPart);
        local _ = i;
    end;
end;

MilitaryEvents.OnClientEvent:Connect(function(p165, p166) -- Line: 763
    -- upvalues: HandleEvent (copy), Entries (copy), Release (copy)
    if type(p165) == "table" then
        for _, v in p165 do
            if type(v) == "table" then
                local v167 = v[1];
                local v168 = v[2];

                if type(v168) == "number" then
                    local success, result = pcall(HandleEvent, v167, v168, v[3], v[4]);

                    if not success then
                        warn("[MilitaryController] event failed -", result);
                    end;
                end;
            end;
        end;
    end;

    if type(p166) == "table" then
        for _, v in p166 do
            local v169 = Entries[v];

            if v169 then
                Entries[v] = nil;

                if v169.Visual then
                    Release(v169.Visual);
                    v169.Visual = nil;
                    v169.Data = nil;
                    v169.Kind = nil;
                end;
            end;
        end;
    end;
end);
local u170 = {};
local u171 = {};
local u172 = {};
RunService.RenderStepped:Connect(function(p173) -- Line: 788
    -- upvalues: workspace_CurrentCamera (ref), u170 (copy), u171 (copy), u172 (copy), Entries (copy), Replication (copy), Release (copy), u3 (copy), u1 (ref), Acquire (copy), UpdateFlinch (copy), Animate (copy), UpdateDying (copy), UpdateFlashlights (copy), TrimPools (copy)
    workspace_CurrentCamera = workspace.CurrentCamera;
    local Position = workspace_CurrentCamera.CFrame.Position;
    local os_clock_ret2 = os.clock();
    table.clear(u170);
    table.clear(u171);
    table.clear(u172);

    for i, v in Entries do
        if os_clock_ret2 - v.Heard > Replication.ClientTimeout then
            local v174 = Entries[i];

            if v174 then
                Entries[i] = nil;

                if v174.Visual then
                    Release(v174.Visual);
                    v174.Visual = nil;
                    v174.Data = nil;
                    v174.Kind = nil;
                end;
            end;
        else
            if v.TweenFrom then
                local math_clamp_ret = math.clamp((os_clock_ret2 - v.TweenStart) / v.TweenTime, 0, 1);
                v.CF = v.TweenFrom:Lerp(v.Target, math_clamp_ret);

                if math_clamp_ret >= 1 then
                    v.TweenFrom = nil;
                end;
            else
                v.CF = v.Target;
            end;

            local v175 = u3[v.Pose] and u1.CrouchDrop or 0;
            local v176 = v.CrouchY or 0;

            if v176 ~= v175 then
                local v177 = u1.CrouchDropRate * p173;
                v.CrouchY = v176 < v175 and math.min(v176 + v177, v175) or math.max(v176 - v177, v175);
            end;

            if os_clock_ret2 - v.MovedTime > 0.6 then
                v.Speed = 0;
            end;

            local v178 = v.TargetPos - Position;
            local math_sqrt_ret = math.sqrt(v178.X * v178.X + v178.Z * v178.Z);
            v.Dist = math_sqrt_ret;

            if u1.MoveDistance < math_sqrt_ret or math.abs(v178.Y) > u1.DrawHeight then
                v.Want = nil;
            else
                if math_sqrt_ret <= u1.ImpostorDistance + (v.Kind == "Rig" and (u1.ImpostorHysteresis or 0) or 0) then
                    table.insert(u172, v);
                end;

                v.Want = "Impostor";
            end;
        end;
    end;

    if #u172 > u1.MaxAnimatedRigs then
        table.sort(u172, function(p179, p180) -- Line: 838
            return p179.Dist < p180.Dist;
        end);
    end;

    for i = 1, math.min(#u172, u1.MaxAnimatedRigs) do
        u172[i].Want = "Rig";
        local _ = i;
    end;

    for _, v in Entries do
        local Want = v.Want;

        if v.Kind ~= Want then
            if v.Visual then
                Release(v.Visual);
                v.Visual = nil;
                v.Data = nil;
                v.Kind = nil;
            end;

            if Want then
                local v181, v182 = Acquire(Want, v.Weapon);
                v.Visual = v181;
                v.Data = v182;
                v.Kind = Want;
                v.FarTimer = 0;
                v182.Root.CFrame = v.CF;
            end;
        end;

        if Want then
            local Data = v.Data;
            local Dist = v.Dist;
            local CF = v.CF;

            if Want == "Rig" and (v.CrouchY or 0) > 0 then
                CF = v.CF - Vector3.new(0, v.CrouchY, 0);
            end;

            local v183;

            if Want == "Rig" and Dist <= u1.AnimDistance then
                table.insert(u170, Data.Root);
                table.insert(u171, CF);
                local v184;

                if Dist <= u1.FullDistance then
                    v184 = not u1.NoShadows;
                else
                    v184 = false;
                end;

                if Data.Shadows == v184 then
                    v183 = v;
                else
                    Data.Shadows = v184;
                    v183 = v;

                    for _, v2 in Data.Parts do
                        if v2 ~= Data.Root then
                            v2.CastShadow = v184;
                        end;
                    end;
                end;
            else
                v.FarTimer = v.FarTimer - p173;

                if v.FarTimer <= 0 then
                    v.FarTimer = 1 / u1.FarUpdateHz;
                    table.insert(u170, Data.Root);
                    table.insert(u171, CF);
                end;

                if Want == "Rig" and Data.Shadows ~= false then
                    Data.Shadows = false;
                    v183 = v;

                    for _, v2 in Data.Parts do
                        if v2 ~= Data.Root then
                            v2.CastShadow = false;
                        end;
                    end;
                else
                    v183 = v;
                end;
            end;

            if Want == "Rig" then
                UpdateFlinch(Data, p173);
                Animate(v183, Data, Dist, p173);
            end;
        end;
    end;

    UpdateDying(os_clock_ret2);
    UpdateFlashlights();
    TrimPools(os_clock_ret2);

    if #u170 > 0 then
        workspace:BulkMoveTo(u170, u171, Enum.BulkMoveMode.FireCFrameChanged);
    end;
end);
task.spawn(function() -- Line: 894
    -- upvalues: u15 (copy)
    workspace:WaitForChild("Bases"):WaitForChild("Loners"):WaitForChild("Contents", (1 / 0)).ChildAdded:Connect(function(p185) -- Line: 896
        -- upvalues: u15 (ref)
        if p185:GetAttribute("BenchName") then
            u15[p185] = os.clock();
        end;
    end);
end);
task.spawn(function() -- Line: 905
    -- upvalues: Replication (copy), MilitaryInfo (copy), u1 (ref), Release (copy), BuildRig (copy), RunService (copy)
    for _, v in Replication.Rigs do
        local v186 = v;

        for i = 1, MilitaryInfo.Weapons[v].Boss and 1 or u1.PrewarmRigs do
            Release((BuildRig(v186)));
            RunService.Heartbeat:Wait();
            local _ = i;
        end;
    end;
end);