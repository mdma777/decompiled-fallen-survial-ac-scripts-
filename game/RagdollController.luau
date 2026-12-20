-- Players.Togglewidget0157.PlayerScripts.RagdollController
-- Decompiled with Potassium's decompiler.

local Players = game:GetService("Players");
local RunService = game:GetService("RunService");
local TweenService = game:GetService("TweenService");
local workspace_CurrentCamera = workspace.CurrentCamera;
local VFX = workspace:WaitForChild("VFX");
local Bases = workspace:WaitForChild("Bases");
local PhysicalProperties_new_ret = PhysicalProperties.new(1, 1, 0, 1, 100);
local u1 = {
    Neck = { "UpperTorso", "Head", "Ball", 40, 35 },
    Waist = { "LowerTorso", "UpperTorso", "Ball", 25, 20 },
    LeftShoulder = { "UpperTorso", "LeftUpperArm", "Ball", 95, 70 },
    RightShoulder = { "UpperTorso", "RightUpperArm", "Ball", 95, 70 },
    LeftElbow = { "LeftUpperArm", "LeftLowerArm", "Hinge", 0, 140 },
    RightElbow = { "RightUpperArm", "RightLowerArm", "Hinge", 0, 140 },
    LeftWrist = { "LeftLowerArm", "LeftHand", "Ball", 35, 20 },
    RightWrist = { "RightLowerArm", "RightHand", "Ball", 35, 20 },
    LeftHip = { "LowerTorso", "LeftUpperLeg", "Ball", 60, 25 },
    RightHip = { "LowerTorso", "RightUpperLeg", "Ball", 60, 25 },
    LeftKnee = { "LeftUpperLeg", "LeftLowerLeg", "Hinge", -135, 0 },
    RightKnee = { "RightUpperLeg", "RightLowerLeg", "Hinge", -135, 0 },
    LeftAnkle = { "LeftLowerLeg", "LeftFoot", "Ball", 25, 10 },
    RightAnkle = { "RightLowerLeg", "RightFoot", "Ball", 25, 10 }
};
local u2 = {
    Neck = true,
    Waist = true
};
local u3 = {
    Head = true,
    LowerTorso = true,
    LeftUpperArm = true,
    RightUpperArm = true,
    LeftLowerArm = true,
    RightLowerArm = true,
    LeftUpperLeg = true,
    RightUpperLeg = true,
    LeftLowerLeg = true,
    RightLowerLeg = true,
    LeftHand = true,
    RightHand = true,
    LeftFoot = true,
    RightFoot = true
};
local CFrame_new_ret = CFrame.new(0, 0.15, -0.25);
local LocalRagdolls = VFX:FindFirstChild("LocalRagdolls");

if not LocalRagdolls then
    LocalRagdolls = Instance.new("Folder");
    LocalRagdolls.Name = "LocalRagdolls";
    LocalRagdolls.Parent = VFX;
end;

local u4 = {};
local CorpseFlies = game:GetService("ReplicatedStorage"):WaitForChild("VFX"):WaitForChild("CorpseFlies", 10);
local u5 = {};

local function dropFlies(p6) -- Line: 89
    -- upvalues: u5 (copy)
    if not p6 then
        return;
    end;

    if p6.Flies then
        p6.Flies:Destroy();
    end;

    p6.Flies = nil;
    p6.FlyList = nil;
    u5[p6] = nil;
end;

local function setBuzz(p7, p8, p9) -- Line: 98
    if not p7 then
        return;
    end;

    if p8 and not p7.Playing then
        p7.PlaybackSpeed = 0.94 + math.random() * 0.12;
        p7.TimePosition = math.random() * math.max(p7.TimeLength - 0.2, 0);
        p7:Play();
    elseif not p8 and p7.Playing then
        p7:Stop();
    end;

    p7.Volume = p9;
end;

