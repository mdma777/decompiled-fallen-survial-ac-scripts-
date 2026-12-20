-- Players.Togglewidget0157.PlayerScripts.VFXController
-- Decompiled with Potassium's decompiler.

local Players = game:GetService("Players");
local ReplicatedStorage = game:GetService("ReplicatedStorage");
local RunService = game:GetService("RunService");
local CollectionService = game:GetService("CollectionService");
local Modules = ReplicatedStorage:WaitForChild("Modules");
ReplicatedStorage:WaitForChild("Remotes");
local VFX = workspace:WaitForChild("VFX");
local VFXModule = require(Modules:WaitForChild("VFXModule"));
local NumberUtil = require(Modules:WaitForChild("NumberUtil"));
local RaycastUtil = require(Modules:WaitForChild("RaycastUtil"));
local TreeMarks = require(Modules:WaitForChild("TreeMarks"));
local TreeFall = require(Modules:WaitForChild("TreeFall"));
local Lightning = require(Modules:WaitForChild("Lightning"));
local ClientSignals = ReplicatedStorage:WaitForChild("ClientSignals");
local VFX2 = ClientSignals:WaitForChild("VFX");
local VFXOrdered = ClientSignals:WaitForChild("VFXOrdered");
local LocalPlayer = Players.LocalPlayer;
local u1 = RaycastUtil:FilterFunction("HitIgnore");

local function v3(p2: userdata) -- Line: 99
    -- upvalues: LocalPlayer (copy)
    if not p2:IsDescendantOf(LocalPlayer.Character) then
        return;
    end;

    for _, child in p2:GetChildren() do
        if child:IsA("ParticleEmitter") then
            child.Enabled = false;
        end;
    end;
end;

local function u7(p4, ...) -- Line: 74
    -- upvalues: VFXModule (copy), TreeMarks (copy), TreeFall (copy), Lightning (copy)
    local v5 = { ... };

    if p4 == "CreateProjectile" then
        for _, v in pairs(v5[1]) do
            local success, result = pcall(VFXModule.CreateProjectile, VFXModule, v);

            if not success then
                warn(result, " - BULLET CALCULATION ERROR");
            end;
        end;

        return;
    end;

    if p4 == "TreeChip" then
        TreeMarks.Chip(...);

        return;
    end;

    if p4 == "TreeFall" then
        TreeFall.Play(...);

        return;
    end;

    if p4 == "Lightning" then
        Lightning.Play(...);

        return;
    end;

    local v6 = VFXModule[p4];

    if v6 then
        v6(VFXModule, ...);
    end;
end;

local function v15(p8) -- Line: 39
    local v9 = nil;
    local v10 = nil;

    while true do
        v9 = v9 or p8:FindFirstChild("LeftLowerArm");
        v10 = v10 or p8:FindFirstChild("RightLowerArm");

        if v9 and v10 then
            break;
        end;

        task.wait(0.1);
    end;

    local v11 = v10 and v10:WaitForChild("RightWristRigAttachment");

    if v11 then
        v11.ChildAdded:Connect(function(p12) -- Line: 54
            if p12:IsA("ParticleEmitter") then
                p12.Enabled = false;
            end;
        end);
    end;

    local LeftLowerArm = p8:WaitForChild("LeftLowerArm");
    local v13 = LeftLowerArm and LeftLowerArm:WaitForChild("LeftWristRigAttachment");

    if v13 then
        v13.ChildAdded:Connect(function(p14) -- Line: 65
            if p14:IsA("ParticleEmitter") then
                p14.Enabled = false;
            end;
        end);
    end;
end;

for _, v in CollectionService:GetTagged("HideEffects") do
    v3(v);
end;

