-- Players.Togglewidget0157.PlayerScripts.ZombieController
-- Decompiled with Potassium's decompiler.

local ReplicatedStorage = game:GetService("ReplicatedStorage");
local RunService = game:GetService("RunService");
local UserInputService = game:GetService("UserInputService");
local GuiService = game:GetService("GuiService");
local Lighting = game:GetService("Lighting");

while not workspace:GetAttribute("ZombieMode") do
    workspace:GetAttributeChangedSignal("ZombieMode"):Wait();
end;

local Modules = ReplicatedStorage:WaitForChild("Modules");
local ClientSignals = ReplicatedStorage:WaitForChild("ClientSignals");
local Zombies = ReplicatedStorage:WaitForChild("Zombies");
local Rigs = Zombies:WaitForChild("Rigs");
local Animations = Zombies:WaitForChild("Animations");
local Animals = workspace:WaitForChild("Animals");
local ZombieInfo = require(Modules:WaitForChild("ZombieInfo"));
local State = require(script:WaitForChild("State"));
local Voices = require(script:WaitForChild("Voices"));
local ZombieStream = ClientSignals:WaitForChild("ZombieStream");
local ZombieEvents = ClientSignals:WaitForChild("ZombieEvents");
local Replication = ZombieInfo.Replication;
local Client = ZombieInfo.Client;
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
    u1.PrewarmImpostors = u1.Mobile.PrewarmImpostors;
end;

State.Settings = u1;
local CFrame_new_ret = CFrame.new(0, -5000, 0);
local u2 = {
    HumanoidRootPart = true,
    Eyes = true
};
local GroundOffset = ZombieInfo.Movement.GroundOffset;
local u3 = {
    Neck = { 40, 30, Vector3.new(0, 1, 0) },
    ["Left Shoulder"] = { 80, 45, Vector3.new(-0, -1, -0) },
    ["Right Shoulder"] = { 80, 45, Vector3.new(-0, -1, -0) },
    ["Left Hip"] = { 50, 20, Vector3.new(-0, -1, -0) },
    ["Right Hip"] = { 50, 20, Vector3.new(-0, -1, -0) }
};
local u4 = {
    RootJoint = true,
    Root = true
};
local u5 = {
    Head = true,
    Torso = true,
    ["Left Arm"] = true,
    ["Right Arm"] = true,
    ["Left Leg"] = true,
    ["Right Leg"] = true
};
local Animations2 = ZombieInfo.Client.Animations;
local u6 = {
    [Animations2.Attack] = true,
    [Animations2.Hit] = true
};
local workspace_CurrentCamera = workspace.CurrentCamera;
local Folder = Instance.new("Folder");
Folder.Name = "ZombieVisuals";
Folder.Parent = Animals;
local Entries = State.Entries;
local Stats = State.Stats;
local u7 = {};
local u8 = {};
local u9 = {};
local u10 = {};
local u11 = {};
local u12 = {};
local u13 = {};
local u14 = {};
local u15 = nil;
local u16 = false;

local function PrepareParts(p17, p18, p19) -- Line: 111
    -- upvalues: u2 (copy)
    local v20 = {};

    for _, descendant in p17:GetDescendants() do
        if descendant:IsA("BasePart") then
            table.insert(v20, descendant);

            if not (p19 and p19[descendant]) then
                descendant.CanCollide = false;
                descendant.CanTouch = false;
                descendant.CanQuery = not u2[descendant.Name];
                local v21;

                if p18 then
                    v21 = descendant.Name ~= "HumanoidRootPart";
                else
                    v21 = p18;
                end;

                descendant.CastShadow = v21;
            end;
        elseif descendant:IsA("Light") then
            descendant:Destroy();
        end;
    end;

    return v20, nil;
end;

local function SetEyes(p22, p23) -- Line: 130
    -- upvalues: u1 (ref)
    p22.EyesRed = p23;

    if p22.DeadEyes then
        return;
    end;

    if p22.Eyes then
        p22.Eyes.Color = p23 and not p22.Fuse and u1.HordeEyeColor or p22.EyeColor;
        p22.Eyes.Material = p22.EyeMaterial or Enum.Material.Neon;
    end;

    if p22.Light then
        p22.Light.Color = p23 and u1.HordeEyeLight or p22.EyeLightColor;
    end;
end;

local function CloneBody(p24, p25, p26) -- Line: 145
    -- upvalues: ZombieInfo (copy), Rigs (copy)
    local v27, v28 = ZombieInfo:SplitRig(p24);
    local v29 = (Rigs:FindFirstChild(v27) or Rigs:FindFirstChild("Default")):Clone();
    local v30 = {};

    for _, v in ZombieInfo:Dress(v29, v28, p25 or 0, p26) do
        v30[v] = true;
    end;

    local v31;

    if ZombieInfo:GetType(v27).Bomb then
        local v32;
        v32, v31 = ZombieInfo:DressBomb(v29);

        for _, v in v32 do
            v30[v] = true;
        end;
    else
        v31 = nil;
    end;

    local v33 = ZombieInfo:GetType(v27).Scale or 1;

    if v33 ~= 1 then
        v29:ScaleTo(v33);
    end;

    return v29, v30, v33, v31;
end;

local function SetFuse(p34, p35) -- Line: 170
    local Fuse = p34.Fuse;

    if not Fuse or p34.FuseLit == p35 then
        return;
    end;

    p34.FuseLit = p35;

    for _, v in Fuse.Emitters do
        v.Enabled = p35;
    end;

    if Fuse.Sound then
        if p35 then
            Fuse.Sound:Play();

            return;
        end;

        Fuse.Sound:Stop();
    end;
end;