local function updateFlies(p10, p11, p12) -- Line: 110
    -- upvalues: CorpseFlies (copy), u5 (copy), LocalRagdolls (ref), setBuzz (copy)
    local Main = p10:FindFirstChild("Main");
    local Attribute = p10:GetAttribute("DiedAt");
    local Attribute2 = p10:GetAttribute("Lifetime");

    if not (Main and (CorpseFlies and (type(Attribute) == "number" and (type(Attribute2) == "number" and Attribute2 > 0)))) then
        if not p11 then
            return;
        end;

        if p11.Flies then
            p11.Flies:Destroy();
        end;

        p11.Flies = nil;
        p11.FlyList = nil;
        u5[p11] = nil;

        return;
    end;

    local v13 = (workspace:GetServerTimeNow() - Attribute) / Attribute2;
    local Magnitude = (Main.Position - p12).Magnitude;

    if v13 < 0.45 or 35 + (p11.Flies and 8 or 0) < Magnitude then
        if not p11 then
            return;
        end;

        if p11.Flies then
            p11.Flies:Destroy();
        end;

        p11.Flies = nil;
        p11.FlyList = nil;
        u5[p11] = nil;

        return;
    end;

    local Flies = p11.Flies;

    if not Flies then
        Flies = CorpseFlies:Clone();
        local v14 = {};

        for i = 1, 8 do
            local v15 = Flies:FindFirstChild("Fly" .. i);
            local v16;

            if v15 then
                local v17 = {
                    Gui = v15,
                    Img = v15:FindFirstChild("Img"),
                    Seed = math.random() * 1000,
                    Speed = 0.7 + math.random() * 0.6,
                    T = math.random() * 100,
                    V = math.random() * 100
                };
                table.insert(v14, v17);
                v16 = i;
            else
                v16 = i;
            end;
        end;

        Flies.Parent = LocalRagdolls;
        p11.Flies = Flies;
        p11.FlyList = v14;
        u5[p11] = true;
    end;

    local UpVector = Main.CFrame.UpVector;
    local Vector3_new_ret = Vector3.new(UpVector.X, 0, UpVector.Z);
    local v18 = Vector3_new_ret.Magnitude > 0.2 and Vector3_new_ret.Unit or Vector3.new(1, 0, 0);
    local v19 = v18:Cross(Vector3.new(0, 1, 0));
    p11.FlyAxis = v18;
    p11.FlySide = v19;
    Flies.CFrame = CFrame.new(Main.Position - v18 * 0.9 + Vector3.new(0, 0.45, 0));
    local math_clamp_ret = math.clamp((v13 - 0.45) / 0.55, 0, 1);
    p11.FlyCount = math.floor(math_clamp_ret * 5 + 3 + 0.5);
    local v20 = Magnitude <= 17;
    setBuzz(Flies:FindFirstChild("Buzz"), v20, math_clamp_ret * 0.2 + 0.75);
    local Buzz2 = Flies:FindFirstChild("Buzz2");

    if v20 then
        v20 = math_clamp_ret > 0.25;
    end;

    setBuzz(Buzz2, v20, math_clamp_ret * 0.25 + 0.6);
end;

RunService.Heartbeat:Connect(function(p21) -- Line: 153
    -- upvalues: u5 (copy), workspace_CurrentCamera (copy)
    if next(u5) == nil then
        return;
    end;

    local CFrame2 = workspace_CurrentCamera.CFrame;
    local os_clock_ret = os.clock();

    for i in u5 do
        local FlyList = i.FlyList;
        local FlyAxis = i.FlyAxis;
        local FlySide = i.FlySide;

        if FlyList and (FlyAxis and FlySide) then
            local v22 = i.FlyCount or 0;

            for i2, v in FlyList do
                local Gui = v.Gui;

                if v22 < i2 then
                    if Gui.Enabled then
                        Gui.Enabled = false;
                    end;
                else
                    if not Gui.Enabled then
                        Gui.Enabled = true;
                    end;

                    local Seed = v.Seed;
                    v.V = v.V + p21 * v.Speed;
                    local v23 = math.noise(v.V * 0.55, Seed, 13) * 3.2 + 0.45;
                    local math_clamp_ret = math.clamp(v23 / 0.3, 0, 1);

                    if v23 > 0 then
                        v.T = v.T + p21 * v.Speed;
                    else
                        v23 = 0;
                    end;

                    local v24 = math.noise(v.T, Seed, 0) * 5 + math.noise(os_clock_ret * 7, Seed, 21) * 0.25 * math_clamp_ret;
                    local v25 = math.noise(v.T, Seed, 7) * 2.6 + math.noise(os_clock_ret * 7, Seed, 29) * 0.25 * math_clamp_ret;
                    local v26 = v23 + math.noise(os_clock_ret * 6, Seed, 37) * 0.15 * math_clamp_ret;
                    local v27 = FlyAxis * v24 + FlySide * v25 + Vector3.new(0, v26, 0);
                    local Offset = v.Offset;
                    v.Offset = v27;
                    Gui.StudsOffsetWorldSpace = v27;

                    if Offset and (v.Img and math_clamp_ret > 0) then
                        local v28 = CFrame2:VectorToObjectSpace(v27 - Offset);

                        if v28.X * v28.X + v28.Y * v28.Y > 1e-6 then
                            local Img = v.Img;
                            local math_atan2_ret = math.atan2(v28.X, v28.Y);
                            Img.Rotation = math.deg(math_atan2_ret);
                        end;
                    end;
                end;
            end;
        end;
    end;
end);

local function concealed(p29) -- Line: 198
    local Attribute = p29:GetAttribute("KillEffectUntil");
    local v30;

    if typeof(Attribute) == "number" then
        v30 = workspace:GetServerTimeNow() < Attribute;
    else
        v30 = false;
    end;

    return v30;
end;