CollectionService:GetInstanceAddedSignal("HideEffects"):Connect(v3);
VFXModule:StartEffectPools();
TreeMarks.Init();
VFX2.OnClientEvent:Connect(u7);
VFXOrdered.OnClientEvent:Connect(u7);
local u16 = setmetatable({}, {
    __mode = "k"
});
RunService.Heartbeat:Connect(function() -- Line: 127
    -- upvalues: VFXModule (copy), u16 (copy), VFX (copy), Players (copy), NumberUtil (copy), RaycastUtil (copy), u1 (copy)
    local Lasers = VFXModule.Lasers;
    local workspace_CurrentCamera = workspace.CurrentCamera;
    local os_clock_ret = os.clock();

    for i = #Lasers, 1, -1 do
        local v17 = Lasers[i];
        local v18 = u16[v17];
        local v19;

        if v18 and (not v18.Own and os_clock_ret < v18.Next) then
            v19 = i;
        elseif v17 and (v17.Parent and (v17:FindFirstChild("Laser") and v17.Laser.Enabled)) then
            if not v18 then
                v18 = {
                    Next = 0,
                    FarNext = 0,
                    Own = v17:IsDescendantOf(VFX),
                    Filter = {}
                };
                u16[v17] = v18;
            end;

            v18.Next = os_clock_ret + 0.05;
            local WorldCFrame = v17.Start.WorldCFrame;
            local v20 = false;
            local LocalPlayer2 = Players.LocalPlayer;

            if LocalPlayer2 then
                local Character = LocalPlayer2.Character;

                if Character then
                    local PrimaryPart = Character.PrimaryPart;

                    if PrimaryPart then
                        v20 = not NumberUtil:IsWithin(PrimaryPart.Position, WorldCFrame.Position, 1000);
                    end;
                end;
            end;

            if v20 then
                v17.End.WorldPosition = WorldCFrame.Position;
                v19 = i;
            else
                local v19;
                local v21 = 0;

                while true do
                    if v21 == 0 then
                        v21 = -1;

                        if workspace_CurrentCamera and not v18.Own then
                            v21 = 2;
                            continue;
                        end;

                        v21 = 1;
                        continue;
                    elseif v21 == 1 then
                        v21 = -1;
                        local Filter = v18.Filter;
                        local Parent = v17.Parent;
                        Filter[1] = VFX;
                        Filter[2] = Parent;
                        v19 = i;

                        for i2 = #Filter, 3, -1 do
                            Filter[i2] = nil;
                            local _ = i2;
                        end;

                        local _, v22 = RaycastUtil:Raycast(WorldCFrame.Position, WorldCFrame.RightVector * 1000, "Blacklist", Filter, nil, u1);
                        v17.End.WorldPosition = v22;
                        v21 = 3;
                        continue;
                    elseif v21 == 2 then
                        v21 = -1;
                        local v23 = not NumberUtil:IsWithin(workspace_CurrentCamera.CFrame.Position, WorldCFrame.Position, 300);

                        if v23 and os_clock_ret < v18.FarNext then
                            v19 = i;
                        else
                            local _, v24 = workspace_CurrentCamera:WorldToViewportPoint(WorldCFrame.Position);
                            local _, v25 = workspace_CurrentCamera:WorldToViewportPoint(v17.End.WorldPosition);

                            if v24 or v25 then
                                if v23 then
                                    v18.FarNext = os_clock_ret + 0.5;
                                end;

                                v21 = 1;
                                continue;
                            end;

                            v19 = i;
                        end;

                        v21 = 3;
                        continue;
                    elseif v21 == 3 then
                        v21 = -1;
                        break;
                    else
                        break;
                    end;
                end;
            end;
        else
            table.remove(Lasers, i);
            v19 = i;
        end;
    end;
end);
LocalPlayer.CharacterAdded:Connect(v15);
local Character = LocalPlayer.Character;

if Character then
    v15(Character);
end;

local Random_new_ret = Random.new(54321);

