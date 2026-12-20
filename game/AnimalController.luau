-- Players.Togglewidget0157.PlayerScripts.AnimalController
-- Decompiled with Potassium's decompiler.

local ReplicatedStorage = game:GetService("ReplicatedStorage");
local Players = game:GetService("Players");
local RunService = game:GetService("RunService");
local UserInputService = game:GetService("UserInputService");
local GuiService = game:GetService("GuiService");
local Modules = ReplicatedStorage:WaitForChild("Modules");
local ClientSignals = ReplicatedStorage:WaitForChild("ClientSignals");
local AnimalRigs = ReplicatedStorage:WaitForChild("AnimalRigs", (1 / 0));

if not AnimalRigs:GetAttribute("Ready") then
    AnimalRigs:GetAttributeChangedSignal("Ready"):Wait();
end;

local Animals = workspace:WaitForChild("Animals");
local AnimalInfo = require(Modules:WaitForChild("AnimalInfo"));
local AnimalState = require(Modules:WaitForChild("AnimalState"));
local AnimalStream = ClientSignals:WaitForChild("AnimalStream");
local AnimalEvents = ClientSignals:WaitForChild("AnimalEvents");
local LocalPlayer = Players.LocalPlayer;
local Replication = AnimalInfo.Replication;
local Client = AnimalInfo.Client;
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

local Tilt = u1.Tilt;
local Footsteps = u1.Footsteps;
local Vocals = u1.Vocals;
local General = game:GetService("SoundService"):FindFirstChild("General");
local CFrame_new_ret = CFrame.new(0, -5000, 0);
local GroundOffset = AnimalInfo.Movement.GroundOffset;
local math_rad_ret = math.rad(Tilt.MaxAngle);
local workspace_CurrentCamera = workspace.CurrentCamera;
local AnimalVisuals = Animals:WaitForChild("AnimalVisuals", (1 / 0));
local Entries = AnimalState.Entries;
local u2 = {};
local u3 = {};
local u4 = {};
local u5 = {};
local u6 = {};
local RaycastParams_new_ret = RaycastParams.new();
RaycastParams_new_ret.FilterType = Enum.RaycastFilterType.Exclude;
RaycastParams_new_ret.IgnoreWater = true;
RaycastParams_new_ret.RespectCanCollide = true;

local function RefreshTiltFilter() -- Line: 109
    -- upvalues: Animals (copy), LocalPlayer (copy), RaycastParams_new_ret (copy)
    local u7 = {};

    local function add(p8) -- Line: 111
        -- upvalues: u7 (copy)
        if p8 then
            table.insert(u7, p8);
        end;
    end;

    local v9 = Animals;

    if v9 then
        table.insert(u7, v9);
    end;

    local VFX = workspace:FindFirstChild("VFX");

    if VFX then
        table.insert(u7, VFX);
    end;

    local Drops = workspace:FindFirstChild("Drops");

    if Drops then
        table.insert(u7, Drops);
    end;

    local Plants = workspace:FindFirstChild("Plants");

    if Plants then
        table.insert(u7, Plants);
    end;

    local Character = LocalPlayer.Character;

    if Character then
        table.insert(u7, Character);
    end;

    RaycastParams_new_ret.FilterDescendantsInstances = u7;
end;

RefreshTiltFilter();
LocalPlayer.CharacterAdded:Connect(RefreshTiltFilter);

local function PrepareParts(p10) -- Line: 126
    local v11 = {};

    for _, descendant in p10:GetDescendants() do
        if descendant:IsA("BasePart") then
            table.insert(v11, descendant);
            descendant.Anchored = descendant.Name == "WeldPart";
            descendant.CanCollide = false;
            descendant.CanTouch = false;
        end;
    end;

    return v11;
end;