local function setHidden(p31, p32) -- Line: 203
    -- upvalues: u4 (copy)
    local v33 = u4[p31];

    if v33 and v33.Fading then
        for _, v in v33.Fading do
            v:Cancel();
        end;

        v33.Fading = nil;
    end;

    if not p32 then
        local Attribute = p31:GetAttribute("KillEffectUntil");

        if typeof(Attribute) == "number" then
            p32 = workspace:GetServerTimeNow() < Attribute;
        else
            p32 = false;
        end;
    end;

    for _, descendant in p31:GetDescendants() do
        if descendant:IsA("BasePart") then
            descendant.LocalTransparencyModifier = (p32 or descendant.Name == "InteractBox") and 1 or 0;
        elseif descendant:IsA("Decal") then
            descendant.LocalTransparencyModifier = p32 and 1 or 0;
        elseif descendant:IsA("ParticleEmitter") or (descendant:IsA("Beam") or descendant:IsA("Trail")) then
            if p32 then
                descendant:SetAttribute("RagdollWasEnabled", descendant.Enabled);
                descendant.Enabled = false;
            elseif descendant:GetAttribute("RagdollWasEnabled") ~= nil then
                descendant.Enabled = descendant:GetAttribute("RagdollWasEnabled");
            end;
        end;
    end;
end;

local function jointFrame(p34, p35) -- Line: 226
    -- upvalues: u2 (copy)
    local v36 = u2[p34] and Vector3.new(0, 1, 0) or Vector3.new(-0, -1, -0);

    if p35 == "Hinge" then
        return CFrame.fromMatrix(Vector3.new(0, 0, 0), Vector3.new(1, 0, 0), v36);
    end;

    return CFrame.fromMatrix(Vector3.new(0, 0, 0), v36, Vector3.new(1, 0, 0));
end;