local function StressShot() -- Line: 193
    -- upvalues: Random_new_ret (copy), VFX (copy), u7 (copy)
    local Position = workspace.CurrentCamera.CFrame.Position;
    local v26 = Random_new_ret:NextNumber(0, 6.283185307179586);
    local v27 = 30 + Random_new_ret:NextNumber() ^ 2 * 370;
    local v28 = math.cos(v26) * v27;
    local v29 = Random_new_ret:NextNumber(-3, 6);
    local v30 = math.sin(v26) * v27;
    local v31 = Position + Vector3.new(v28, v29, v30);
    local v32 = Random_new_ret:NextNumber(-25, 25);
    local v33 = Random_new_ret:NextNumber(-6, 4);
    local Unit = (Position + Vector3.new(v32, v33, Random_new_ret:NextNumber(-25, 25)) - v31).Unit;
    local v34 = Random_new_ret:NextNumber() < 0.2;
    local v35 = {};

    for i = 1, v34 and 8 or 1 do
        local v36;

        if v34 then
            local v37 = Random_new_ret:NextNumber(-0.05, 0.05);
            local v38 = Random_new_ret:NextNumber(-0.05, 0.05);
            v36 = (Unit + Vector3.new(v37, v38, Random_new_ret:NextNumber(-0.05, 0.05))).Unit;
        else
            v36 = Unit;
        end;

        local v39 = {
            FilterType = "Blacklist",
            FilterFunction = "Hit",
            HitFunction = "FakeHitFunc",
            StepFunction = "FakeStepFunc",
            Position = v31 + v36 * 2,
            Direction = v36,
            PositionFirst = v31,
            DirectionFirst = v36,
            Filters = { VFX, workspace:FindFirstChild("Drops"), workspace:FindFirstChild("Plants") },
            Speed = v34 and 650 or 2100,
            Gravity = v34 and 0.6 or 0.55,
            MaxRange = v34 and 200 or 1100,
            TracerName = v34 and "ShotgunBullet" or "RifleBullet"
        };
        table.insert(v35, v39);
        local _ = i;
    end;

    u7("CreateProjectile", v35);
end;

local u40 = 0;
local u41 = {
    Rendered = 0,
    FrameTime = 0,
    FrameMax = 0
};
RunService.Heartbeat:Connect(function(p42) -- Line: 217
    -- upvalues: u40 (ref), StressShot (copy)
    local Attribute = script:GetAttribute("StressShots");

    if not Attribute or Attribute <= 0 then
        u40 = 0;

        return;
    end;

    u40 = u40 + Attribute * p42;

    while u40 >= 1 do
        u40 = u40 - 1;
        StressShot();
    end;
end);
RunService.RenderStepped:Connect(function(p43) -- Line: 229
    -- upvalues: u41 (copy)
    if not script:GetAttribute("Stats") then
        return;
    end;

    local v44 = u41;
    v44.Rendered = v44.Rendered + 1;
    local v45 = u41;
    v45.FrameTime = v45.FrameTime + p43;
    u41.FrameMax = math.max(u41.FrameMax, p43);
end);
script:GetAttributeChangedSignal("ResetPeak"):Connect(function() -- Line: 235
    -- upvalues: VFXModule (copy), u41 (copy)
    VFXModule.ProjectileStats.Peak = 0;
    u41.FrameMax = 0;
end);
task.spawn(function() -- Line: 239
    -- upvalues: VFXModule (copy), u41 (copy)
    while true do
        repeat
            task.wait(0.5);
        until script:GetAttribute("Stats");

        local ProjectileStats = VFXModule.ProjectileStats;
        script:SetAttribute("StatLoop", ProjectileStats.Loop);
        script:SetAttribute("StatWall", ProjectileStats.Wall);
        script:SetAttribute("StatFrames", ProjectileStats.Frames);
        script:SetAttribute("StatStepped", ProjectileStats.Stepped);
        script:SetAttribute("StatCreated", ProjectileStats.Created);
        script:SetAttribute("StatWorker", ProjectileStats.Worker or 0);
        script:SetAttribute("StatPeak", (math.round(ProjectileStats.Peak * 1000000)));
        script:SetAttribute("StatOver250us", ProjectileStats.Over250us);
        script:SetAttribute("StatOver1ms", ProjectileStats.Over1ms);
        script:SetAttribute("StatRendered", u41.Rendered);
        script:SetAttribute("StatFrameTime", u41.FrameTime);
        script:SetAttribute("StatFrameMax", u41.FrameMax);
    end;
end);

while true do
    task.wait(15);
    local Lasers = VFXModule.Lasers;

    for _, v in Players:GetPlayers() do
        if v ~= LocalPlayer and (v and v.Parent) then
            local Character2 = v.Character;

            if Character2 then
                for _, child in Character2:GetChildren() do
                    if child:IsA("Model") and child.Name ~= "HolsterModel" then
                        local Attachments = child:FindFirstChild("Attachments");

                        if Attachments then
                            local v46 = Attachments:FindFirstChild("Salvaged Lasersight") or Attachments:FindFirstChild("Military Lasersight");

                            if v46 then
                                local Laser = v46:FindFirstChild("Laser");

                                if Laser and not table.find(Lasers, Laser) then
                                    table.insert(Lasers, Laser);
                                end;
                            end;
                        end;
                    end;
                end;
            end;
        end;
    end;
end;