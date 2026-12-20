-- Players.Togglewidget0157.PlayerScripts.TorsoRenderer
-- Decompiled with Potassium's decompiler.

local Players = game:GetService("Players");
local RunService = game:GetService("RunService");
local ReplicatedStorage = game:GetService("ReplicatedStorage");
local StarterPlayer = game:GetService("StarterPlayer");
local TorsoLook = ReplicatedStorage:WaitForChild("ClientSignals"):WaitForChild("TorsoLook");
local Core = require(script:WaitForChild("Core"));
local LocalPlayer = Players.LocalPlayer;
local workspace_CurrentCamera = workspace.CurrentCamera;
local u1 = {};
local u2 = {
    n = 0
};
local u3 = script:GetAttribute("LOD") ~= false;
local u4 = {
    Compute = 0,
    Write = 0,
    Drawn = 0,
    Frames = 0,
    FrameTime = 0,
    FrameMax = 0,
    Rendered = 0,
    Dispatch = 0,
    Peak = 0,
    Over250us = 0,
    Over1ms = 0
};
script:GetAttributeChangedSignal("LOD"):Connect(function() -- Line: 44
    -- upvalues: u3 (ref)
    u3 = script:GetAttribute("LOD") ~= false;
end);
script:GetAttributeChangedSignal("ResetPeak"):Connect(function() -- Line: 47
    -- upvalues: u4 (copy)
    u4.Peak = 0;
end);

local function Dispatch(p5: userdata, p6: number, p7: number, p8: boolean) -- Line: 51
    -- upvalues: Core (copy), u1 (copy), LocalPlayer (copy), u4 (copy)
    local os_clock_ret = os.clock();
    Core.SetLook(u1, p5, p6, p7, p8, os_clock_ret, p5 == LocalPlayer.Character);
    local v9 = u4;
    v9.Dispatch = v9.Dispatch + (os.clock() - os_clock_ret);
end;

TorsoLook.OnClientEvent:Connect(function(p10) -- Line: 57
    -- upvalues: Players (copy), Core (copy), u1 (copy), LocalPlayer (copy), u4 (copy)
    if typeof(p10) ~= "buffer" then
        return;
    end;

    for i = 0, buffer.len(p10) - 13, 13 do
        local PlayerByUserId = Players:GetPlayerByUserId((buffer.readf64(p10, i)));

        if PlayerByUserId then
            PlayerByUserId = PlayerByUserId.Character;
        end;

        local v11;

        if PlayerByUserId then
            local v12 = buffer.readi16(p10, i + 8) / 10000;
            local v13 = buffer.readi16(p10, i + 10) / 10000;
            local v14 = buffer.readu8(p10, i + 12) == 1;
            local os_clock_ret = os.clock();
            Core.SetLook(u1, PlayerByUserId, v12, v13, v14, os_clock_ret, PlayerByUserId == LocalPlayer.Character);
            local v15 = u4;
            v15.Dispatch = v15.Dispatch + (os.clock() - os_clock_ret);
            v11 = i;
        else
            v11 = i;
        end;
    end;
end);
RunService.PreSimulation:Connect(function() -- Line: 68
    -- upvalues: u1 (copy), Core (copy), workspace_CurrentCamera (copy), u3 (ref), u2 (copy), u4 (copy)
    if next(u1) == nil then
        return;
    end;

    local os_clock_ret = os.clock();
    local v16 = Core.Compute(u1, os_clock_ret, Core.View(workspace_CurrentCamera), u3, u2);
    local os_clock_ret2 = os.clock();
    Core.Write(u2);
    local os_clock_ret3 = os.clock();
    local v17 = u4;
    v17.Compute = v17.Compute + (os_clock_ret2 - os_clock_ret);
    local v18 = u4;
    v18.Write = v18.Write + (os_clock_ret3 - os_clock_ret2);
    local v19 = u4;
    v19.Drawn = v19.Drawn + v16;
    local v20 = u4;
    v20.Frames = v20.Frames + 1;
    local v21 = os_clock_ret3 - os_clock_ret;

    if u4.Peak < v21 then
        u4.Peak = v21;
    end;

    if v21 > 0.00025 then
        local v22 = u4;
        v22.Over250us = v22.Over250us + 1;
    end;

    if v21 > 0.001 then
        local v23 = u4;
        v23.Over1ms = v23.Over1ms + 1;
    end;
end);
RunService.RenderStepped:Connect(function(p24) -- Line: 85
    -- upvalues: u4 (copy)
    local v25 = u4;
    v25.Rendered = v25.Rendered + 1;
    local v26 = u4;
    v26.FrameTime = v26.FrameTime + p24;
    u4.FrameMax = math.max(u4.FrameMax, p24);
end);
task.spawn(function() -- Line: 92
    -- upvalues: u4 (copy)
    while true do
        task.wait(0.5);
        script:SetAttribute("StatCompute", u4.Compute);
        script:SetAttribute("StatWrite", u4.Write);
        script:SetAttribute("StatDrawn", u4.Drawn);
        script:SetAttribute("StatFrames", u4.Frames);
        script:SetAttribute("StatDispatch", u4.Dispatch);
        script:SetAttribute("StatRendered", u4.Rendered);
        script:SetAttribute("StatFrameTime", u4.FrameTime);
        script:SetAttribute("StatFrameMax", u4.FrameMax);
        script:SetAttribute("StatPeak", (math.round(u4.Peak * 1000000)));
        script:SetAttribute("StatOver250us", u4.Over250us);
        script:SetAttribute("StatOver1ms", u4.Over1ms);
    end;
end);
local u27 = {
    Folder = nil,
    Rigs = {}
};