local function buildRig(u37) -- Line: 236
    -- upvalues: u3 (copy), PhysicalProperties_new_ret (copy), u1 (copy), u2 (copy), LocalRagdolls (ref), setHidden (copy)
    local Main = u37:FindFirstChild("Main");
    local Attribute = u37:GetAttribute("UpperOffset");

    if not Main or typeof(Attribute) ~= "CFrame" then
        return;
    end;

    u37.Archivable = true;
    local success, result = pcall(function() -- Line: 241
        -- upvalues: u37 (copy)
        return u37:Clone();
    end);

    if not (success and result) then
        return;
    end;

    for i in result:GetAttributes() do
        result:SetAttribute(i, nil);
    end;

    local Main2 = result:FindFirstChild("Main");

    if Main2 then
        Main2:Destroy();
    end;

    local InteractBox = result:FindFirstChild("InteractBox");

    if InteractBox then
        InteractBox:Destroy();
    end;

    for _, descendant in result:GetDescendants() do
        if descendant:IsA("WeldConstraint") and descendant.Name == "RagdollJointWeld" then
            descendant:Destroy();
        end;
    end;

    local v38 = {};

    for _, descendant in result:GetDescendants() do
        if descendant:IsA("BasePart") then
            descendant.Anchored = false;
            descendant.CanQuery = false;
            descendant.CanTouch = false;
            descendant.LocalTransparencyModifier = 0;

            if descendant.Parent == result then
                v38[descendant.Name] = descendant;
                descendant.Massless = descendant.Name == "HumanoidRootPart";
                descendant.CanCollide = u3[descendant.Name] == true;
                descendant.CollisionGroup = "CorpseLimbs";
                descendant.CustomPhysicalProperties = PhysicalProperties_new_ret;
            else
                descendant.Massless = true;
                descendant.CanCollide = false;
            end;
        elseif descendant:IsA("LuaSourceContainer") or (descendant:IsA("Highlight") or (descendant:IsA("SelectionBox") or descendant:IsA("BoxHandleAdornment"))) then
            descendant:Destroy();
        end;
    end;

    local UpperTorso = v38.UpperTorso;

    if not UpperTorso then
        result:Destroy();

        return;
    end;

    local v39 = result:FindFirstChildOfClass("Humanoid");

    if v39 then
        v39.EvaluateStateMachine = false;
        v39.RequiresNeck = false;
        v39.BreakJointsOnDeath = false;
        v39.PlatformStand = true;
    end;

    if v38.HumanoidRootPart and v38.LowerTorso then
        v38.HumanoidRootPart.Transparency = 1;
        v38.HumanoidRootPart.CanCollide = false;
        local WeldConstraint = Instance.new("WeldConstraint");
        WeldConstraint.Part0 = v38.LowerTorso;
        WeldConstraint.Part1 = v38.HumanoidRootPart;
        WeldConstraint.Parent = v38.HumanoidRootPart;
    end;

    local v40 = nil;
    local v41 = nil;

    for i, v in u1 do
        local v42 = v38[v[1]];
        local v43 = v38[v[2]];

        if v42 and v43 then
            local v44 = v42:FindFirstChild(i .. "RigAttachment");
            local v45 = v43:FindFirstChild(i .. "RigAttachment");

            if v44 then
                v44 = v44.Position;
            end;

            if v45 then
                v45 = v45.Position;
            end;

            local v46, v47, v48, v49, v50, v51;

            if v44 and v45 then
                v46 = v[3];
                v47 = u2[i] and Vector3.new(0, 1, 0) or Vector3.new(-0, -1, -0);

                if v46 == "Hinge" then
                    v48 = CFrame.fromMatrix(Vector3.new(0, 0, 0), Vector3.new(1, 0, 0), v47);
                else
                    v48 = CFrame.fromMatrix(Vector3.new(0, 0, 0), v47, Vector3.new(1, 0, 0));
                end;

                v49 = Instance.new("Attachment");
                v49.Name = "RagdollJoint";
                v49.CFrame = CFrame.new(v44) * v48;
                v49.Parent = v42;
                v50 = Instance.new("Attachment");
                v50.Name = "RagdollJoint";
                v50.CFrame = CFrame.new(v45) * v48;
                v50.Parent = v43;

                if i == "Neck" then
                    v41 = v50;
                    v40 = v49;
                end;

                if v[3] == "Hinge" then
                    v51 = Instance.new("HingeConstraint");
                    v51.LimitsEnabled = true;
                    v51.LowerAngle = v[4];
                    v51.UpperAngle = v[5];
                    v51.Restitution = 0;
                else
                    v51 = Instance.new("BallSocketConstraint");
                    v51.LimitsEnabled = true;
                    v51.TwistLimitsEnabled = true;
                    v51.UpperAngle = v[4];
                    v51.TwistLowerAngle = -v[5];
                    v51.TwistUpperAngle = v[5];
                    v51.Restitution = 0;
                end;

                v51.Name = "RagdollJoint";
                v51.Attachment0 = v49;
                v51.Attachment1 = v50;
                v51.Parent = v43;
            elseif i == "Neck" then
                local v52 = v43.CFrame * CFrame.new(0, -v43.Size.Y / 2, 0);
                v44 = v42.CFrame:PointToObjectSpace(v52.Position);
                v45 = Vector3.new(0, -v43.Size.Y / 2, 0);
                v46 = v[3];
                v47 = u2[i] and Vector3.new(0, 1, 0) or Vector3.new(-0, -1, -0);

                if v46 == "Hinge" then
                    v48 = CFrame.fromMatrix(Vector3.new(0, 0, 0), Vector3.new(1, 0, 0), v47);
                else
                    v48 = CFrame.fromMatrix(Vector3.new(0, 0, 0), v47, Vector3.new(1, 0, 0));
                end;

                v49 = Instance.new("Attachment");
                v49.Name = "RagdollJoint";
                v49.CFrame = CFrame.new(v44) * v48;
                v49.Parent = v42;
                v50 = Instance.new("Attachment");
                v50.Name = "RagdollJoint";
                v50.CFrame = CFrame.new(v45) * v48;
                v50.Parent = v43;

                if i == "Neck" then
                    v41 = v50;
                    v40 = v49;
                end;

                if v[3] == "Hinge" then
                    v51 = Instance.new("HingeConstraint");
                    v51.LimitsEnabled = true;
                    v51.LowerAngle = v[4];
                    v51.UpperAngle = v[5];
                    v51.Restitution = 0;
                else
                    v51 = Instance.new("BallSocketConstraint");
                    v51.LimitsEnabled = true;
                    v51.TwistLimitsEnabled = true;
                    v51.UpperAngle = v[4];
                    v51.TwistLowerAngle = -v[5];
                    v51.TwistUpperAngle = v[5];
                    v51.Restitution = 0;
                end;

                v51.Name = "RagdollJoint";
                v51.Attachment0 = v49;
                v51.Attachment1 = v50;
                v51.Parent = v43;
            end;
        end;
    end;

    local Attachment = Instance.new("Attachment");
    Attachment.Name = "RagdollPin";
    Attachment.Parent = UpperTorso;
    local AlignPosition = Instance.new("AlignPosition");
    AlignPosition.Mode = Enum.PositionAlignmentMode.OneAttachment;
    AlignPosition.Attachment0 = Attachment;
    AlignPosition.MaxForce = 10000000;
    AlignPosition.MaxVelocity = 10000;
    AlignPosition.Responsiveness = 80;
    AlignPosition.Parent = UpperTorso;
    local AlignOrientation = Instance.new("AlignOrientation");
    AlignOrientation.Mode = Enum.OrientationAlignmentMode.OneAttachment;
    AlignOrientation.Attachment0 = Attachment;
    AlignOrientation.MaxTorque = 10000000;
    AlignOrientation.MaxAngularVelocity = 10000;
    AlignOrientation.Responsiveness = 80;
    AlignOrientation.Parent = UpperTorso;
    local v53 = Main.CFrame * Attribute;
    AlignPosition.Position = v53.Position;
    AlignOrientation.CFrame = v53;
    local AssemblyLinearVelocity = Main.AssemblyLinearVelocity;

    for _, v in v38 do
        v.AssemblyLinearVelocity = AssemblyLinearVelocity;
    end;

    result.Name = "LocalRagdoll";
    local ObjectValue = Instance.new("ObjectValue");
    ObjectValue.Name = "SourceCorpse";
    ObjectValue.Value = u37;
    ObjectValue.Parent = result;
    result.Parent = LocalRagdolls;
    setHidden(u37, true);
    local Attribute2 = u37:GetAttribute("KillEffectUntil");
    local v54;

    if typeof(Attribute2) == "number" then
        v54 = workspace:GetServerTimeNow() < Attribute2;
    else
        v54 = false;
    end;

    if v54 then
        setHidden(result, true);
    end;

    for _, child in u37:GetChildren() do
        if child:IsA("Highlight") then
            child.Adornee = result;
        end;
    end;

    return {
        Rig = result,
        Upper = UpperTorso,
        AP = AlignPosition,
        AO = AlignOrientation,
        Offset = Attribute,
        Parts = v38,
        Main = Main,
        Built = os.clock(),
        NeckA0 = v40,
        NeckA1 = v41
    };