local function BuildRig(p12, p13) -- Line: 140
    -- upvalues: AnimalRigs (copy), CFrame_new_ret (copy), PrepareParts (copy), AnimalInfo (copy), Footsteps (copy), General (copy), Vocals (copy), AnimalVisuals (copy), u3 (copy)
    local v14 = AnimalRigs:WaitForChild(p12);
    v14:WaitForChild("WeldPart");

    if p13 then
        v14:WaitForChild("Animations");
        v14:WaitForChild("AnimationController");
    end;

    local v15 = v14:Clone();
    v15.Name = "AnimalHitbox";
    local WeldPart = v15:FindFirstChild("WeldPart");

    if not WeldPart then
        warn("[AnimalController] " .. p12 .. " rig has no WeldPart - not drawing it");
        v15:Destroy();

        return nil;
    end;

    WeldPart.CFrame = CFrame_new_ret;
    local v16 = PrepareParts(v15);
    local v17 = AnimalInfo.Animals[p12];

    if v17 then
        v17 = v17.Sounds;
    end;

    local v18 = nil;
    local v19;

    if p13 then
        if v17 then
            v19 = v17.Footstep;
        else
            v19 = v17;
        end;
    else
        v19 = p13;
    end;

    if v19 then
        v18 = Instance.new("Sound");
        v18.Name = "Footstep";
        v18.SoundId = "rbxassetid://" .. v19;
        v18.Looped = true;
        v18.Volume = 0;
        v18.RollOffMaxDistance = Footsteps.RollOff;
        v18.SoundGroup = General;
        v18.Parent = WeldPart;
    end;

    local v20 = nil;

    if p13 then
        if v17 then
            v17 = v17.Aggro;
        end;
    else
        v17 = p13;
    end;

    if v17 then
        v20 = Instance.new("Sound");
        v20.Name = "Aggro";
        v20.SoundId = "rbxassetid://" .. v17;
        v20.Volume = Vocals.Volume;
        v20.RollOffMaxDistance = Vocals.Distance;
        v20.SoundGroup = General;
        v20.Parent = WeldPart;
    end;

    v15.Parent = AnimalVisuals;
    local v21 = nil;
    local v22 = v15:FindFirstChildOfClass("AnimationController");

    if p13 and v22 then
        local v23 = v22:FindFirstChildOfClass("Animator");
        local Animations = v15:FindFirstChild("Animations");
        v21 = {};

        for _, v in Animations and Animations:GetChildren() or {} do
            if v:IsA("Animation") then
                v21[v.Name] = v23:LoadAnimation(v);
            end;
        end;
    elseif v22 then
        v22:Destroy();
    end;

    u3[v15] = {
        Playing = nil,
        Shadows = true,
        Stepping = false,
        Kind = p13 and "Rig" or "Impostor",
        PoolKey = (p13 and "Rig:" or "Impostor:") .. p12,
        Species = p12,
        Root = WeldPart,
        Parts = v16,
        Tracks = v21,
        Footstep = v18,
        Aggro = v20
    };

    return v15;
end;

local function StopTracks(p24) -- Line: 237
    if not p24.Tracks then
        return;
    end;

    for _, v in p24.Tracks do
        if v.IsPlaying then
            v:Stop(0);
        end;
    end;

    p24.Playing = nil;
end;

local function Release(p25) -- Line: 245
    -- upvalues: u3 (copy), StopTracks (copy), CFrame_new_ret (copy), u2 (copy)
    if not p25 then
        return;
    end;

    local v26 = u3[p25];

    if not v26 then
        p25:Destroy();

        return;
    end;

    StopTracks(v26);

    if v26.Stepping then
        v26.Footstep.Volume = 0;
        v26.Footstep:Pause();
        v26.Stepping = false;
    end;

    v26.Root.CFrame = CFrame_new_ret;
    v26.TiltUp = nil;
    local v27 = u2[v26.PoolKey];

    if not v27 then
        v27 = {};
        u2[v26.PoolKey] = v27;
    end;

    table.insert(v27, p25);