local function BuildRig(p36, p37) -- Line: 182
    -- upvalues: CloneBody (copy), CFrame_new_ret (copy), PrepareParts (copy), Folder (copy), Animations (copy), u6 (copy), u4 (copy), u3 (copy), u11 (copy), GroundOffset (copy), Voices (copy), SetEyes (copy), u16 (ref)
    local v38, v39, v40, v41 = CloneBody(p36, p37, true);
    v38.Name = "ZombieHitbox";
    local HumanoidRootPart = v38:FindFirstChild("HumanoidRootPart");
    HumanoidRootPart.CFrame = CFrame_new_ret;
    local v42, v43 = PrepareParts(v38, true, v39);

    for _, v in v42 do
        if v ~= HumanoidRootPart and not v39[v] then
            v.CollisionGroup = "Bodies";
            v.Massless = false;
        end;
    end;

    v38.Parent = Folder;
    local v44 = v38:FindFirstChildOfClass("AnimationController"):FindFirstChildOfClass("Animator");
    local v45 = {};

    for _, child in Animations:GetChildren() do
        if child:IsA("Animation") then
            local v46 = v44:LoadAnimation(child);
            v46.Looped = not u6[child.Name];

            if u6[child.Name] then
                v46.Priority = Enum.AnimationPriority.Action;
            end;

            v45[child.Name] = v46;
        end;
    end;

    local v47 = nil;
    local v48 = nil;

    for _, descendant in v38:GetDescendants() do
        if descendant:IsA("Motor6D") then
            if descendant.Name == "Waist" then
                v47 = descendant;
            end;

            if descendant.Name == "Neck" then
                v48 = descendant;
            end;
        end;
    end;

    local v49 = {};
    local v50 = nil;

    for _, descendant in v38:GetDescendants() do
        if descendant:IsA("Motor6D") and (descendant.Part0 and descendant.Part1) then
            if u4[descendant.Name] then
                v50 = descendant;
            else
                local v51 = u3[descendant.Name];

                if v51 then
                    local CFrame_fromMatrix_ret = CFrame.fromMatrix(Vector3.new(0, 0, 0), v51[3], Vector3.new(1, 0, 0));
                    local Attachment = Instance.new("Attachment");
                    Attachment.Name = "RagdollAttachment";
                    Attachment.CFrame = CFrame.new(descendant.C0.Position) * CFrame_fromMatrix_ret;
                    Attachment.Parent = descendant.Part0;
                    local Attachment2 = Instance.new("Attachment");
                    Attachment2.Name = "RagdollAttachment";
                    Attachment2.CFrame = CFrame.new(descendant.C1.Position) * descendant.C1.Rotation * descendant.C0.Rotation:Inverse() * CFrame_fromMatrix_ret;
                    Attachment2.Parent = descendant.Part1;
                    local BallSocketConstraint = Instance.new("BallSocketConstraint");
                    BallSocketConstraint.Attachment0 = Attachment;
                    BallSocketConstraint.Attachment1 = Attachment2;
                    BallSocketConstraint.LimitsEnabled = true;
                    BallSocketConstraint.TwistLimitsEnabled = true;
                    BallSocketConstraint.UpperAngle = v51[1];
                    BallSocketConstraint.TwistUpperAngle = v51[2];
                    BallSocketConstraint.TwistLowerAngle = -v51[2];
                    BallSocketConstraint.Enabled = false;
                    BallSocketConstraint.Parent = descendant.Part1;
                    table.insert(v49, { descendant, BallSocketConstraint });
                end;
            end;
        end;
    end;

    local v52 = {
        Kind = "Rig",
        Shadows = true,
        FlinchT = nil,
        FlinchHead = false,
        PoolKey = "Rig:" .. p36 .. ":" .. (p37 or 0),
        Ground = GroundOffset * v40,
        GearParts = v39,
        Fuse = v41,
        Joints = v49,
        RootMotor = v50,
        Root = HumanoidRootPart,
        Tracks = v45,
        Parts = v42,
        Light = v43,
        Waist = v47
    };

    if v47 then
        v47 = v47.C0;
    end;

    v52.WaistC0 = v47;
    v52.Neck = v48;

    if v48 then
        v48 = v48.C0;
    end;

    v52.NeckC0 = v48;
    v52.Voice = Voices.Attach(v38);
    v52.Eyes = v38:FindFirstChild("Eyes");
    local v53 = v38:FindFirstChild("Eyes") and v38.Eyes.Color;
    v52.EyeColor = v53;
    local v54 = v38:FindFirstChild("Eyes") and v38.Eyes.Material;
    v52.EyeMaterial = v54;

    if v43 then
        v43 = v43.Color;
    end;

    v52.EyeLightColor = v43;
    u11[v38] = v52;
    SetEyes(u11[v38], u16);

    return v38;
end;

local function ApplyPose(p55) -- Line: 269
    -- upvalues: u15 (ref)
    if not u15 then
        return;
    end;

    for _, v in p55.Motors do
        local v56 = u15[v[1].Name];

        if v56 then
            v[1].C0 = v[2] * v56;
        end;
    end;
end;

local function BuildImpostor(p57, p58) -- Line: 279
    -- upvalues: CloneBody (copy), CFrame_new_ret (copy), PrepareParts (copy), GroundOffset (copy), ApplyPose (copy), SetEyes (copy), u16 (ref), u11 (copy), Folder (copy)
    local v59, v60, v61, v62 = CloneBody(p57, p58, false);
    v59.Name = "ZombieHitbox";
    local v63 = v59:FindFirstChildOfClass("AnimationController");

    if v63 then
        v63:Destroy();
    end;

    local HumanoidRootPart = v59:FindFirstChild("HumanoidRootPart");
    HumanoidRootPart.CFrame = CFrame_new_ret;
    local v64, v65 = PrepareParts(v59, false, v60);

    if v65 then
        v65:Destroy();
    end;

    local v66 = {};

    for _, descendant in v59:GetDescendants() do
        if descendant:IsA("Motor6D") then
            table.insert(v66, { descendant, descendant.C0 });
        end;
    end;

    local Eyes = v59:FindFirstChild("Eyes");
    local v67 = {
        Kind = "Impostor",
        PoolKey = "Impostor:" .. p57 .. ":" .. (p58 or 0),
        Root = HumanoidRootPart,
        Parts = v64,
        Motors = v66,
        Ground = GroundOffset * v61,
        Fuse = v62,
        Eyes = Eyes
    };
    local v68;

    if Eyes then
        v68 = Eyes.Color;
    else
        v68 = Eyes;
    end;

    v67.EyeColor = v68;

    if Eyes then
        Eyes = Eyes.Material;
    end;

    v67.EyeMaterial = Eyes;
    ApplyPose(v67);
    SetEyes(v67, u16);
    u11[v59] = v67;
    v59.Parent = Folder;

    return v59;
end;