end;

local function dropRig(p55) -- Line: 395
    -- upvalues: u4 (copy), setHidden (copy)
    local v56 = u4[p55];

    if not v56 then
        return;
    end;

    if v56.Rig then
        v56.Rig:Destroy();
        v56.Rig = nil;
    end;

    if p55.Parent then
        setHidden(p55, false);

        for _, child in p55:GetChildren() do
            if child:IsA("Highlight") then
                child.Adornee = nil;
            end;
        end;
    end;
end;

local function holdHead(p57) -- Line: 413
    local NeckA0 = p57.NeckA0;
    local NeckA1 = p57.NeckA1;

    if not (NeckA0 and (NeckA1 and (NeckA0.Parent and NeckA1.Parent))) then
        return;
    end;

    local v58 = NeckA0.WorldPosition - NeckA1.WorldPosition;

    if v58.Magnitude > 0.6 then
        local Parent = NeckA1.Parent;
        Parent.CFrame = Parent.CFrame + v58;
        Parent.AssemblyLinearVelocity = NeckA0.Parent.AssemblyLinearVelocity;
        Parent.AssemblyAngularVelocity = Vector3.new(0, 0, 0);
    end;
end;

local function freezeRig(p59) -- Line: 425
    local NeckA0 = p59.NeckA0;
    local NeckA1 = p59.NeckA1;

    if NeckA0 and (NeckA1 and (NeckA0.Parent and NeckA1.Parent)) then
        local v60 = NeckA0.WorldPosition - NeckA1.WorldPosition;

        if v60.Magnitude > 0.6 then
            local Parent = NeckA1.Parent;
            Parent.CFrame = Parent.CFrame + v60;
            Parent.AssemblyLinearVelocity = NeckA0.Parent.AssemblyLinearVelocity;
            Parent.AssemblyAngularVelocity = Vector3.new(0, 0, 0);
        end;
    end;

    p59.Frozen = true;

    for _, descendant in p59.Rig:GetDescendants() do
        if descendant:IsA("BasePart") then
            descendant.Anchored = true;
        end;
    end;
end;

local u61 = nil;
local u62 = nil;