end;

local function Acquire(p28, p29) -- Line: 271
    -- upvalues: u2 (copy), BuildRig (copy), u3 (copy)
    local v30 = u2[(p28 == "Rig" and "Rig:" or "Impostor:") .. p29];

    if v30 then
        v30 = table.remove(v30);
    end;

    local v31 = v30 or BuildRig(p29, p28 == "Rig");

    if v31 then
        return v31, u3[v31];
    end;

    return nil, nil;
end;

local function SetShadows(p32, p33) -- Line: 282
    if p32.Shadows == p33 then
        return;
    end;

    p32.Shadows = p33;

    for _, v in p32.Parts do
        v.CastShadow = p33;
    end;
end;

local function PlayPose(p34, p35, p36) -- Line: 295
    -- upvalues: u1 (ref)
    local Tracks = p34.Tracks;

    if not Tracks then
        return;
    end;

    local v37 = u1.Poses[p35];

    if v37 then
        v37 = Tracks[v37];
    end;

    if not v37 then
        v37 = u1.PoseFallback and u1.PoseFallback[p35];

        if v37 then
            v37 = Tracks[v37];
        end;

        if not v37 then
            return;
        end;
    end;

    if p34.Playing ~= v37 then
        if p34.Playing and p34.Playing.IsPlaying then
            p34.Playing:Stop(0.15);
        end;

        v37:Play(0.15);
        p34.Playing = v37;
    end;

    local v38 = p35 ~= "Run" and 1 or math.max(p36, 0.1) / u1.WalkClipSpeed;
    p34.Rate = v38;
    v37:AdjustSpeed(v38);
end;