local function Acquire(p69, p70, p71) -- Line: 308
    -- upvalues: u7 (copy), u9 (copy), u10 (copy), BuildRig (copy), BuildImpostor (copy), u11 (copy)
    local v72 = p71 or 0;
    local v73 = p69 .. ":" .. p70 .. ":" .. v72;
    local v74 = u7[v73];
    local v75;

    if v74 then
        v75 = table.remove(v74);
    else
        v75 = v74;
    end;

    if v74 then
        u9[v73] = math.min(u9[v73] or 0, #v74);
        u10[v73] = nil;
    end;

    local v76 = v75 or (p69 == "Rig" and BuildRig(p70, v72) or BuildImpostor(p70, v72));
    local v77 = u11[v76];

    if v77.Faded then
        v77.Faded = nil;

        for _, v in v77.Parts do
            v.LocalTransparencyModifier = 0;
        end;
    end;

    return v76, v77;
end;

local function StopTracks(p78) -- Line: 330
    for _, v in p78.Tracks do
        if v.IsPlaying then
            v:Stop(0);
        end;
    end;

    p78.Playing = nil;
    p78.Throttled = false;
end;

local function Release(p79) -- Line: 338
    -- upvalues: u11 (copy), Voices (copy), SetEyes (copy), u16 (ref), CFrame_new_ret (copy), u7 (copy), u9 (copy), Replication (copy), u8 (copy), u1 (ref)
    local v80 = u11[p79];

    if not v80 then
        return;
    end;

    local Fuse = v80.Fuse;

    if Fuse and v80.FuseLit ~= false then
        v80.FuseLit = false;

        for _, v in Fuse.Emitters do
            v.Enabled = false;
        end;

        if Fuse.Sound then
            Fuse.Sound:Stop();
        end;
    end;

    if v80.Kind == "Rig" then
        for _, v in v80.Tracks do
            if v.IsPlaying then
                v:Stop(0);
            end;
        end;

        v80.Playing = nil;
        v80.Throttled = false;
        Voices.Stop(v80);

        if v80.Light then
            v80.Light.Enabled = false;
        end;

        v80.FlinchT = nil;

        if v80.Waist then
            v80.Waist.C0 = v80.WaistC0;
        end;

        if v80.Neck then
            v80.Neck.C0 = v80.NeckC0;
        end;
    end;

    if v80.DeadEyes then
        v80.DeadEyes = nil;
        SetEyes(v80, u16);
    end;

    v80.Root.CFrame = CFrame_new_ret;
    local v81 = u7[v80.PoolKey];

    if not v81 then
        v81 = {};
        u7[v80.PoolKey] = v81;
        u9[v80.PoolKey] = 0;
        local v82 = (Replication.Rigs[1] or "Default.Plain") .. ":0";
        u8[v80.PoolKey] = v80.PoolKey == "Rig:" .. v82 and u1.PrewarmRigs or (v80.PoolKey == "Impostor:" .. v82 and u1.PrewarmImpostors or 2);
    end;

    table.insert(v81, p79);
end;

local os_clock_ret = os.clock();

local function TrimPools(p83) -- Line: 372
    -- upvalues: os_clock_ret (ref), u7 (copy), u9 (copy), u8 (copy), u10 (copy), u11 (copy)
    if p83 - os_clock_ret >= 60 then
        os_clock_ret = p83;

        for i, v in u7 do
            local v84 = math.min(u9[i] or 0, #v) - (u8[i] or 2);
            u10[i] = v84 > 0 and v84 and v84 or nil;
            u9[i] = #v;
        end;
    end;

    local v85 = 2;

    for i, v in u10 do
        local v86 = u7[i];
        local v87 = u8[i] or 2;
        local v88 = i;
        local v89 = v;

        while v85 > 0 and (v89 > 0 and v87 < #v86) do
            local table_remove_ret = table.remove(v86, 1);
            u11[table_remove_ret] = nil;
            table_remove_ret:Destroy();
            v89 = v89 - 1;
            v85 = v85 - 1;
        end;

        u9[v88] = math.min(u9[v88] or 0, #v86);

        if v89 <= 0 or (v87 >= #v86 or not v89) then
            v89 = nil;
        end;

        u10[v88] = v89;

        if v85 <= 0 then
            break;
        end;
    end;
end;

local function SetShadows(p90, p91) -- Line: 398
    if p90.Shadows == p91 then
        return;
    end;

    p90.Shadows = p91;
    local GearParts = p90.GearParts;

    for _, v in p90.Parts do
        if v.Name ~= "HumanoidRootPart" and not (GearParts and GearParts[v]) then
            v.CastShadow = p91;
        end;
    end;
end;

local function CaptureRunPose() -- Line: 410
    -- upvalues: BuildRig (copy), Replication (copy), u11 (copy), Animations2 (copy), Release (copy), RunService (copy), u15 (ref), ApplyPose (copy)
    local v92 = BuildRig(Replication.Rigs[1] or "Default.Plain", 0);
    local v93 = u11[v92].Tracks[Animations2.Run[1]];

    if not v93 then
        Release(v92);

        return;
    end;

    local v94 = 0;

    while v93.Length <= 0 and v94 < 15 do
        v94 = v94 + task.wait(0.25);
    end;

    if v93.Length <= 0 then
        Release(v92);

        return;
    end;

    v93:Play(0);
    v93:AdjustSpeed(0);
    v93.TimePosition = v93.Length * 0.3;
    RunService.Heartbeat:Wait();
    RunService.Heartbeat:Wait();
    RunService.Heartbeat:Wait();
    local v95 = {};

    for _, descendant in v92:GetDescendants() do
        if descendant:IsA("Motor6D") then
            v95[descendant.Name] = descendant.Transform;
        end;
    end;

    Release(v92);
    u15 = v95;

    for _, v in u11 do
        if v.Kind == "Impostor" then
            ApplyPose(v);
        end;
    end;
end;

local function PlayLoop(p96, p97, p98) -- Line: 449
    local v99 = p96.Tracks[p97];

    if not v99 then
        return;
    end;

    if p96.Playing ~= p97 then
        local v100 = p96.Playing and p96.Tracks[p96.Playing];

        if v100 then
            v100:Stop(0.2);
        end;

        v99:Play(0.2);
        p96.Playing = p97;
        p96.Throttled = false;
    end;

    p96.PlaySpeed = p98 or 1;

    if not p96.Throttled and v99.Speed ~= p96.PlaySpeed then
        v99:AdjustSpeed(p96.PlaySpeed);
    end;
end;

local function AnimFpsFor(p101) -- Line: 467
    -- upvalues: u1 (ref)
    for _, v in u1.AnimFpsTiers do
        if p101 <= v[1] then
            return v[2];
        end;
    end;

    return u1.AnimFpsTiers[#u1.AnimFpsTiers][2];
end;

local function ThrottleAnim(p102, p103, p104) -- Line: 474
    local v105 = p102.Playing and p102.Tracks[p102.Playing];

    if not v105 then
        return;
    end;

    if p103 <= 0 then
        if p102.Throttled then
            p102.Throttled = false;
            v105:AdjustSpeed(p102.PlaySpeed or 1);
        end;

        return;
    end;

    if not p102.Throttled then
        p102.Throttled = true;
        p102.AnimAccum = math.random() / p103;
        v105:AdjustSpeed(0);
    end;

    p102.AnimAccum = p102.AnimAccum + p104;

    if p102.AnimAccum >= 1 / p103 then
        if v105.Length > 0 then
            v105.TimePosition = (v105.TimePosition + p102.AnimAccum * (p102.PlaySpeed or 1)) % v105.Length;
        end;

        p102.AnimAccum = 0;
    end;
end;

local function UpdateFlinch(p106, p107) -- Line: 500
    -- upvalues: u1 (ref)
    local FlinchT = p106.FlinchT;

    if not FlinchT then
        return;
    end;

    local v108 = FlinchT + p107;
    local v109 = u1.FlinchTime <= v108;
    local v110 = v109 and 0 or math.sin(3.141592653589793 * v108 / u1.FlinchTime);

    if p106.Waist then
        p106.Waist.C0 = p106.WaistC0 * CFrame.Angles(math.rad(u1.FlinchAngle) * v110, 0, 0);
    end;

    if p106.Neck then
        p106.Neck.C0 = p106.NeckC0 * CFrame.Angles(math.rad(p106.FlinchHead and u1.HeadFlinchAngle or u1.FlinchAngle * 0.5) * v110, 0, 0);
    end;

    if v109 or not v108 then
        v108 = nil;
    end;

    p106.FlinchT = v108;
end;

local function Torn(p111) -- Line: 522
    for _, v in p111.Joints or {} do
        local Attachment0 = v[2].Attachment0;
        local Attachment1 = v[2].Attachment1;

        if Attachment0 and (Attachment1 and (Attachment0.WorldPosition - Attachment1.WorldPosition).Magnitude > 1.5) then
            return true;
        end;
    end;

    return false;
end;

local function FreezeCorpse(p112) -- Line: 530
    -- upvalues: Torn (copy), Stats (copy)
    if p112.Frozen then
        return;
    end;

    p112.Frozen = true;

    for _, v in p112.Data.Parts do
        v.Anchored = true;
    end;

    if p112.Physics and (not p112.FadeStart and Torn(p112.Data)) then
        p112.FadeStart = os.clock();
        p112.FadeTime = 0.3;
        Stats.TornCorpses = (Stats.TornCorpses or 0) + 1;
    end;
end;

local OverlapParams_new_ret = OverlapParams.new();
OverlapParams_new_ret.FilterType = Enum.RaycastFilterType.Include;
OverlapParams_new_ret.RespectCanCollide = true;
OverlapParams_new_ret.MaxParts = 1;

local function AtBase(p113) -- Line: 552
    -- upvalues: OverlapParams_new_ret (copy)
    local Bases = workspace:FindFirstChild("Bases");

    if not Bases then
        return false;
    end;

    OverlapParams_new_ret.FilterDescendantsInstances = { Bases };

    return #workspace:GetPartBoundsInBox(CFrame.new(p113.Position + Vector3.new(0, 0.5, 0)), Vector3.new(8, 5, 8), OverlapParams_new_ret) > 0;
end;

local function StartRagdoll(p114, p115) -- Line: 560
    -- upvalues: u13 (copy), u1 (ref), FreezeCorpse (copy), u5 (copy)
    local v116 = 0;
    local v117 = nil;

    for _, v in u13 do
        if v.Physics and not v.Frozen then
            v116 = v116 + 1;
            v117 = v117 or v;
        end;
    end;

    if u1.MaxRagdolls <= v116 and v117 then
        if os.clock() - v117.Started < u1.RagdollMinTime then
            return false;
        end;

        FreezeCorpse(v117);
    end;

    p114.Physics = true;
    local Data = p114.Data;
    local CF = p114.CF;
    Data.Root.CFrame = CF;

    if Data.RootMotor then
        Data.RootMotor.Enabled = false;
    end;

    for _, v in Data.Joints do
        v[1].Enabled = false;
        v[2].Enabled = true;
    end;

    local v118 = (p115 or -CF.LookVector * 6) + Vector3.new(0, 4, 0);

    for _, v in Data.Parts do
        if u5[v.Name] then
            v.CanCollide = true;
            v.AssemblyLinearVelocity = v118;
        end;
    end;

    local v119 = p114.Model:FindFirstChild("Torso") or p114.Model:FindFirstChild("UpperTorso");

    if v119 and p115 then
        v119.AssemblyAngularVelocity = CF.RightVector * (p115.Magnitude * 0.25) * (p115:Dot(CF.LookVector) > 0 and 1 or -1);
    end;

    p114.Torso = v119;

    return true;
end;

local function StartFall(p120, p121) -- Line: 598
    -- upvalues: GroundOffset (copy)
    local Data = p120.Data;
    local CF = p120.CF;

    if Data.Tracks then
        for _, v in Data.Tracks do
            if v.IsPlaying then
                v:AdjustSpeed(0);
            end;
        end;
    end;

    local v122 = p121 and p121 * Vector3.new(1, 0, 1) or -CF.LookVector * Vector3.new(1, 0, 1);
    p120.FallAxis = (Vector3.new(0, 1, 0)):Cross(v122.Magnitude > 0.001 and v122.Unit or Vector3.new(-0, -0, -1)).Unit;
    p120.Ground = Data.Ground or GroundOffset;
    p120.FallPivot = CF.Position - Vector3.new(0, p120.Ground, 0);
    p120.FallRotation = CF.Rotation;
end;

local function Intact(p123, p124) -- Line: 615
    for _, v in p124.Parts do
        if not v:IsDescendantOf(p123) then
            return false;
        end;
    end;

    if p124.Kind == "Rig" then
        local RootMotor = p124.RootMotor;

        if not (RootMotor and (RootMotor.Parent and (RootMotor.Part0 and RootMotor.Part1))) then
            return false;
        end;

        for _, v in p124.Joints do
            if not (v[1].Parent and (v[1].Part0 and (v[1].Part1 and v[2].Parent))) then
                return false;
            end;
        end;
    end;

    for i in p124.GearParts or {} do
        local v125 = i:FindFirstChildOfClass("Weld");

        if not (v125 and (v125.Part0 and v125.Part1)) then
            return false;
        end;
    end;

    return true;
end;

local function Discard(p126) -- Line: 634
    -- upvalues: u11 (copy), SetFuse (copy), StopTracks (copy), Stats (copy)
    local v127 = u11[p126];
    u11[p126] = nil;

    if v127 then
        pcall(SetFuse, v127, false);

        if v127.Tracks then
            pcall(StopTracks, v127);
        end;
    end;

    p126:Destroy();
    Stats.CorpsesDiscarded = (Stats.CorpsesDiscarded or 0) + 1;
end;

local function RestoreCorpse(p128) -- Line: 646
    -- upvalues: Intact (copy), u11 (copy), SetFuse (copy), StopTracks (copy), Stats (copy), CFrame_new_ret (copy), Release (copy)
    local Model = p128.Model;
    local Data = p128.Data;

    if not Intact(Model, Data) then
        local v129 = u11[Model];
        u11[Model] = nil;

        if v129 then
            pcall(SetFuse, v129, false);

            if v129.Tracks then
                pcall(StopTracks, v129);
            end;
        end;

        Model:Destroy();
        Stats.CorpsesDiscarded = (Stats.CorpsesDiscarded or 0) + 1;

        return;
    end;

    Model.Name = "ZombieHitbox";

    if Data.Joints then
        for _, v in Data.Joints do
            v[2].Enabled = false;
            v[1].Enabled = true;
        end;
    end;

    if Data.RootMotor then
        Data.RootMotor.Enabled = true;
    end;

    Data.Root.CFrame = CFrame_new_ret;
    Data.Faded = true;

    for _, v in Data.Parts do
        if p128.Physics and v ~= Data.Root then
            if v.Anchored then
                v.Anchored = false;
            end;

            if v.CanCollide then
                v.CanCollide = false;
            end;
        end;
    end;

    Release(Model);
end;

local function AddCorpse(p130, p131, p132, p133, p134) -- Line: 674
    -- upvalues: u1 (ref), AtBase (copy), StartRagdoll (copy), StartFall (copy), u13 (copy)
    p130.Name = "ZombieCorpse";

    if p131.Light then
        p131.Light.Enabled = false;
    end;

    local Fuse = p131.Fuse;

    if Fuse and p131.FuseLit ~= false then
        p131.FuseLit = false;

        for _, v in Fuse.Emitters do
            v.Enabled = false;
        end;

        if Fuse.Sound then
            Fuse.Sound:Stop();
        end;
    end;

    p131.DeadEyes = true;

    if p131.Eyes then
        p131.Eyes.Color = Color3.new(0, 0, 0);
        p131.Eyes.Material = Enum.Material.SmoothPlastic;
    end;

    p131.FlinchT = nil;
    local v135 = {
        Model = p130,
        Data = p131,
        CF = p132,
        Started = os.clock()
    };
    local v136 = typeof(p133) == "Vector3" and p133 and p133 or nil;

    if p131.Kind == "Rig" and (p134 <= u1.RagdollDistance and (not AtBase(p132) and StartRagdoll(v135, v136))) then
        for _, v in p131.Tracks do
            if v.IsPlaying then
                v:Stop(0);
            end;
        end;

        p131.Playing = nil;
        p131.Throttled = false;
    else
        StartFall(v135, v136);
    end;

    table.insert(u13, v135);
    local v137 = 0;

    for _, v in u13 do
        if not v.FadeStart then
            v137 = v137 + 1;
        end;
    end;

    for _, v in u13 do
        if v137 <= u1.MaxCorpses then
            break;
        end;

        if not v.FadeStart then
            v.FadeStart = os.clock();
            v.FadeTime = u1.FadeTime * 0.5;
            v137 = v137 - 1;
        end;
    end;
end;

local function UpdateCorpse(p138, p139, p140, p141) -- Line: 709
    -- upvalues: u1 (ref), FreezeCorpse (copy), GroundOffset (copy)
    local v142 = p139 - p138.Started;

    if p138.Physics then
        if not p138.Frozen then
            local Torso = p138.Torso;
            local v143 = Torso and Torso.AssemblyLinearVelocity.Magnitude or 0;
            local v144;

            if v142 > 0.6 then
                v144 = v143 < 0.5;
            else
                v144 = false;
            end;

            if v144 or u1.RagdollSettleTime <= v142 and v143 < 4 or u1.RagdollMaxTime <= v142 then
                FreezeCorpse(p138);
            end;
        end;
    elseif p138.FallAxis then
        local math_clamp_ret = math.clamp(v142 / u1.FallTime, 0, 1);
        local v145 = math_clamp_ret * math_clamp_ret;
        local CFrame_fromAxisAngle_ret = CFrame.fromAxisAngle(p138.FallAxis, v145 * 3.141592653589793 / 2);
        local v146 = CFrame.new(p138.FallPivot) * CFrame_fromAxisAngle_ret * CFrame.new(0, p138.Ground or GroundOffset, 0) * p138.FallRotation;
        table.insert(p140, p138.Data.Root);
        local v147 = v146 + Vector3.new(0, v145 * 0.6, 0);
        table.insert(p141, v147);

        if math_clamp_ret >= 1 then
            p138.FallAxis = nil;
        end;
    end;

    if not p138.FadeStart and u1.CorpseTime <= v142 then
        p138.FadeStart = p139;
    end;

    if not p138.FadeStart then
        return false;
    end;

    local math_clamp_ret = math.clamp((p139 - p138.FadeStart) / (p138.FadeTime or u1.FadeTime), 0, 1);

    for _, v in p138.Data.Parts do
        if v ~= p138.Data.Root then
            v.LocalTransparencyModifier = math_clamp_ret;
        end;
    end;

    return math_clamp_ret >= 1;
end;

local function UpdateCorpses(p148, p149, p150) -- Line: 749
    -- upvalues: u13 (copy), UpdateCorpse (copy), Stats (copy), Discard (copy), u1 (ref), RestoreCorpse (copy)
    local v151 = 0;

    for i = #u13, 1, -1 do
        local v152 = u13[i];
        local success, result = pcall(UpdateCorpse, v152, p148, p149, p150);
        local v153;

        if success then
            if (result or p148 - v152.Started >= 30) and v151 < u1.DeathsPerFrame then
                v151 = v151 + 1;
                table.remove(u13, i);
                local success2, result2 = pcall(RestoreCorpse, v152);

                if success2 then
                    v153 = i;
                else
                    local v154 = Stats;
                    v154.EventErrors = v154.EventErrors + 1;
                    Stats.LastError = "restore: " .. tostring(result2);
                    pcall(Discard, v152.Model);
                    v153 = i;
                end;
            else
                v153 = i;
            end;
        else
            local v155 = Stats;
            v155.EventErrors = v155.EventErrors + 1;
            Stats.LastError = "corpse: " .. tostring(result);
            table.remove(u13, i);
            pcall(Discard, v152.Model);
            v153 = i;
        end;
    end;
end;

local function DropVisual(p156) -- Line: 775
    -- upvalues: Release (copy)
    if p156.Visual then
        Release(p156.Visual);
        p156.Visual = nil;
        p156.Data = nil;
        p156.Kind = nil;
    end;
end;

local function RemoveEntry(p157) -- Line: 784
    -- upvalues: Entries (copy), Release (copy)
    local v158 = Entries[p157];

    if not v158 then
        return;
    end;

    Entries[p157] = nil;

    if v158.Visual then
        Release(v158.Visual);
        v158.Visual = nil;
        v158.Data = nil;
        v158.Kind = nil;
    end;
end;

local function OnDead(p159, p160) -- Line: 791
    -- upvalues: u12 (copy), Entries (copy), Voices (copy), u14 (copy)
    u12[p159] = os.clock();
    local v161 = Entries[p159];

    if not v161 then
        return;
    end;

    Entries[p159] = nil;
    local Visual = v161.Visual;
    local Data = v161.Data;
    v161.Visual = nil;
    v161.Data = nil;
    v161.Kind = nil;

    if Visual and Data then
        if Data.Kind == "Rig" then
            Voices.Death(Data, v161.Dist or (1 / 0));
        end;

        table.insert(u14, {
            Visual,
            Data,
            v161.CF,
            p160,
            v161.Dist or (1 / 0)
        });
    end;
end;

local function SetTarget(p162, p163, p164) -- Line: 809
    local Position = p163.Position;
    local Magnitude = (Position - p162.TargetPos).Magnitude;
    local v165 = p164 - p162.TargetTime;

    if Magnitude > 0.01 then
        p162.Speed = ((Position - p162.TargetPos) * Vector3.new(1, 0, 1)).Magnitude / math.max(v165, 0.03333333333333333);
        p162.MovedTime = p164;
    end;

    if Magnitude > 0.01 or p163.LookVector:Dot(p162.Target.LookVector) < 0.9999 then
        p162.TweenFrom = (p162.CF.Position - Position).Magnitude > 15 and p163 and p163 or p162.CF;
        p162.TweenStart = p164;
        p162.TweenTime = math.clamp(v165, 0.03333333333333333, 0.6);
    end;

    p162.Target = p163;
    p162.TargetPos = Position;
    p162.TargetTime = p164;
end;

local u166 = {};

local function RigInfo(p167) -- Line: 829
    -- upvalues: u166 (copy), ZombieInfo (copy), GroundOffset (copy)
    local v168 = u166[p167];

    if not v168 then
        local v169, v170 = ZombieInfo:SplitRig(p167);
        v168 = {
            Type = v169,
            Gear = v170,
            Lift = ((ZombieInfo:GetType(v169).Scale or 1) - 1) * GroundOffset
        };
        u166[p167] = v168;
    end;

    return v168;
end;

ZombieStream.OnClientEvent:Connect(function(p171) -- Line: 840
    -- upvalues: Stats (copy), u12 (copy), Replication (copy), RigInfo (copy), Entries (copy), ZombieInfo (copy), SetTarget (copy)
    if typeof(p171) ~= "buffer" then
        return;
    end;

    local buffer_len_ret = buffer.len(p171);

    if buffer_len_ret < 2 then
        return;
    end;

    local buffer_readu16_ret = buffer.readu16(p171, 0);

    if buffer_len_ret < buffer_readu16_ret * 10 + 2 then
        return;
    end;

    local v172 = Stats;
    v172.StreamPackets = v172.StreamPackets + 1;
    local v173 = Stats;
    v173.StreamBytes = v173.StreamBytes + buffer_len_ret;
    local v174 = Stats;
    v174.Records = v174.Records + buffer_readu16_ret;
    local os_clock_ret2 = os.clock();

    for i = 0, buffer_readu16_ret - 1 do
        local v175, v176, v177, v178;
        local v179 = 0;

        while true do
            if v179 == 0 then
                v179 = -1;
                v175 = i * 10 + 2;
                v176 = buffer.readu16(p171, v175);
                v177 = u12[v176];

                if v177 then
                    v179 = 2;
                    continue;
                end;

                v179 = 1;
                continue;
            elseif v179 == 1 then
                v179 = -1;
                local v180 = buffer.readi16(p171, v175 + 2) / 4;
                local v181 = buffer.readi16(p171, v175 + 4) / 4;
                local v182 = buffer.readi16(p171, v175 + 6) / 4;
                local v183 = buffer.readu8(p171, v175 + 8) / 255 * 6.283185307179586;
                local buffer_readu8_ret = buffer.readu8(p171, v175 + 9);
                local v184 = Replication.States[buffer_readu8_ret % 8 + 1] or "Idle";
                local v185 = Replication.Rigs[buffer_readu8_ret // 8 + 1] or "Default.Plain";
                local v186 = RigInfo(v185);
                local v187 = CFrame.new(v180, v181 + v186.Lift, v182) * CFrame.Angles(0, v183, 0);
                local v188 = Entries[v176];

                if v188 then
                    SetTarget(v188, v187, os_clock_ret2);
                else
                    v188 = {
                        MovedTime = 0,
                        Speed = 0,
                        FarTimer = 0,
                        Id = v176,
                        RigName = v185,
                        Look = ZombieInfo:LookFor(v176, v186.Type, v186.Gear),
                        Variant = v176 % 2 + 1,
                        CF = v187,
                        Target = v187,
                        TargetPos = v187.Position,
                        TargetTime = os_clock_ret2
                    };
                    Entries[v176] = v188;
                end;

                v188.State = v184;
                v188.Heard = os_clock_ret2;
                v178 = i;
                v179 = 3;
                continue;
            elseif v179 == 2 then
                v179 = -1;

                if os_clock_ret2 - v177 >= 3 then
                    u12[v176] = nil;
                    v179 = 1;
                    continue;
                end;

                v178 = i;
                v179 = 3;
                continue;
            elseif v179 == 3 then
                v179 = -1;
                break;
            else
                break;
            end;
        end;
    end;
end);

local function HandleEvent(p189, p190, p191) -- Line: 891
    -- upvalues: Stats (copy), OnDead (copy), Entries (copy), u1 (ref), Animations2 (copy), Voices (copy)
    if p189 == "D" then
        local v192 = Stats;
        v192.Deaths = v192.Deaths + 1;
        OnDead(p190, p191);

        return;
    end;

    local v193 = Entries[p190];
    local v194;

    if v193 then
        v194 = v193.Data;
    else
        v194 = v193;
    end;

    if not (v194 and (v194.Kind == "Rig" and (v193.Dist and v193.Dist <= u1.AnimDistance))) then
        return;
    end;

    if p189 == "A" then
        local v195 = v194.Tracks[Animations2.Attack];

        if v195 then
            v195:Play(0.1);
        end;

        Voices.Attack(v194);
        local Fuse = v194.Fuse;

        if Fuse then
            if v194.FuseLit == true then
                return;
            end;

            v194.FuseLit = true;

            for _, v in Fuse.Emitters do
                v.Enabled = true;
            end;

            if Fuse.Sound then
                Fuse.Sound:Play();
            end;
        end;
    elseif p189 == "H" then
        local v196 = v194.Tracks[Animations2.Hit];

        if v196 then
            v196:Play(0.05);
        end;

        if p191 == true then
            v194.FlinchT = 0;
            v194.FlinchHead = true;
        end;
    end;
end;

ZombieEvents.OnClientEvent:Connect(function(p197, p198) -- Line: 916
    -- upvalues: Stats (copy), HandleEvent (copy), Entries (copy), Release (copy)
    local os_clock_ret2 = os.clock();
    local v199 = Stats;
    v199.EventBatches = v199.EventBatches + 1;

    if type(p197) == "table" then
        for _, v in p197 do
            if type(v) == "table" then
                local v200 = Stats;
                v200.Events = v200.Events + 1;
                local v201 = v[1];
                local v202 = v[2];

                if type(v202) == "number" then
                    local success, result = pcall(HandleEvent, v201, v202, v[3]);

                    if not success then
                        local v203 = Stats;
                        v203.EventErrors = v203.EventErrors + 1;
                        Stats.LastError = tostring(result);
                    end;
                end;
            end;
        end;
    end;

    if type(p198) == "table" then
        for _, v in p198 do
            local v204 = Stats;
            v204.Removes = v204.Removes + 1;
            local v205 = Entries[v];

            if v205 then
                Entries[v] = nil;

                if v205.Visual then
                    Release(v205.Visual);
                    v205.Visual = nil;
                    v205.Data = nil;
                    v205.Kind = nil;
                end;
            end;
        end;
    end;

    local v206 = (os.clock() - os_clock_ret2) * 1000;
    local v207 = Stats;
    v207.EventMs = v207.EventMs + v206;
    Stats.WorstEventMs = math.max(Stats.WorstEventMs, v206);
end);
local u208 = {};
local u209 = {};
local u210 = {};
local u211 = {};

local function Pick(p212, p213) -- Line: 950
    return p212[(p213 - 1) % #p212 + 1];
end;

local function Animate(p214, p215, p216, p217) -- Line: 955
    -- upvalues: Animations2 (copy), PlayLoop (copy), ThrottleAnim (copy), u1 (ref)
    local State2 = p214.State;
    local v218 = p214.Variant or 1;
    local Run = Animations2.Run;
    local v219 = Run[(v218 - 1) % #Run + 1];
    local Walk = Animations2.Walk;
    local v220 = Walk[(v218 - 1) % #Walk + 1];
    local Idle = Animations2.Idle;
    local v221 = Idle[(v218 - 1) % #Idle + 1];

    if State2 == "Chase" then
        PlayLoop(p215, v219, (math.clamp(p214.Speed / Animations2.RunSpeed, 0.6, 1.6)));
    elseif State2 == "Walk" then
        PlayLoop(p215, v220, (math.clamp(p214.Speed / Animations2.WalkSpeed, 0.6, 1.6)));
    elseif State2 == "Jump" then
        PlayLoop(p215, v219, 0.6);
    elseif State2 == "Attack" and p214.Speed > 1 then
        PlayLoop(p215, v220, (math.clamp(p214.Speed / Animations2.WalkSpeed, 0.6, 1.6)));
    else
        PlayLoop(p215, v221);
    end;

    local v222;

    for _, v in u1.AnimFpsTiers do
        if p216 <= v[1] then
            v222 = v[2];
            break;
        end;
    end;

    v222 = u1.AnimFpsTiers[#u1.AnimFpsTiers][2];
    ThrottleAnim(p215, v222, p217);
end;

RunService.RenderStepped:Connect(function(p223) -- Line: 975
    -- upvalues: workspace_CurrentCamera (ref), u208 (copy), u209 (copy), u210 (copy), u211 (copy), Lighting (copy), u16 (ref), u11 (copy), SetEyes (copy), Entries (copy), Replication (copy), Release (copy), u1 (ref), Acquire (copy), SetShadows (copy), UpdateFlinch (copy), Animate (copy), Voices (copy), Stats (copy), u14 (copy), AddCorpse (copy), UpdateCorpses (copy), u13 (copy), TrimPools (copy)
    local os_clock_ret2 = os.clock();
    workspace_CurrentCamera = workspace.CurrentCamera;
    local Position = workspace_CurrentCamera.CFrame.Position;
    local os_clock_ret3 = os.clock();
    table.clear(u208);
    table.clear(u209);
    table.clear(u210);
    table.clear(u211);
    local v224 = (Lighting:GetAttribute("BloodMoon") or 0) >= 0.5;

    if v224 ~= u16 then
        u16 = v224;

        for _, v in u11 do
            SetEyes(v, v224);
        end;
    end;

    for i, v in Entries do
        if os_clock_ret3 - v.Heard > Replication.ClientTimeout then
            local v225 = Entries[i];

            if v225 then
                Entries[i] = nil;

                if v225.Visual then
                    Release(v225.Visual);
                    v225.Visual = nil;
                    v225.Data = nil;
                    v225.Kind = nil;
                end;
            end;
        else
            if v.TweenFrom then
                local math_clamp_ret = math.clamp((os_clock_ret3 - v.TweenStart) / v.TweenTime, 0, 1);
                v.CF = v.TweenFrom:Lerp(v.Target, math_clamp_ret);

                if math_clamp_ret >= 1 then
                    v.TweenFrom = nil;
                end;
            else
                v.CF = v.Target;
            end;

            if os_clock_ret3 - v.MovedTime > 0.6 then
                v.Speed = 0;
            end;

            local v226 = v.TargetPos - Position;
            local math_sqrt_ret = math.sqrt(v226.X * v226.X + v226.Z * v226.Z);
            v.Dist = math_sqrt_ret;

            if u1.MoveDistance < math_sqrt_ret or math.abs(v226.Y) > u1.DrawHeight then
                v.Want = nil;
            else
                if math_sqrt_ret <= u1.ImpostorDistance + (v.Kind == "Rig" and (u1.ImpostorHysteresis or 0) or 0) then
                    table.insert(u211, v);
                end;

                v.Want = "Impostor";
            end;
        end;
    end;

    if #u211 > u1.MaxAnimatedRigs then
        table.sort(u211, function(p227, p228) -- Line: 1028
            return p227.Dist < p228.Dist;
        end);
    end;

    for i = 1, math.min(#u211, u1.MaxAnimatedRigs) do
        u211[i].Want = "Rig";
        local _ = i;
    end;

    local v229 = 0;
    local v230 = 0;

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
                local v231, v232 = Acquire(Want, v.RigName, v.Look);
                v.Visual = v231;
                v.Data = v232;
                v.Kind = Want;
                v.FarTimer = 0;
                v232.Root.CFrame = v.CF;
            end;
        end;

        if Want then
            local Data = v.Data;
            local Dist = v.Dist;

            if Want == "Rig" then
                v230 = v230 + 1;

                if u1.AnimDistance < Dist then
                    v.FarTimer = v.FarTimer - p223;

                    if v.FarTimer <= 0 then
                        v.FarTimer = 1 / u1.FarUpdateHz;
                        table.insert(u208, Data.Root);
                        table.insert(u209, v.CF);
                    end;

                    SetShadows(Data, false);

                    if Data.Light then
                        Data.Light.Enabled = false;
                    end;
                else
                    table.insert(u208, Data.Root);
                    table.insert(u209, v.CF);
                    local v233;

                    if Dist <= u1.FullDistance then
                        v233 = not u1.NoShadows;
                    else
                        v233 = false;
                    end;

                    SetShadows(Data, v233);

                    if Dist <= u1.FullDistance and Data.Light then
                        table.insert(u210, { Data, Dist });
                    elseif Data.Light then
                        Data.Light.Enabled = false;
                    end;
                end;

                UpdateFlinch(Data, p223);
                Animate(v, Data, Dist, p223);
                Voices.Update(v, Data, Dist, os_clock_ret3);
            else
                v229 = v229 + 1;
                v.FarTimer = v.FarTimer - p223;

                if v.FarTimer <= 0 then
                    v.FarTimer = 1 / u1.FarUpdateHz;
                    table.insert(u208, Data.Root);
                    table.insert(u209, v.CF);
                end;
            end;
        end;
    end;

    Stats.Rigs = v230;
    Stats.Impostors = v229;

    if #u14 > u1.DeathsPerFrame then
        table.sort(u14, function(p234, p235) -- Line: 1090
            return p234[5] < p235[5];
        end);
    end;

    local os_clock_ret4 = os.clock();

    for i = 1, math.min(#u14, u1.DeathsPerFrame) do
        local table_remove_ret = table.remove(u14, 1);
        local success, result = pcall(AddCorpse, table_remove_ret[1], table_remove_ret[2], table_remove_ret[3], table_remove_ret[4], table_remove_ret[5]);
        local v236;

        if success then
            local v237 = Stats;
            v237.CorpsesMade = v237.CorpsesMade + 1;
            v236 = i;
        else
            local v238 = Stats;
            v238.EventErrors = v238.EventErrors + 1;
            Stats.LastError = tostring(result);
            v236 = i;
        end;
    end;

    local os_clock_ret5 = os.clock();
    Stats.WorstDeathSetupMs = math.max(Stats.WorstDeathSetupMs or 0, (os_clock_ret5 - os_clock_ret4) * 1000);
    UpdateCorpses(os_clock_ret3, u208, u209);
    local v239 = Stats.WorstCorpseUpdateMs or 0;
    local v240 = (os.clock() - os_clock_ret5) * 1000;
    Stats.WorstCorpseUpdateMs = math.max(v239, v240);
    Stats.Corpses = #u13;
    TrimPools(os_clock_ret3);

    if #u208 > 0 then
        workspace:BulkMoveTo(u208, u209, Enum.BulkMoveMode.FireCFrameChanged);
    end;

    if #u210 > u1.MaxLights then
        table.sort(u210, function(p241, p242) -- Line: 1116
            return p241[2] < p242[2];
        end);
    end;

    for i, v in u210 do
        v[1].Light.Enabled = i <= u1.MaxLights;
    end;

    local v243 = (os.clock() - os_clock_ret2) * 1000;
    local v244 = Stats;
    v244.FrameMs = v244.FrameMs + v243;
    local v245 = Stats;
    v245.Frames = v245.Frames + 1;
    Stats.WorstFrameMs = math.max(Stats.WorstFrameMs, v243);
end);

local function Prewarm() -- Line: 1129
    -- upvalues: Replication (copy), u1 (ref), u11 (copy), BuildRig (copy), BuildImpostor (copy), Release (copy), RunService (copy)
    local v246 = Replication.Rigs[1] or "Default.Plain";

    for _, v in {
        { "Rig", u1.PrewarmRigs },
        { "Impostor", u1.PrewarmImpostors }
    } do
        local v247 = v[1] .. ":" .. v246 .. ":0";
        local v248 = v;
        local v249 = 0;

        for _, v2 in u11 do
            if v2.PoolKey == v247 then
                v249 = v249 + 1;
            end;
        end;

        for i = v249 + 1, v248[2] do
            Release(v248[1] == "Rig" and BuildRig(v246, 0) or BuildImpostor(v246, 0));
            RunService.Heartbeat:Wait();
            local _ = i;
        end;
    end;
end;

task.spawn(function() -- Line: 1146
    -- upvalues: CaptureRunPose (copy), Prewarm (copy)
    CaptureRunPose();
    Prewarm();
end);
require(script:WaitForChild("Missions")).Start(Folder);
require(script:WaitForChild("Horde")).Start();