local function track(u63) -- Line: 438
    -- upvalues: u4 (copy), Players (copy), u61 (ref), setHidden (copy), u62 (ref), u5 (copy)
    if u4[u63] or (not u63:IsA("Model") or u63:GetAttribute("PlayerCorpse") ~= true) then
        return;
    end;

    u4[u63] = {};
    local Attribute = u63:GetAttribute("DiedAt");

    if u63:GetAttribute("BelongsTo") == Players.LocalPlayer.UserId and (Attribute and workspace:GetServerTimeNow() - Attribute < 3) then
        task.defer(u61, u63);
    end;

    local InteractBox = u63:FindFirstChild("InteractBox");

    if InteractBox then
        InteractBox.LocalTransparencyModifier = 1;
    end;

    local Attribute2 = u63:GetAttribute("KillEffectUntil");
    local v64;

    if typeof(Attribute2) == "number" then
        v64 = workspace:GetServerTimeNow() < Attribute2;
    else
        v64 = false;
    end;

    if v64 then
        setHidden(u63, true);
        task.delay(u63:GetAttribute("KillEffectUntil") - workspace:GetServerTimeNow(), function() -- Line: 451
            -- upvalues: u62 (ref), u63 (copy)
            u62(u63);
        end);
    end;

    u63.ChildAdded:Connect(function(p65) -- Line: 455
        -- upvalues: u4 (ref), u63 (copy)
        local v66 = u4[u63];

        if p65:IsA("Highlight") and (v66 and v66.Rig) then
            p65.Adornee = v66.Rig;
        end;
    end);
    u63.ChildRemoved:Connect(function(p67) -- Line: 463
        -- upvalues: u4 (ref), u63 (copy)
        local Name = p67.Name;

        if Name:sub(1, 6) ~= "Armor_" then
            return;
        end;

        local u68 = u4[u63];

        if u68 then
            u68 = u68.Rig;
        end;

        if not u68 then
            return;
        end;

        for _, child in u68:GetChildren() do
            if child.Name == Name and child:IsA("Model") then
                child:Destroy();
            end;
        end;

        task.delay(0.2, function() -- Line: 472
            -- upvalues: u68 (copy), u63 (ref)
            if not (u68.Parent and u63.Parent) then
                return;
            end;

            local function look(p69, p70) -- Line: 474
                if p69 and (p70 and (p69:IsA("BasePart") and p70:IsA("BasePart"))) then
                    p70.Transparency = p69.Transparency;
                end;
            end;

            local Hair = u63:FindFirstChild("Hair");
            local Hair2 = u68:FindFirstChild("Hair");

            if Hair then
                Hair = Hair:FindFirstChild("HairPart");
            end;

            if Hair2 then
                Hair2 = Hair2:FindFirstChild("HairPart");
            end;

            if Hair and (Hair2 and (Hair:IsA("BasePart") and Hair2:IsA("BasePart"))) then
                Hair2.Transparency = Hair.Transparency;
            end;

            local Head = u63:FindFirstChild("Head");
            local Head2 = u68:FindFirstChild("Head");

            if Head and (Head2 and (Head:IsA("BasePart") and Head2:IsA("BasePart"))) then
                Head2.Transparency = Head.Transparency;
            end;

            if Head and Head2 then
                for _, child in Head2:GetChildren() do
                    local v71 = child:IsA("Decal") and Head:FindFirstChild(child.Name);

                    if v71 and v71:IsA("Decal") then
                        child.Transparency = v71.Transparency;
                    end;
                end;
            end;
        end);
    end);
    u63.AncestryChanged:Connect(function(p72, p73) -- Line: 489
        -- upvalues: u4 (ref), u63 (copy), u5 (ref)
        if p73 then
            return;
        end;

        local v74 = u4[u63];

        if v74 and v74.Rig then
            v74.Rig:Destroy();
        end;

        if v74 then
            if v74.Flies then
                v74.Flies:Destroy();
            end;

            v74.Flies = nil;
            v74.FlyList = nil;
            u5[v74] = nil;
        end;

        u4[u63] = nil;
    end);
end;

local function scanFolder(p75) -- Line: 500
    -- upvalues: track (copy)
    for _, child in p75:GetChildren() do
        track(child);
    end;

    p75.ChildAdded:Connect(track);
end;

local Loners = Bases:WaitForChild("Loners");

local function watchLoners(p76) -- Line: 508
    -- upvalues: track (copy)
    if p76.Name == "Corpse" and p76:IsA("Folder") then
        for _, child in p76:GetChildren() do
            track(child);
        end;

        p76.ChildAdded:Connect(track);
    end;
end;

for _, child in Loners:GetChildren() do
    if child.Name == "Corpse" and child:IsA("Folder") then
        for _, child2 in child:GetChildren() do
            track(child2);
        end;

        child.ChildAdded:Connect(track);
    end;
end;