local function AnimFpsFor(p39) -- Line: 330
    -- upvalues: u1 (ref)
    for _, v in u1.AnimFpsTiers do
        if p39 <= v[1] then
            return v[2];
        end;
    end;

    return u1.AnimFpsTiers[#u1.AnimFpsTiers][2];
end;

local function VoiceFootsteps(p40, p41, p42) -- Line: 344
    -- upvalues: Footsteps (copy)
    local Footstep = p41.Footstep;

    if not Footstep then
        return;
    end;

    local v43 = p40.Speed or 0;
    local v44;

    if p42 <= Footsteps.Distance then
        v44 = Footsteps.MinSpeed <= v43;
    else
        v44 = false;
    end;

    if v44 ~= p41.Stepping then
        p41.Stepping = v44;

        if v44 then
            Footstep.Volume = Footsteps.Volume;

            if Footstep.IsPaused then
                Footstep:Resume();
            else
                Footstep:Play();
            end;
        else
            Footstep.Volume = 0;
            Footstep:Pause();
        end;
    end;

    if v44 then
        Footstep.PlaybackSpeed = math.clamp(v43 / Footsteps.SpeedRef, Footsteps.PitchRange[1], Footsteps.PitchRange[2]);
    end;
end;

local function Animate(p45, p46, p47, p48) -- Line: 370
    -- upvalues: PlayPose (copy), VoiceFootsteps (copy), u1 (ref)
    PlayPose(p46, p45.Pose, p45.Speed or 0);
    VoiceFootsteps(p45, p46, p47);
    local v49;

    for _, v in u1.AnimFpsTiers do
        if p47 <= v[1] then
            v49 = v[2];
            break;
        end;
    end;

    v49 = u1.AnimFpsTiers[#u1.AnimFpsTiers][2];
    local Playing = p46.Playing;

    if not Playing then
        return;
    end;

    if v49 <= 0 then
        if p46.Throttled then
            p46.Throttled = false;
            Playing:AdjustSpeed(p46.Rate or 1);
        end;

        return;
    end;

    p46.Throttled = true;
    p46.AnimClock = (p46.AnimClock or 0) + p48;

    if 1 / v49 <= p46.AnimClock then
        Playing.TimePosition = (Playing.TimePosition + p46.AnimClock * (p46.Rate or 1)) % math.max(Playing.Length, 0.01);
        p46.AnimClock = 0;
    end;

    Playing:AdjustSpeed(0);
end;

local function TiltUp(p50, p51, p52, p53) -- Line: 402
    -- upvalues: Tilt (copy), GroundOffset (copy), RaycastParams_new_ret (copy), math_rad_ret (copy)
    if (p50.NextTiltSample or 0) <= p53 then
        p50.NextTiltSample = p53 + 1 / Tilt.SampleHz;
        local v54 = workspace:Raycast(p51 + Vector3.new(0, 4, 0), Vector3.new(0, -(GroundOffset + 10), 0), RaycastParams_new_ret);
        p50.RawUp = v54 and v54.Normal or Vector3.new(0, 1, 0);
    end;

    local v55 = p50.RawUp or Vector3.new(0, 1, 0);

    if v55.Y < math.cos(math_rad_ret) then
        local v56 = (Vector3.new(0, 1, 0)):Cross(v55);
        v55 = v56.Magnitude <= 0.0001 and Vector3.new(0, 1, 0) or CFrame.fromAxisAngle(v56.Unit, math_rad_ret) * Vector3.new(0, 1, 0);
    end;

    local v57 = (p50.TiltUp or v55):Lerp(v55, (math.clamp(Tilt.Rate * p52, 0, 1)));
    local Unit = (v57.Magnitude < 0.0001 and Vector3.new(0, 1, 0) or v57).Unit;
    p50.TiltUp = Unit;

    return Unit;
end;

local function TiltedCF(p58, p59) -- Line: 429
    -- upvalues: GroundOffset (copy)
    local v60 = p58.LookVector * Vector3.new(1, 0, 1);

    if v60.Magnitude < 0.0001 then
        return p58;
    end;

    local v61 = p59:Cross(-v60.Unit);

    if v61.Magnitude < 0.0001 then
        return p58;
    end;

    local Unit = v61.Unit;
    local v62 = Unit:Cross(p59);
    local v63 = p58.Position - Vector3.new(0, GroundOffset, 0);

    return CFrame.fromMatrix(v63, Unit, p59, v62) * CFrame.new(0, GroundOffset, 0);
end;

local function DropVisual(p64) -- Line: 442
    -- upvalues: Release (copy)
    if p64.Visual then
        Release(p64.Visual);
        p64.Visual = nil;
        p64.Data = nil;
        p64.Kind = nil;
    end;
end;

local function RemoveEntry(p65) -- Line: 449
    -- upvalues: Entries (copy), Release (copy)
    local v66 = Entries[p65];

    if not v66 then
        return;
    end;

    if v66.Visual then
        Release(v66.Visual);
        v66.Visual = nil;
        v66.Data = nil;
        v66.Kind = nil;
    end;

    Entries[p65] = nil;
end;

local function OnDead(p67) -- Line: 458
    -- upvalues: Entries (copy), u4 (copy), StopTracks (copy), u5 (copy), Release (copy)
    local v68 = Entries[p67];
    u4[p67] = os.clock();

    if not v68 then
        return;
    end;

    if v68.Visual and v68.Kind == "Rig" then
        local Data = v68.Data;
        StopTracks(Data);
        local v69 = {
            Model = v68.Visual,
            Data = Data,
            Started = os.clock(),
            Position = v68.CF.Position
        };
        table.insert(u5, v69);
        v68.Visual = nil;
        v68.Data = nil;
        v68.Kind = nil;
    end;

    local v70 = Entries[p67];

    if not v70 then
        return;
    end;

    if v70.Visual then
        Release(v70.Visual);
        v70.Visual = nil;
        v70.Data = nil;
        v70.Kind = nil;
    end;

    Entries[p67] = nil;
end;

local function UpdateDying(p71) -- Line: 471
    -- upvalues: u5 (copy), u1 (ref), u6 (copy), Release (copy)
    for i = #u5, 1, -1 do
        local v72 = u5[i];
        local v73 = p71 - v72.Started >= u1.BodyWaitTime;
        local v74;

        if v73 then
            v74 = i;
        else
            v74 = i;

            for i2, v in u6 do
                if i2.Parent then
                    if (i2:GetPivot().Position - v72.Position).Magnitude <= u1.BodyMatchRadius then
                        u6[i2] = nil;
                        v73 = true;
                        break;
                    end;

                    if p71 - v > u1.BodyWaitTime * 2 then
                        u6[i2] = nil;
                    end;
                else
                    u6[i2] = nil;
                end;
            end;
        end;

        if v73 then
            Release(v72.Model);
            table.remove(u5, v74);
        end;
    end;
end;

local function SetTarget(p75, p76, p77) -- Line: 498
    local Position = p76.Position;
    local Magnitude = (Position - p75.TargetPos).Magnitude;
    local v78 = p77 - p75.TargetTime;

    if Magnitude > 0.01 then
        p75.Speed = ((Position - p75.TargetPos) * Vector3.new(1, 0, 1)).Magnitude / math.max(v78, 0.03333333333333333);
        p75.MovedTime = p77;
    end;

    if Magnitude > 0.01 or p76.LookVector:Dot(p75.Target.LookVector) < 0.9999 then
        p75.TweenFrom = (p75.CF.Position - Position).Magnitude > 20 and p76 and p76 or p75.CF;
        p75.TweenStart = p77;
        p75.TweenTime = math.clamp(v78, 0.03333333333333333, 0.6);
    end;

    p75.Target = p76;
    p75.TargetPos = Position;
    p75.TargetTime = p77;
end;

AnimalStream.OnClientEvent:Connect(function(p79) -- Line: 517
    -- upvalues: u4 (copy), Replication (copy), Entries (copy), SetTarget (copy)
    if typeof(p79) ~= "buffer" then
        return;
    end;

    local buffer_len_ret = buffer.len(p79);

    if buffer_len_ret < 2 then
        return;
    end;

    local buffer_readu16_ret = buffer.readu16(p79, 0);

    if buffer_len_ret < buffer_readu16_ret * 10 + 2 then
        return;
    end;

    local os_clock_ret = os.clock();

    for i = 0, buffer_readu16_ret - 1 do
        local v80, v81, v82, v83;
        local v84 = 0;

        while true do
            if v84 == 0 then
                v84 = -1;
                v80 = i * 10 + 2;
                v81 = buffer.readu16(p79, v80);
                v82 = u4[v81];

                if v82 then
                    v84 = 2;
                    continue;
                end;

                v84 = 1;
                continue;
            elseif v84 == 1 then
                v84 = -1;
                local v85 = buffer.readi16(p79, v80 + 2) / 4;
                local v86 = buffer.readi16(p79, v80 + 4) / 4;
                local v87 = buffer.readi16(p79, v80 + 6) / 4;
                local v88 = buffer.readu8(p79, v80 + 8) / 255 * 6.283185307179586;
                local buffer_readu8_ret = buffer.readu8(p79, v80 + 9);
                local v89 = Replication.States[buffer_readu8_ret % 8 + 1] or "Idle";
                local v90 = Replication.Rigs[buffer_readu8_ret // 8 + 1] or Replication.Rigs[1];
                local v91 = CFrame.new(v85, v86, v87) * CFrame.Angles(0, v88, 0);
                local v92 = Entries[v81];

                if v92 then
                    SetTarget(v92, v91, os_clock_ret);
                else
                    v92 = {
                        MovedTime = 0,
                        Speed = 0,
                        FarTimer = 0,
                        Id = v81,
                        Name = v90,
                        CF = v91,
                        Target = v91,
                        TargetPos = v91.Position,
                        TargetTime = os_clock_ret
                    };
                    Entries[v81] = v92;
                end;

                v92.Pose = v89;
                v92.Heard = os_clock_ret;
                v83 = i;
                v84 = 3;
                continue;
            elseif v84 == 2 then
                v84 = -1;

                if os_clock_ret - v82 >= 3 then
                    u4[v81] = nil;
                    v84 = 1;
                    continue;
                end;

                v83 = i;
                v84 = 3;
                continue;
            elseif v84 == 3 then
                v84 = -1;
                break;
            else
                break;
            end;
        end;
    end;
end);

local function HandleEvent(p93, p94) -- Line: 562
    -- upvalues: OnDead (copy), Entries (copy), u1 (ref)
    if p93 == "D" then
        OnDead(p94);

        return;
    end;

    local v95 = Entries[p94];
    local v96;

    if v95 then
        v96 = v95.Data;
    else
        v96 = v95;
    end;

    if not (v96 and (v96.Kind == "Rig" and (v95.Dist and v95.Dist <= u1.AnimDistance))) then
        return;
    end;

    if p93 == "A" then
        local v97 = v96.Tracks and v96.Tracks.Attack;

        if v97 then
            v97:Play(0.1);
        end;
    else
        local v98 = p93 == "G" and v96.Aggro;

        if v98 then
            v98.TimePosition = 0;
            v98:Play();
        end;
    end;
end;

AnimalEvents.OnClientEvent:Connect(function(p99, p100) -- Line: 588
    -- upvalues: HandleEvent (copy), Entries (copy), Release (copy)
    if type(p99) == "table" then
        for _, v in p99 do
            if type(v) == "table" then
                local v101 = v[1];
                local v102 = v[2];

                if type(v102) == "number" then
                    local success, result = pcall(HandleEvent, v101, v102);

                    if not success then
                        warn("[AnimalController] event failed -", result);
                    end;
                end;
            end;
        end;
    end;

    if type(p100) == "table" then
        for _, v in p100 do
            local v103 = Entries[v];

            if v103 then
                if v103.Visual then
                    Release(v103.Visual);
                    v103.Visual = nil;
                    v103.Data = nil;
                    v103.Kind = nil;
                end;

                Entries[v] = nil;
            end;
        end;
    end;
end);
local u104 = {};
local u105 = {};
local u106 = {};
RunService.RenderStepped:Connect(function(p107) -- Line: 613
    -- upvalues: workspace_CurrentCamera (ref), u104 (copy), u105 (copy), u106 (copy), Entries (copy), Replication (copy), Release (copy), u1 (ref), u2 (copy), BuildRig (copy), u3 (copy), Tilt (copy), TiltedCF (copy), TiltUp (copy), Animate (copy), UpdateDying (copy)
    workspace_CurrentCamera = workspace.CurrentCamera;
    local Position = workspace_CurrentCamera.CFrame.Position;
    local os_clock_ret = os.clock();
    table.clear(u104);
    table.clear(u105);
    table.clear(u106);

    for i, v in Entries do
        if os_clock_ret - v.Heard > Replication.ClientTimeout then
            local v108 = Entries[i];

            if v108 then
                if v108.Visual then
                    Release(v108.Visual);
                    v108.Visual = nil;
                    v108.Data = nil;
                    v108.Kind = nil;
                end;

                Entries[i] = nil;
            end;
        else
            if v.TweenFrom then
                local math_clamp_ret = math.clamp((os_clock_ret - v.TweenStart) / v.TweenTime, 0, 1);
                v.CF = v.TweenFrom:Lerp(v.Target, math_clamp_ret);

                if math_clamp_ret >= 1 then
                    v.TweenFrom = nil;
                end;
            else
                v.CF = v.Target;
            end;

            if os_clock_ret - v.MovedTime > 0.6 then
                v.Speed = 0;
            end;

            local v109 = v.TargetPos - Position;
            local math_sqrt_ret = math.sqrt(v109.X * v109.X + v109.Z * v109.Z);
            v.Dist = math_sqrt_ret;

            if u1.MoveDistance < math_sqrt_ret or math.abs(v109.Y) > u1.DrawHeight then
                v.Want = nil;
            else
                if math_sqrt_ret <= u1.ImpostorDistance + (v.Kind == "Rig" and (u1.ImpostorHysteresis or 0) or 0) then
                    table.insert(u106, v);
                end;

                v.Want = "Impostor";
            end;
        end;
    end;

    if #u106 > u1.MaxAnimatedRigs then
        table.sort(u106, function(p110, p111) -- Line: 654
            return p110.Dist < p111.Dist;
        end);
    end;

    for i = 1, math.min(#u106, u1.MaxAnimatedRigs) do
        u106[i].Want = "Rig";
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
                local Name = v.Name;
                local v112 = u2[(Want == "Rig" and "Rig:" or "Impostor:") .. Name];

                if v112 then
                    v112 = table.remove(v112);
                end;

                local v113 = v112 or BuildRig(Name, Want == "Rig");
                local v114;

                if v113 then
                    v114 = u3[v113];
                else
                    v113 = nil;
                    v114 = nil;
                end;

                if v114 then
                    v.Visual = v113;
                    v.Data = v114;
                    v.Kind = Want;
                    v.FarTimer = 0;
                    v114.Root.CFrame = v.CF;
                end;
            end;
        end;

        if Want and v.Data then
            local Data = v.Data;
            local Dist = v.Dist;
            local CF = v.CF;

            if Dist <= Tilt.Distance then
                CF = TiltedCF(v.CF, (TiltUp(v, v.CF.Position, p107, os_clock_ret)));
            else
                v.TiltUp = nil;
            end;

            local v115 = CF * CFrame.new(0, -1, 0);
            local v116;

            if Want == "Rig" and Dist <= u1.AnimDistance then
                table.insert(u104, Data.Root);
                table.insert(u105, v115);
                local v117;

                if Dist <= u1.FullDistance then
                    v117 = not u1.NoShadows;
                else
                    v117 = false;
                end;

                if Data.Shadows == v117 then
                    v116 = v;
                else
                    Data.Shadows = v117;
                    v116 = v;

                    for _, v2 in Data.Parts do
                        v2.CastShadow = v117;
                    end;
                end;
            else
                v.FarTimer = v.FarTimer - p107;

                if v.FarTimer <= 0 then
                    v.FarTimer = 1 / u1.FarUpdateHz;
                    table.insert(u104, Data.Root);
                    table.insert(u105, v115);
                end;

                if Want == "Rig" and Data.Shadows ~= false then
                    Data.Shadows = false;
                    v116 = v;

                    for _, v2 in Data.Parts do
                        v2.CastShadow = false;
                    end;
                else
                    v116 = v;
                end;
            end;

            if Want == "Rig" then
                Animate(v116, Data, Dist, p107);
            end;
        end;
    end;

    UpdateDying(os_clock_ret);

    if #u104 > 0 then
        workspace:BulkMoveTo(u104, u105, Enum.BulkMoveMode.FireCFrameChanged);
    end;
end);
Animals.ChildAdded:Connect(function(p118) -- Line: 713
    -- upvalues: u6 (copy)
    if p118:IsA("Model") and p118.Name:find("PREFAB_ANIMAL") then
        u6[p118] = os.clock();
    end;
end);
task.spawn(function() -- Line: 721
    -- upvalues: Replication (copy), u1 (ref), Release (copy), BuildRig (copy), RunService (copy)
    for _, v in Replication.Rigs do
        local v119 = v;

        for i = 1, u1.PrewarmRigs do
            Release((BuildRig(v119, true)));
            RunService.Heartbeat:Wait();
            local _ = i;
        end;
    end;
end);