local function ClearStress() -- Line: 111
    -- upvalues: u27 (copy)
    for _, v in u27.Rigs do
        v:Destroy();
    end;

    table.clear(u27.Rigs);
end;

local function BuildStress(p28: number) -- Line: 115
    -- upvalues: u27 (copy), StarterPlayer (copy), workspace_CurrentCamera (copy)
    for _, v in u27.Rigs do
        v:Destroy();
    end;

    table.clear(u27.Rigs);

    if p28 <= 0 then
        return;
    end;

    local StarterCharacter = StarterPlayer:FindFirstChild("StarterCharacter");

    if not StarterCharacter then
        warn("[TorsoRenderer] no StarterCharacter for the stress rigs");

        return;
    end;

    if not (u27.Folder and u27.Folder.Parent) then
        u27.Folder = Instance.new("Folder");
        u27.Folder.Name = "TorsoStress";
        u27.Folder.Parent = workspace:WaitForChild("VFX");
    end;

    StarterCharacter.Archivable = true;
    local CFrame2 = workspace_CurrentCamera.CFrame;
    local Random_new_ret = Random.new(1);

    for i = 1, p28 do
        local v29 = StarterCharacter:Clone();
        local v30 = i;

        for _, descendant in v29:GetDescendants() do
            if descendant:IsA("BaseScript") or (descendant:IsA("Humanoid") or descendant:IsA("Sound")) then
                descendant:Destroy();
            elseif descendant:IsA("BasePart") then
                descendant.CanCollide = false;
                descendant.CanQuery = false;
                descendant.CanTouch = false;
            end;
        end;

        local HumanoidRootPart = v29:FindFirstChild("HumanoidRootPart");
        local Head = v29:FindFirstChild("Head");
        local UpperTorso = v29:FindFirstChild("UpperTorso");
        local v31;

        if Head then
            v31 = Head:FindFirstChild("Neck");
        else
            v31 = Head;
        end;

        local v32;

        if UpperTorso then
            v32 = UpperTorso:FindFirstChild("Waist");
        else
            v32 = UpperTorso;
        end;

        if HumanoidRootPart and (v31 and v32) then
            local v33 = v31:Clone();
            local v34 = v32:Clone();
            v33.Name = "NewNeck";
            v34.Name = "NewWaist";
            v33.Parent = Head;
            v34.Parent = UpperTorso;
            HumanoidRootPart.Anchored = true;
            local v35;

            if v30 % 5 == 0 then
                v35 = Random_new_ret:NextNumber(-3.141592653589793, 3.141592653589793);
            else
                v35 = Random_new_ret:NextNumber(-0.6, 0.6);
            end;

            local v36 = 8 * 75 ^ Random_new_ret:NextNumber();
            local v37 = CFrame2.Position + CFrame.Angles(0, v35, 0) * Vector3.new(CFrame2.LookVector.X, 0, CFrame2.LookVector.Z).Unit * v36;
            v29:PivotTo(CFrame.lookAt(v37, CFrame2.Position * Vector3.new(1, 0, 1) + Vector3.new(0, v37.Y, 0)));
            v29.Parent = u27.Folder;
            table.insert(u27.Rigs, v29);
        else
            v29:Destroy();
        end;
    end;

    StarterCharacter.Archivable = false;
end;

script:GetAttributeChangedSignal("StressRigs"):Connect(function() -- Line: 152
    -- upvalues: BuildStress (copy)
    BuildStress(script:GetAttribute("StressRigs") or 0);
end);
task.spawn(function() -- Line: 155
    -- upvalues: u27 (copy), Core (copy), u1 (copy), LocalPlayer (copy), u4 (copy)
    local Random_new_ret = Random.new();

    while true do
        task.wait(script:GetAttribute("StressLookEvery") or 0.25);

        for _, v in u27.Rigs do
            if v.Parent then
                local v38 = Random_new_ret:NextNumber(-0.6, 0.75);
                local v39 = Random_new_ret:NextNumber(-1, 1);
                local os_clock_ret = os.clock();
                Core.SetLook(u1, v, v38, v39, false, os_clock_ret, v == LocalPlayer.Character);
                local v40 = u4;
                v40.Dispatch = v40.Dispatch + (os.clock() - os_clock_ret);
            end;
        end;
    end;
end);