Loners.ChildAdded:Connect(watchLoners);
task.spawn(function() -- Line: 517
    -- upvalues: workspace_CurrentCamera (copy), u4 (copy), buildRig (copy), dropRig (copy), updateFlies (copy)
    while true do
        local Position = workspace_CurrentCamera.CFrame.Position;
        local v77 = {};

        for i in u4 do
            local Main = i:FindFirstChild("Main");

            if Main then
                local Magnitude = (Main.Position - Position).Magnitude;

                if Magnitude <= 250 then
                    table.insert(v77, { i, Magnitude });
                end;
            end;
        end;

        table.sort(v77, function(p78, p79) -- Line: 530
            return p78[2] < p79[2];
        end);
        local v80 = {};

        for i = 1, math.min(#v77, 8) do
            v80[v77[i][1]] = true;
            local _ = i;
        end;

        for i, v in u4 do
            local v81, v82;

            if v80[i] and not v.Rig then
                local v83 = buildRig(i);

                if v83 then
                    v83.Frozen = false;
                    v.StillSince = nil;
                    v.SettledSeen = nil;
                    v81 = i;
                    v82 = v;

                    for i2, v2 in v83 do
                        v82[i2] = v2;
                    end;
                else
                    v82 = v;
                    v81 = i;
                end;
            elseif v80[i] or not v.Rig then
                v82 = v;
                v81 = i;
            else
                dropRig(i);
                v.Frozen = false;
                v82 = v;
                v81 = i;
            end;

            updateFlies(v81, v82, Position);
        end;

        task.wait(0.5);
    end;
end);
RunService.Heartbeat:Connect(function() -- Line: 554
    -- upvalues: u4 (copy), u3 (copy), freezeRig (copy)
    local os_clock_ret = os.clock();

    for i, v in u4 do
        local Rig = v.Rig;

        if Rig and (Rig.Parent and not v.Frozen) then
            local Main = v.Main;

            if Main and Main.Parent then
                local v84 = Main.CFrame * v.Offset;
                v.AP.Position = v84.Position;
                v.AO.CFrame = v84;
                local NeckA0 = v.NeckA0;
                local NeckA1 = v.NeckA1;

                if NeckA0 and (NeckA1 and (NeckA0.Parent and NeckA1.Parent)) then
                    local v85 = NeckA0.WorldPosition - NeckA1.WorldPosition;

                    if v85.Magnitude > 0.6 then
                        local Parent = NeckA1.Parent;
                        Parent.CFrame = Parent.CFrame + v85;
                        Parent.AssemblyLinearVelocity = NeckA0.Parent.AssemblyLinearVelocity;
                        Parent.AssemblyAngularVelocity = Vector3.new(0, 0, 0);
                    end;
                end;

                local v86, v87;

                if v.Built and os_clock_ret - v.Built < 1 then
                    v86 = v;
                    v87 = i;

                    for i2, v2 in v.Parts do
                        if u3[i2] and not v2.CanCollide then
                            v2.CanCollide = true;
                        end;
                    end;
                else
                    v86 = v;
                    v87 = i;
                end;

                if v87:GetAttribute("Settled") then
                    v86.SettledSeen = v86.SettledSeen or os_clock_ret;
                    local v88 = false;

                    for _, v2 in v86.Parts do
                        if v2.AssemblyLinearVelocity.Magnitude > 1.5 or v2.AssemblyAngularVelocity.Magnitude > 2.5 then
                            v88 = true;
                            break;
                        end;
                    end;

                    if v88 then
                        v86.StillSince = nil;
                    else
                        v86.StillSince = v86.StillSince or os_clock_ret;
                    end;

                    if v86.StillSince and os_clock_ret - v86.StillSince >= 0.6 or os_clock_ret - v86.SettledSeen >= 2.5 then
                        freezeRig(v86);
                    end;
                end;
            end;
        end;
    end;
end);
local u89 = nil;

local function stopDeathCam() -- Line: 598
    -- upvalues: u89 (ref), RunService (copy), workspace_CurrentCamera (copy)
    if not u89 then
        return;
    end;

    for i, v in u89.Hidden do
        if i.Parent then
            i.LocalTransparencyModifier = v;
        end;
    end;

    u89 = nil;
    RunService:UnbindFromRenderStep("RagdollDeathCam");
    workspace_CurrentCamera:SetAttribute("DeathCam", nil);
end;

u61 = function(u90) -- Line: 608
    -- upvalues: u4 (copy), buildRig (copy), u89 (ref), RunService (copy), workspace_CurrentCamera (copy), Players (copy), CFrame_new_ret (copy)
    local u91 = u4[u90];

    if not (u91 and u90.Parent) then
        return;
    end;

    local function ensureRig() -- Line: 611
        -- upvalues: u91 (copy), u90 (copy), buildRig (ref)
        if u91.Rig or not u90.Parent then
            return;
        end;

        local v92 = buildRig(u90);

        if v92 then
            v92.Frozen = false;
            u91.StillSince = nil;
            u91.SettledSeen = nil;

            for i, v in v92 do
                u91[i] = v;
            end;
        end;
    end;

    if not u91.Rig and u90.Parent then
        local v93 = buildRig(u90);

        if v93 then
            v93.Frozen = false;
            u91.StillSince = nil;
            u91.SettledSeen = nil;

            for i, v in v93 do
                u91[i] = v;
            end;
        end;
    end;

    if u89 then
        for i, v in u89.Hidden do
            if i.Parent then
                i.LocalTransparencyModifier = v;
            end;
        end;

        u89 = nil;
        RunService:UnbindFromRenderStep("RagdollDeathCam");
        workspace_CurrentCamera:SetAttribute("DeathCam", nil);
    end;

    u89 = {
        Corpse = u90,
        Since = os.clock(),
        Hidden = {}
    };
    workspace_CurrentCamera:SetAttribute("DeathCam", true);
    workspace_CurrentCamera.CameraType = Enum.CameraType.Scriptable;
    game:GetService("TweenService"):Create(workspace_CurrentCamera, TweenInfo.new(0), {
        CFrame = workspace_CurrentCamera.CFrame
    }):Play();
    local u94 = 0;
    RunService:BindToRenderStep("RagdollDeathCam", Enum.RenderPriority.Last.Value, function() -- Line: 630
        -- upvalues: u89 (ref), Players (ref), workspace_CurrentCamera (ref), RunService (ref), u4 (ref), u94 (ref), u91 (copy), u90 (copy), buildRig (ref), CFrame_new_ret (ref)
        local v95 = u89;

        if not v95 then
            return;
        end;

        local os_clock_ret = os.clock();
        local Character = Players.LocalPlayer.Character;
        local v96;

        if Character then
            v96 = Character:FindFirstChildOfClass("Humanoid");
        else
            v96 = Character;
        end;

        if not (v95.Corpse.Parent and (os_clock_ret - v95.Since <= 10 and (os_clock_ret - v95.Since <= 1.5 or workspace_CurrentCamera.CameraType == Enum.CameraType.Scriptable))) or v96 and (v96.Health > 0 and (not Character:GetAttribute("HasCorpse") and os_clock_ret - v95.Since > 1)) then
            if not u89 then
                return;
            end;

            for i, v in u89.Hidden do
                if i.Parent then
                    i.LocalTransparencyModifier = v;
                end;
            end;

            u89 = nil;
            RunService:UnbindFromRenderStep("RagdollDeathCam");
            workspace_CurrentCamera:SetAttribute("DeathCam", nil);

            return;
        end;

        if workspace_CurrentCamera.CameraType ~= Enum.CameraType.Scriptable then
            workspace_CurrentCamera.CameraType = Enum.CameraType.Scriptable;
        end;

        local v97 = u4[v95.Corpse];

        if v97 and (not v97.Rig and os_clock_ret - u94 > 0.2) then
            u94 = os_clock_ret;

            if not u91.Rig and u90.Parent then
                local v98 = buildRig(u90);

                if v98 then
                    v98.Frozen = false;
                    u91.StillSince = nil;
                    u91.SettledSeen = nil;

                    for i, v in v98 do
                        u91[i] = v;
                    end;
                end;
            end;
        end;

        if v97 then
            v97 = v97.Rig;
        end;

        local v99 = v97 and v97.Parent and v97:FindFirstChild("Head") or v95.Corpse:FindFirstChild("Head");

        if not v99 then
            return;
        end;

        if v97 and not v95.Hidden[v99] then
            for _, descendant in v97:GetDescendants() do
                if descendant:IsA("BasePart") and (descendant == v99 or descendant.Name == "Handle") and not v95.Hidden[descendant] then
                    v95.Hidden[descendant] = descendant.LocalTransparencyModifier;
                    descendant.LocalTransparencyModifier = 1;
                end;
            end;
        end;

        workspace_CurrentCamera.CFrame = v99.CFrame * CFrame_new_ret;
    end);
end;

u62 = function(p100) -- Line: 671
    -- upvalues: u4 (copy), u62 (ref), u89 (ref), TweenService (copy)
    local v101 = u4[p100];

    if not (v101 and p100.Parent) then
        return;
    end;

    local Attribute = p100:GetAttribute("KillEffectUntil");
    local v102;

    if typeof(Attribute) == "number" then
        v102 = workspace:GetServerTimeNow() < Attribute;
    else
        v102 = false;
    end;

    if v102 then
        task.delay(0.1, u62, p100);

        return;
    end;

    local v103 = u89;

    if v103 then
        if u89.Corpse == p100 then
            v103 = u89.Hidden;
        else
            v103 = false;
        end;
    end;

    local TweenInfo_new_ret = TweenInfo.new(0.5);
    local v104 = {};

    for _, descendant in (v101.Rig or p100):GetDescendants() do
        if descendant:IsA("BasePart") and descendant.Name ~= "InteractBox" or descendant:IsA("Decal") then
            if v103 and v103[descendant] ~= nil then
                v103[descendant] = 0;
            else
                local v105 = TweenService:Create(descendant, TweenInfo_new_ret, {
                    LocalTransparencyModifier = 0
                });
                v105:Play();
                table.insert(v104, v105);
            end;
        elseif (descendant:IsA("ParticleEmitter") or (descendant:IsA("Beam") or descendant:IsA("Trail"))) and descendant:GetAttribute("RagdollWasEnabled") ~= nil then
            descendant.Enabled = descendant:GetAttribute("RagdollWasEnabled");
        end;
    end;

    v101.Fading = v104;
end;

Players.LocalPlayer.CharacterAdded:Connect(function() -- Line: 697
    -- upvalues: Players (copy), u89 (ref), RunService (copy), workspace_CurrentCamera (copy)
    task.delay(0.5, function() -- Line: 698
        -- upvalues: Players (ref), u89 (ref), RunService (ref), workspace_CurrentCamera (ref)
        local Character = Players.LocalPlayer.Character;

        if Character then
            Character = Character:FindFirstChildOfClass("Humanoid");
        end;

        if Character and Character.Health > 0 then
            if not u89 then
                return;
            end;

            for i, v in u89.Hidden do
                if i.Parent then
                    i.LocalTransparencyModifier = v;
                end;
            end;

            u89 = nil;
            RunService:UnbindFromRenderStep("RagdollDeathCam");
            workspace_CurrentCamera:SetAttribute("DeathCam", nil);
        end;
    end);
end);