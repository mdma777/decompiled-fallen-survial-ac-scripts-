-- Players.Togglewidget0157.PlayerScripts.StateAssetController
-- Decompiled with Potassium's decompiler.

local Players = game:GetService("Players");
local ReplicatedStorage = game:GetService("ReplicatedStorage");
local TweenService = game:GetService("TweenService");
local UserInputService = game:GetService("UserInputService");
local UserService = game:GetService("UserService");
local RunService = game:GetService("RunService");
local LocalPlayer = Players.LocalPlayer;
local PlayerGui = LocalPlayer:WaitForChild("PlayerGui");
local u1 = nil;
local u2 = nil;
local u3 = nil;
local u4 = nil;
local u5 = nil;
local u6 = nil;
local u7 = nil;
local u8 = nil;
local u9 = nil;
local PreferredInputController = LocalPlayer:WaitForChild("PlayerScripts"):WaitForChild("PreferredInputController");

local function _() -- Line: 19
    -- upvalues: PreferredInputController (copy)
    local v10 = PreferredInputController and PreferredInputController:GetAttribute("PreferredInput") == "Gamepad";

    return v10;
end;

local u11 = {};
local u12 = nil;
local u13 = nil;
local u14 = nil;
local u15 = nil;
local u16 = nil;
local u17 = nil;
local u18 = nil;
local u19 = nil;
local u20 = nil;
local u21 = nil;
local u22 = nil;
local u23 = nil;
local u24 = nil;
local u25 = nil;
local u26 = nil;
local u27 = nil;
local u28 = nil;
local u29 = nil;
local u30 = nil;
local u31 = nil;
local u32 = false;
local CharacterScripts = ReplicatedStorage:WaitForChild("CharacterScripts");
local UIs = ReplicatedStorage:WaitForChild("UIs");
local workspace_CurrentCamera = workspace.CurrentCamera;
local Modules = ReplicatedStorage:WaitForChild("Modules");
local SoundModule = require(Modules:WaitForChild("SoundModule"));
local Items = require(Modules:WaitForChild("Items"));
local GamepadIconModule = require(Modules:WaitForChild("GamepadIconModule"));
local NumberUtil = require(Modules:WaitForChild("NumberUtil"));
local TweenUtil = require(Modules:WaitForChild("TweenUtil"));
local Values = ReplicatedStorage:WaitForChild("Values");
local u33 = require(Modules:WaitForChild("AssetContainer"))();
local Children = script:WaitForChild("Animations"):GetChildren();
local Vector2_new_ret = Vector2.new(0, 0);
local u34 = nil;
local u35 = nil;
local u36 = nil;
local u37 = 0;
local u38 = {};
local u39 = {};
local os_clock_ret = os.clock();
local u40 = 0;
local u41 = nil;
local u42 = 0;
local u43 = nil;
local u44 = {
    Grass = 0.85,
    Sand = 1.8,
    Wood = 0.8,
    Metal = 1,
    Rock = 0.85,
    Water = 0.9,
    Mud = 1
};

local function u47(p45: boolean, p46: number) -- Line: 84
    -- upvalues: u17 (ref), TweenService (copy)
    if not (u17 and u17.Parent) then
        return;
    end;

    TweenService:Create(u17, TweenInfo.new(p46, Enum.EasingStyle.Quad), {
        Transparency = p45 and 0 or 1
    }):Play();
end;

local function u50(p48, p49: number) -- Line: 95
    -- upvalues: TweenService (copy)
    local TweenInfo_new_ret = TweenInfo.new(p49 or 1, Enum.EasingStyle.Bounce);
    TweenService:Create(workspace.CurrentCamera, TweenInfo_new_ret, {
        CFrame = p48
    }):Play();
end;

local function u54(p51: number) -- Line: 104
    -- upvalues: u23 (ref), u12 (ref), TweenService (copy)
    if not (u23 and u23.Parent) then
        return;
    end;

    local u52 = u23:Clone();
    u52.Name = "bloodTemp";
    u52.Parent = u12;
    u52.Visible = true;
    local v53 = TweenService:Create(u52, TweenInfo.new(0.35, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, true), {
        ImageTransparency = p51
    });
    v53.Completed:Connect(function() -- Line: 116
        -- upvalues: u52 (copy)
        u52:Destroy();
    end);
    v53:Play();
end;

local function u57(p55: userdata, p56: boolean) -- Line: 122
    -- upvalues: TweenService (copy)
    if not p55.Parent then
        return;
    end;

    local TweenInfo_new_ret = TweenInfo.new(p56 and 0.08 or 0.15, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false);
    TweenService:Create(p55.Img, TweenInfo_new_ret, {
        ImageTransparency = p56 and 0.5 or 1
    }):Play();
end;

local function u58() -- Line: 132
    -- upvalues: u3 (ref)
    local FloorMaterial = u3.FloorMaterial;

    if FloorMaterial then
        return (FloorMaterial == Enum.Material.Grass or FloorMaterial == Enum.Material.LeafyGrass) and "Grass" or ((FloorMaterial == Enum.Material.Snow or (FloorMaterial == Enum.Material.Sand or FloorMaterial == Enum.Material.Glacier)) and "Sand" or ((FloorMaterial == Enum.Material.Wood or FloorMaterial == Enum.Material.WoodPlanks) and "Wood" or ((FloorMaterial == Enum.Material.Metal or (FloorMaterial == Enum.Material.CorrodedMetal or FloorMaterial == Enum.Material.DiamondPlate)) and "Metal" or (FloorMaterial == Enum.Material.Mud and "Mud" or (FloorMaterial == Enum.Material.Rock and "Rock" or (FloorMaterial == Enum.Material.Air and "" or "Rock"))))));
    end;
end;

local function u70(p59) -- Line: 156
    -- upvalues: u3 (ref), u6 (ref), u5 (ref), u35 (ref), SoundModule (copy), u1 (ref), u58 (copy), u44 (copy), LocalPlayer (copy), u43 (ref), u42 (ref)
    if not (u3 and (u3.Parent and (u6 and (u6.Parent and (u5 and u5.Parent))))) then
        return;
    end;

    if u3:GetAttribute("Downed") or u3.Health <= 0 then
        if u35 then
            SoundModule:ToggleFootstep(u1);
            u35 = nil;
        end;

        return;
    end;

    if u3.Health <= 0 then
        return;
    end;

    local HumanoidRootPart = u1:FindFirstChild("HumanoidRootPart");

    if not HumanoidRootPart then
        return;
    end;

    local v60 = u3.SeatPart and "Sit" or p59;
    local Attribute = u6:GetAttribute("IsSprint");
    local Attribute2 = u6:GetAttribute("IsCrouch");
    local Attribute3 = u5:GetAttribute("InWater");
    local Attribute4 = u5:GetAttribute("IsUnder");
    local v61 = u58();
    local v62 = "";

    if v61 and (v60 ~= "Idle" and not (Attribute2 or Attribute4)) then
        if v60 == "Sit" then
            v61 = v62;
        end;
    else
        v61 = v62;
    end;

    local v63 = nil;
    local v64 = HumanoidRootPart:FindFirstChild("Footsteps" .. v61);
    local v65 = u35 ~= v64;

    if v64 then
        local v66 = u44[v61] * (Attribute and 1.75 or 1) * (LocalPlayer:GetAttribute("Armor_HasFlippers") and 0.5 or 1);

        if math.abs(v64.PlaybackSpeed - v66) > 0.0001 then
            v63 = v66;
        end;
    end;

    if v63 and not (v65 or (not u43 or u43 ~= u42)) then
        return;
    end;

    u43 = u42;

    if v65 and v63 then
        SoundModule:ToggleFootstep(u1, v64, v63);
    elseif v65 then
        SoundModule:ToggleFootstep(u1, v64);
    elseif v63 then
        SoundModule:ChangeSoundSpeed(v64, v63);
    end;

    local WalkWater = HumanoidRootPart:FindFirstChild("WalkWater");

    if WalkWater then
        if Attribute3 and (v60 ~= "Idle" and v60 ~= "Sit") then
            local v67 = not WalkWater.IsPlaying;
            local v68 = 0.9 * (Attribute and 1.75 or 1);
            local v69 = math.abs(WalkWater.PlaybackSpeed - v68) > 0.0001 and true or false;

            if v67 and v69 then
                SoundModule:PlaySound(WalkWater, nil, v68);
            elseif v67 then
                SoundModule:PlaySound(WalkWater);
            elseif v69 then
                SoundModule:ChangeSoundSpeed(WalkWater, v68);
            end;
        elseif WalkWater.IsPlaying then
            SoundModule:StopSound(WalkWater);
        end;
    end;

    u35 = v64;
end;

local function _(p71) -- Line: 240
    -- upvalues: u11 (ref), u34 (ref)
    local v72 = u11[p71];

    if v72 and v72.IsPlaying == false then
        if string.sub(p71, 1, 4) == "Swim" then
            v72:Play(0.3);
        else
            v72:Play();
        end;

        u34 = p71;
    end;
end;

local function _(p73) -- Line: 251
    -- upvalues: u11 (ref), u34 (ref)
    local v74 = u11[p73];

    if v74 then
        u34 = "";

        if string.sub(p73, 1, 4) == "Swim" then
            v74:Stop(0.3);

            return;
        end;

        v74:Stop();
    end;
end;

local u75 = { "Pickup", "Drop" };

local function u79(p76) -- Line: 267
    -- upvalues: u11 (ref), u3 (ref), u75 (copy)
    local u77 = u11[p76];

    if not (u77 and (u3 and (u3.Parent and (u3.Health > 0 and not (u3:GetAttribute("Downed") or u77.IsPlaying))))) then
        return;
    end;

    for _, v in u75 do
        local v78 = u11[v];

        if v ~= p76 and (v78 and v78.IsPlaying) then
            v78:Stop(0.15);
        end;
    end;

    u77:Play(0.15);
    local Length = u77.Length;

    if Length <= 0.3 then
        return;
    end;

    task.delay(Length - 0.3, function() -- Line: 277
        -- upvalues: u77 (copy), Length (copy)
        if u77.IsPlaying and u77.TimePosition >= Length - 0.3 - 0.1 then
            u77:Stop(0.3);
        end;
    end);
end;

local function u90() -- Line: 283
    -- upvalues: u3 (ref), u6 (ref), u5 (ref), PreferredInputController (copy), u7 (ref), u8 (ref), u9 (ref), u34 (ref), u11 (ref), u70 (copy)
    if not (u3 and (u3.Parent and (u6 and (u6.Parent and (u5 and u5.Parent))))) then
        return;
    end;

    if u3:GetAttribute("Downed") then
        return "Down";
    end;

    local v80 = PreferredInputController and PreferredInputController:GetAttribute("PreferredInput") == "Gamepad" and (u7 and u7:GetAttribute("Open") or u8 and u8:GetAttribute("Open") or u9 and u9:GetAttribute("MapOpen"));

    if v80 then
        if u34 and u34 ~= "Idle" then
            local v81 = u34;
            local v82 = u11[v81];

            if v82 then
                u34 = "";

                if string.sub(v81, 1, 4) == "Swim" then
                    v82:Stop(0.3);
                else
                    v82:Stop();
                end;
            end;
        end;

        local Idle = u11.Idle;

        if Idle and Idle.IsPlaying == false then
            Idle:Play();
            u34 = "Idle";
        end;

        u70("Idle");

        return;
    end;

    local Attributes = u6:GetAttributes();
    local v83 = (Attributes.IsCrouch and "Crouch" or "") .. (Attributes.IsSprint and "Sprint" or "") .. Attributes.Direction;
    local SeatPart = u3.SeatPart;
    local v84;

    if SeatPart == nil then
        v84 = v83 == "Crouch" and "CrouchIdle" or v83;
        local string_find_ret = string.find(v84, "Left");
        local string_find_ret2 = string.find(v84, "Right");

        if v84 == "" then
            v84 = "Idle";
        elseif string.find(v84, "Sprint") then
            v84 = "Sprint" .. (string_find_ret and "Left" or (string_find_ret2 and "Right" or ""));
        elseif string_find_ret or string_find_ret2 then
            v84 = (Attributes.IsCrouch and "Crouch" or "") .. (string_find_ret and "Left" or "Right");
        end;

        if u5:GetAttribute("IsSwim") then
            local v85 = Attributes.Direction or "";
            v84 = v85 == "" and "SwimIdle" or (string.find(v85, "Left") and "SwimLeft" or (string.find(v85, "Right") and "SwimRight" or (v85 == "Backward" and "SwimBackward" or "SwimForward")));
        end;
    else
        v84 = "Sit";
    end;

    if u34 ~= v84 then
        local v86 = u34;
        local v87 = u11[v86];

        if v87 then
            u34 = "";

            if string.sub(v86, 1, 4) == "Swim" then
                v87:Stop(0.3);
            else
                v87:Stop();
            end;
        end;
    end;

    local v88 = u11[v84];

    if v88 and v88.IsPlaying == false then
        if string.sub(v84, 1, 4) == "Swim" then
            v88:Play(0.3);
        else
            v88:Play();
        end;

        u34 = v84;
    end;

    if v84 == "Sit" and (SeatPart ~= nil and (SeatPart.Name == "VehicleSeat" and (SeatPart.Parent ~= nil and (SeatPart.Parent:GetAttribute("Helicopter") == true and SeatPart.Parent:GetAttribute("CockpitArms") == nil)))) then
        local SitPilot = u11.SitPilot;

        if SitPilot and SitPilot.IsPlaying == false then
            SitPilot:Play();
            u34 = "SitPilot";
        end;
    else
        local v89 = u34 == "Sit" and v84 ~= "Sit" and u11.SitPilot;

        if v89 then
            u34 = "";
            v89:Stop();
        end;
    end;

    u70(v84);
end;

local u91 = false;
local u92 = {};

local function _() -- Line: 353
    -- upvalues: u92 (copy), u91 (ref), RunService (copy)
    for _, v in u92 do
        v:Disconnect();
    end;

    table.clear(u92);

    if u91 then
        u91 = false;
        RunService:UnbindFromRenderStep("VehicleHideLocalParts");
    end;
end;

local u93 = {};
local u94 = 0;

local function u96() -- Line: 373
    -- upvalues: u94 (ref), UIs (copy), u93 (copy), RunService (copy)
    u94 = u94 + 1;
    local u95 = u94;
    task.delay(0.5, function() -- Line: 376
        -- upvalues: UIs (ref), u94 (ref), u95 (copy), u93 (ref), RunService (ref)
        for _, child in pairs(UIs:GetChildren()) do
            if u94 ~= u95 then
                return;
            end;

            if not u93[child] then
                u93[child] = child:Clone();
            end;

            RunService.Heartbeat:Wait();
        end;
    end);
end;

local function v109(u97) -- Line: 387
    -- upvalues: u34 (ref), u35 (ref), u36 (ref), u1 (ref), UIs (copy), u94 (ref), u93 (copy), PlayerGui (copy), CharacterScripts (copy), u38 (ref), u3 (ref), workspace_CurrentCamera (copy), u96 (copy), u12 (ref), SoundModule (copy), u11 (ref), u75 (copy), u15 (ref), u13 (ref), u20 (ref), u37 (ref), u50 (copy), u2 (ref), u90 (copy), u70 (copy), u91 (ref), u92 (copy), RunService (copy), u4 (ref), u24 (ref), u25 (ref), TweenService (copy), u79 (copy), u5 (ref), LocalPlayer (copy), u6 (ref), u7 (ref), u8 (ref), u9 (ref), Children (copy)
    u34 = "";
    u35 = nil;
    u36 = false;
    u1 = u97;

    while not (UIs:FindFirstChild("Main") and UIs:FindFirstChild("Loading")) do
        task.wait();
    end;

    u94 = u94 + 1;

    for _, child in pairs(UIs:GetChildren()) do
        local v98 = u93[child] or child:Clone();
        u93[child] = nil;
        v98.Parent = PlayerGui;
    end;

    for _, v in pairs(u93) do
        v:Destroy();
    end;

    table.clear(u93);
    local v99;

    while true do
        v99 = CharacterScripts:GetChildren();

        if #v99 >= 14 then
            break;
        end;

        task.wait();
    end;

    for _, v in pairs(v99) do
        v:Clone().Parent = u97;
    end;

    for _, v in pairs(u38) do
        v:Disconnect();
    end;

    u38 = {};
    u3 = u97:WaitForChild("Humanoid");
    workspace_CurrentCamera.CameraType = Enum.CameraType.Custom;
    workspace_CurrentCamera.CameraSubject = u3;
    table.insert(u38, u3.Died:Connect(u96));
    local AttributeChangedSignal = u3:GetAttributeChangedSignal("Downed");
    table.insert(u38, AttributeChangedSignal:Connect(function() -- Line: 432
        -- upvalues: u12 (ref), u3 (ref), u35 (ref), SoundModule (ref), u34 (ref), u11 (ref), u75 (ref), u15 (ref), u13 (ref), u20 (ref), workspace_CurrentCamera (ref), u37 (ref), u50 (ref), u2 (ref), u90 (ref)
        if not (u12 and u12.Parent) then
            return;
        end;

        local Attribute = u3:GetAttribute("Downed");

        if Attribute then
            if u35 then
                SoundModule:StopSound(u35);
                u35 = nil;
            end;

            if u34 then
                local v100 = u34;
                local v101 = u11[v100];

                if v101 then
                    u34 = "";

                    if string.sub(v100, 1, 4) == "Swim" then
                        v101:Stop(0.3);
                    else
                        v101:Stop();
                    end;
                end;
            end;

            for _, v in u75 do
                local v102 = u11[v];

                if v102 and v102.IsPlaying then
                    v102:Stop();
                end;
            end;
        end;

        u15.Visible = Attribute;
        u13.Visible = not Attribute;
        u20.Visible = not Attribute;
        workspace_CurrentCamera.CameraType = Attribute and Enum.CameraType.Scriptable or Enum.CameraType.Custom;
        workspace_CurrentCamera.CameraSubject = u3;
        u37 = u37 + 1;
        local v103 = u37;
        local DownFall = u11.DownFall;
        local Down = u11.Down;

        if Attribute then
            u50(u2.CFrame * CFrame.new(0, -2.5, 0), 1.2);
            local DownFall2 = u11.DownFall;

            if DownFall2 and DownFall2.IsPlaying == false then
                DownFall2:Play();
                u34 = "DownFall";
            end;

            local os_clock_ret2 = os.clock();

            while DownFall and (DownFall.Length <= 0 and os.clock() - os_clock_ret2 < 1) do
                task.wait();
            end;

            task.wait((math.max((DownFall and (DownFall.Length or 0) or 0) - 0.25, 0)));

            if v103 ~= u37 or not u3:GetAttribute("Downed") then
                return;
            end;

            if Down and not Down.IsPlaying then
                Down:Play(0.25);
                u34 = "Down";
            end;

            if DownFall then
                DownFall:Stop(0.25);
            end;
        else
            local DownFall2 = u11.DownFall;

            if DownFall2 then
                u34 = "";
                DownFall2:Stop();
            end;

            local Down2 = u11.Down;

            if Down2 then
                u34 = "";
                Down2:Stop();
            end;

            if u3.Health > 0 then
                u90();
            end;
        end;
    end));
    local PropertyChangedSignal = u3:GetPropertyChangedSignal("FloorMaterial");
    table.insert(u38, PropertyChangedSignal:Connect(function() -- Line: 470
        -- upvalues: u70 (ref), u34 (ref)
        u70(u34);
    end));
    local PropertyChangedSignal2 = u3:GetPropertyChangedSignal("SeatPart");
    table.insert(u38, PropertyChangedSignal2:Connect(function() -- Line: 473
        -- upvalues: u3 (ref), u91 (ref), u97 (copy), u92 (ref), RunService (ref), u90 (ref)
        local SeatPart = u3.SeatPart;

        if SeatPart and SeatPart.Parent then
            if not u91 then
                local u104 = {};

                local function track(p105: userdata) -- Line: 481
                    -- upvalues: u104 (copy)
                    if not (p105:IsA("BasePart") or p105:IsA("Decal")) then
                        return;
                    end;

                    u104[p105] = true;
                    p105.LocalTransparencyModifier = 1;
                end;

                for _, descendant in u97:GetDescendants() do
                    if descendant:IsA("BasePart") or descendant:IsA("Decal") then
                        u104[descendant] = true;
                        descendant.LocalTransparencyModifier = 1;
                    end;
                end;

                table.insert(u92, u97.DescendantAdded:Connect(track));
                table.insert(u92, u97.DescendantRemoving:Connect(function(p106) -- Line: 490
                    -- upvalues: u104 (copy)
                    u104[p106] = nil;
                end));
                u91 = true;
                RunService:BindToRenderStep("VehicleHideLocalParts", Enum.RenderPriority.Last.Value, function() -- Line: 494
                    -- upvalues: u97 (ref), u92 (ref), u91 (ref), RunService (ref), u104 (copy)
                    if u97.Parent then
                        for i in u104 do
                            if i.LocalTransparencyModifier ~= 1 then
                                i.LocalTransparencyModifier = 1;
                            end;
                        end;

                        return;
                    end;

                    for _, v in u92 do
                        v:Disconnect();
                    end;

                    table.clear(u92);

                    if u91 then
                        u91 = false;
                        RunService:UnbindFromRenderStep("VehicleHideLocalParts");
                    end;
                end);
            end;
        else
            for _, v in u92 do
                v:Disconnect();
            end;

            table.clear(u92);

            if u91 then
                u91 = false;
                RunService:UnbindFromRenderStep("VehicleHideLocalParts");
            end;
        end;

        u90();
    end));

    for _, v in u92 do
        v:Disconnect();
    end;

    table.clear(u92);

    if u91 then
        u91 = false;
        RunService:UnbindFromRenderStep("VehicleHideLocalParts");
    end;

    u11 = {};
    u2 = u97:WaitForChild("HumanoidRootPart");
    u4 = u97:WaitForChild("InteractController");
    local AttributeChangedSignal2 = u4:GetAttributeChangedSignal("Reviving");
    table.insert(u38, AttributeChangedSignal2:Connect(function() -- Line: 520
        -- upvalues: u12 (ref), u4 (ref), u36 (ref), u24 (ref), u25 (ref), TweenService (ref)
        if not (u12 and u12.Parent) then
            return;
        end;

        local Attribute = u4:GetAttribute("Reviving");
        u4:GetAttribute("ReviveStart");

        if not u36 or Attribute then
            if Attribute and not u36 then
                u36 = true;
                u25.Size = UDim2.new(0, 0, 1, 0);
                local v107 = TweenService:Create(u25, TweenInfo.new(4, Enum.EasingStyle.Linear, Enum.EasingDirection.In), {
                    Size = UDim2.new(1, 0, 1, 0)
                });
                v107:Play();
                u24.Visible = true;

                repeat
                    wait();
                until not u36 and tick() - u4:GetAttribute("ReviveStart") < 4;

                v107:Cancel();
            end;

            return;
        end;

        u36 = false;
        u24.Visible = false;
    end));
    local AttributeChangedSignal3 = u4:GetAttributeChangedSignal("PickupAnim");
    table.insert(u38, AttributeChangedSignal3:Connect(function() -- Line: 544
        -- upvalues: u79 (ref)
        u79("Pickup");
    end));
    u5 = u97:WaitForChild("WaterController");
    local AttributeChangedSignal4 = u5:GetAttributeChangedSignal("IsSwim");
    table.insert(u38, AttributeChangedSignal4:Connect(u90));
    local AttributeChangedSignal5 = u5:GetAttributeChangedSignal("InWater");
    table.insert(u38, AttributeChangedSignal5:Connect(function() -- Line: 551
        -- upvalues: u70 (ref), u34 (ref)
        u70(u34);
    end));
    local AttributeChangedSignal6 = LocalPlayer:GetAttributeChangedSignal("Armor_HasFlippers");
    table.insert(u38, AttributeChangedSignal6:Connect(function() -- Line: 554
        -- upvalues: u70 (ref), u34 (ref)
        u70(u34);
    end));
    local AttributeChangedSignal7 = u5:GetAttributeChangedSignal("IsUnder");
    table.insert(u38, AttributeChangedSignal7:Connect(function() -- Line: 555
    end));
    u6 = u97:WaitForChild("StateController");
    local AttributeChangedSignal8 = u6:GetAttributeChangedSignal("Direction");
    table.insert(u38, AttributeChangedSignal8:Connect(u90));
    local AttributeChangedSignal9 = u6:GetAttributeChangedSignal("IsSprint");
    table.insert(u38, AttributeChangedSignal9:Connect(u90));
    local AttributeChangedSignal10 = u6:GetAttributeChangedSignal("IsCrouch");
    table.insert(u38, AttributeChangedSignal10:Connect(u90));
    u7 = u97:WaitForChild("WheelController");
    local AttributeChangedSignal11 = u7:GetAttributeChangedSignal("Open");
    table.insert(u38, AttributeChangedSignal11:Connect(u90));
    u8 = u97:WaitForChild("InventoryController");
    local AttributeChangedSignal12 = u8:GetAttributeChangedSignal("Open");
    table.insert(u38, AttributeChangedSignal12:Connect(u90));
    local AttributeChangedSignal13 = u8:GetAttributeChangedSignal("DropAnim");
    table.insert(u38, AttributeChangedSignal13:Connect(function() -- Line: 568
        -- upvalues: u79 (ref)
        u79("Drop");
    end));
    u9 = u97:WaitForChild("TeamNavigationController");
    local AttributeChangedSignal14 = u9:GetAttributeChangedSignal("MapOpen");
    table.insert(u38, AttributeChangedSignal14:Connect(u90));
    RunService.Stepped:Wait();

    if u3 and u3.Parent then
        for _, v in pairs(Children) do
            local os_clock_ret2 = os.clock();
            local u108 = v;

            while true do
                local success, result = pcall(function() -- Line: 579
                    -- upvalues: u11 (ref), u108 (copy), u3 (ref)
                    u11[u108.Name] = u3:LoadAnimation(u108);
                end);

                if success then
                    break;
                end;

                if os.clock() - os_clock_ret2 >= 0.5 then
                    warn("Failed to load animation", u108, result);
                    break;
                end;

                RunService.Stepped:Wait();
            end;
        end;

        local Idle = u11.Idle;

        if Idle and Idle.IsPlaying == false then
            Idle:Play();
            u34 = "Idle";
        end;
    end;
end;

local function u149(p110) -- Line: 594
    -- upvalues: u39 (ref), u12 (ref), u16 (ref), u19 (ref), Values (copy), u3 (ref), os_clock_ret (ref), u33 (copy), u41 (ref), GamepadIconModule (copy), PreferredInputController (copy), u40 (ref), UserInputService (copy), u30 (ref), u26 (ref), u27 (ref), u28 (ref), u29 (ref), u31 (ref), u32 (ref), TweenUtil (copy), LocalPlayer (copy), u13 (ref), u14 (ref), u15 (ref), u17 (ref), u18 (ref), u20 (ref), u21 (ref), u22 (ref), u23 (ref), u24 (ref), u25 (ref)
    if not p110:IsA("ScreenGui") or p110.Name ~= "Main" then
        return;
    end;

    for _, v in pairs(u39) do
        v:Disconnect();
    end;

    u39 = {};
    u12 = p110;
    u16 = u12:WaitForChild("Death");
    u19 = u16:WaitForChild("Footer");

    local function BedReady(p111) -- Line: 610
        -- upvalues: Values (ref)
        local Attribute = p111:GetAttribute("Index");

        if Attribute == nil or type(shared.Beds) ~= "table" then
            return true;
        end;

        for _, v in pairs(shared.Beds) do
            if v.Index == Attribute then
                return type(v.BedTimer) ~= "number" and true or v.BedTimer - (Values.ServerOS.Value - (v.LastRespawn or 0)) <= 0;
            end;
        end;

        return true;
    end;

    for _, descendant in pairs(u19:GetDescendants()) do
        if descendant:IsA("TextButton") then
            descendant.MouseEnter:Connect(function() -- Line: 624
                -- upvalues: descendant (copy)
                descendant:SetAttribute("Hover", true);
            end);
            descendant.MouseLeave:Connect(function() -- Line: 625
                -- upvalues: descendant (copy)
                descendant:SetAttribute("Hover", nil);
            end);
            descendant.MouseButton1Click:Connect(function() -- Line: 626
                -- upvalues: u3 (ref), BedReady (copy), descendant (copy), os_clock_ret (ref), u33 (ref)
                if u3.Health > 0 then
                    return;
                end;

                if not BedReady(descendant) then
                    return;
                end;

                if os.clock() - os_clock_ret <= 0.2 then
                    return;
                end;

                os_clock_ret = os.clock();
                u3:SetAttribute("AttemptRespawn", true);
                u33("Fire", "7\15\159EH\20\15\221\215\196 8\21P\138\228\240{<\1", "T\139#\255\177\141\234\180\173\30\2222\'^\1\23\130\143%\206", descendant:GetAttribute("Index") or tonumber(descendant.Name));
            end);
        end;
    end;

    local Bags = u19:WaitForChild("BagStrip"):WaitForChild("Bags");
    local Fade = Bags.Parent:WaitForChild("Fade");

    local function FadeBagEdges() -- Line: 641
        -- upvalues: Bags (copy), Fade (copy)
        local v112 = Bags.AbsoluteCanvasSize.X - Bags.AbsoluteWindowSize.X;
        local X = Bags.CanvasPosition.X;
        Fade.Transparency = NumberSequence.new({
            NumberSequenceKeypoint.new(0, X > 1 and 1 or 0),
            NumberSequenceKeypoint.new(0.07, 0),
            NumberSequenceKeypoint.new(0.93, 0),
            NumberSequenceKeypoint.new(1, X < v112 - 1 and 1 or 0)
        });
    end;

    local function ScrollBagsBy(p113) -- Line: 651
        -- upvalues: Bags (copy)
        local math_max_ret = math.max(Bags.AbsoluteCanvasSize.X - Bags.AbsoluteWindowSize.X, 0);
        Bags.CanvasPosition = Vector2.new(math.clamp(Bags.CanvasPosition.X + p113, 0, math_max_ret), 0);
    end;

    local function WheelBags(u114) -- Line: 655
        -- upvalues: Bags (copy)
        local CanvasPosition = Bags.CanvasPosition;
        task.delay(0.03, function() -- Line: 657
            -- upvalues: Bags (ref), CanvasPosition (copy), u114 (copy)
            if Bags.CanvasPosition == CanvasPosition then
                local v115 = u114 * Bags.AbsoluteWindowSize.Y * 2;
                local math_max_ret = math.max(Bags.AbsoluteCanvasSize.X - Bags.AbsoluteWindowSize.X, 0);
                Bags.CanvasPosition = Vector2.new(math.clamp(Bags.CanvasPosition.X + v115, 0, math_max_ret), 0);
            end;
        end);
    end;

    local List = Bags:WaitForChild("List");

    local function SizeBagCanvas() -- Line: 665
        -- upvalues: List (copy), Bags (copy)
        Bags.CanvasSize = UDim2.new(0, math.max(List.AbsoluteContentSize.X + 16, Bags.AbsoluteSize.X), 1, 0);
    end;

    u39[#u39 + 1] = List:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(SizeBagCanvas);
    u39[#u39 + 1] = Bags:GetPropertyChangedSignal("AbsoluteSize"):Connect(SizeBagCanvas);
    Bags.CanvasSize = UDim2.new(0, math.max(List.AbsoluteContentSize.X + 16, Bags.AbsoluteSize.X), 1, 0);
    u39[#u39 + 1] = Bags:GetPropertyChangedSignal("CanvasPosition"):Connect(FadeBagEdges);
    u39[#u39 + 1] = Bags:GetPropertyChangedSignal("AbsoluteCanvasSize"):Connect(function() -- Line: 673
        -- upvalues: Bags (copy), FadeBagEdges (copy)
        local math_max_ret = math.max(Bags.AbsoluteCanvasSize.X - Bags.AbsoluteWindowSize.X, 0);
        Bags.CanvasPosition = Vector2.new(math.clamp(Bags.CanvasPosition.X + (1 / 0), 0, math_max_ret), 0);
        FadeBagEdges();
    end);
    u39[#u39 + 1] = Bags.MouseWheelForward:Connect(function() -- Line: 677
        -- upvalues: Bags (copy)
        local CanvasPosition = Bags.CanvasPosition;
        local u116 = -1;
        task.delay(0.03, function() -- Line: 657
            -- upvalues: Bags (ref), CanvasPosition (copy), u116 (copy)
            if Bags.CanvasPosition == CanvasPosition then
                local v117 = u116 * Bags.AbsoluteWindowSize.Y * 2;
                local math_max_ret = math.max(Bags.AbsoluteCanvasSize.X - Bags.AbsoluteWindowSize.X, 0);
                Bags.CanvasPosition = Vector2.new(math.clamp(Bags.CanvasPosition.X + v117, 0, math_max_ret), 0);
            end;
        end);
    end);
    u39[#u39 + 1] = Bags.MouseWheelBackward:Connect(function() -- Line: 678
        -- upvalues: Bags (copy)
        local CanvasPosition = Bags.CanvasPosition;
        local u118 = 1;
        task.delay(0.03, function() -- Line: 657
            -- upvalues: Bags (ref), CanvasPosition (copy), u118 (copy)
            if Bags.CanvasPosition == CanvasPosition then
                local v119 = u118 * Bags.AbsoluteWindowSize.Y * 2;
                local math_max_ret = math.max(Bags.AbsoluteCanvasSize.X - Bags.AbsoluteWindowSize.X, 0);
                Bags.CanvasPosition = Vector2.new(math.clamp(Bags.CanvasPosition.X + v119, 0, math_max_ret), 0);
            end;
        end);
    end);
    FadeBagEdges();
    u41 = u19:WaitForChild("00"):WaitForChild("GamepadSelected");
    u41.Visible = false;
    GamepadIconModule.Register(u41.ImageLabel, "ButtonA");

    local function getDeadzone() -- Line: 687
        -- upvalues: PreferredInputController (ref)
        return PreferredInputController:GetAttribute("JoystickDeadzone") or 0.225;
    end;

    local u120 = 0;
    local u121 = false;

    local function GetVisibleDeathButtons() -- Line: 691
        -- upvalues: u19 (ref)
        local v122 = {};

        for _, descendant in u19:GetDescendants() do
            if descendant:IsA("TextButton") and descendant.Visible then
                table.insert(v122, descendant);
            end;
        end;

        table.sort(v122, function(p123, p124) -- Line: 698
            return p123.Name < p124.Name;
        end);

        return v122;
    end;

    local function UpdateGamepadDeathSelection(p125) -- Line: 702
        -- upvalues: u41 (ref), u40 (ref), PreferredInputController (ref), GamepadIconModule (ref), Bags (copy)
        if not u41 then
            return;
        end;

        local v126 = p125[u40 + 1];

        if not v126 then
            return;
        end;

        u41.Parent = v126;
        local v127 = PreferredInputController and PreferredInputController:GetAttribute("PreferredInput") == "Gamepad";
        u41.Visible = v127;
        u41.ImageLabel.Image = GamepadIconModule.GetIcon("ButtonA");
        u41.UIStroke.Enabled = v126.Parent ~= Bags;

        if v126.Parent == Bags then
            local v128 = v126.AbsolutePosition.X - Bags.AbsolutePosition.X;
            local v129 = v128 + v126.AbsoluteSize.X;
            local X = Bags.AbsoluteWindowSize.X;

            if v128 < 12 then
                local math_max_ret = math.max(Bags.AbsoluteCanvasSize.X - Bags.AbsoluteWindowSize.X, 0);
                Bags.CanvasPosition = Vector2.new(math.clamp(Bags.CanvasPosition.X + (v128 - 12), 0, math_max_ret), 0);

                return;
            end;

            if X - 12 < v129 then
                local math_max_ret = math.max(Bags.AbsoluteCanvasSize.X - Bags.AbsoluteWindowSize.X, 0);
                Bags.CanvasPosition = Vector2.new(math.clamp(Bags.CanvasPosition.X + (v129 - X + 12), 0, math_max_ret), 0);
            end;
        end;
    end;

    local v133 = UserInputService.InputBegan:Connect(function(p130) -- Line: 721
        -- upvalues: u16 (ref), GetVisibleDeathButtons (copy), u120 (ref), u40 (ref), UpdateGamepadDeathSelection (copy), u3 (ref), BedReady (copy), os_clock_ret (ref), u33 (ref)
        if not (u16 and u16.Visible) then
            return;
        end;

        if p130.UserInputType ~= Enum.UserInputType.Gamepad1 then
            return;
        end;

        local KeyCode = p130.KeyCode;
        local v131 = GetVisibleDeathButtons();

        if #v131 == 0 then
            return;
        end;

        if KeyCode == Enum.KeyCode.DPadRight or KeyCode == Enum.KeyCode.DPadDown then
            if os.clock() - u120 < 0.15 then
                return;
            end;

            u120 = os.clock();
            u40 = (u40 - 1) % #v131;
            UpdateGamepadDeathSelection(v131);

            return;
        end;

        if KeyCode ~= Enum.KeyCode.DPadLeft and KeyCode ~= Enum.KeyCode.DPadUp then
            local v132 = KeyCode == Enum.KeyCode.ButtonA and v131[u40 + 1];

            if v132 then
                if u3.Health > 0 then
                    return;
                end;

                if not BedReady(v132) then
                    return;
                end;

                if os.clock() - os_clock_ret <= 0.2 then
                    return;
                end;

                os_clock_ret = os.clock();
                u3:SetAttribute("AttemptRespawn", true);
                u33("Fire", "7\15\159EH\20\15\221\215\196 8\21P\138\228\240{<\1", "T\139#\255\177\141\234\180\173\30\2222\'^\1\23\130\143%\206", v132:GetAttribute("Index") or tonumber(v132.Name));
            end;

            return;
        end;

        if os.clock() - u120 < 0.15 then
            return;
        end;

        u120 = os.clock();
        u40 = (u40 + 1) % #v131;
        UpdateGamepadDeathSelection(v131);
    end);
    table.insert(u39, v133);
    local v137 = UserInputService.InputChanged:Connect(function(p134) -- Line: 755
        -- upvalues: u16 (ref), GetVisibleDeathButtons (copy), PreferredInputController (ref), u121 (ref), u40 (ref), UpdateGamepadDeathSelection (copy)
        if not (u16 and u16.Visible) then
            return;
        end;

        if p134.UserInputType ~= Enum.UserInputType.Gamepad1 then
            return;
        end;

        if p134.KeyCode ~= Enum.KeyCode.Thumbstick1 then
            return;
        end;

        local X = p134.Position.X;
        local Y = p134.Position.Y;
        local v135 = GetVisibleDeathButtons();

        if #v135 == 0 then
            return;
        end;

        local v136 = PreferredInputController:GetAttribute("JoystickDeadzone") or 0.225;

        if v136 < math.abs(X) or v136 < math.abs(Y) then
            if not u121 then
                u121 = true;

                if v136 < X or Y < -v136 then
                    u40 = (u40 - 1) % #v135;
                else
                    u40 = (u40 + 1) % #v135;
                end;

                UpdateGamepadDeathSelection(v135);
            end;
        else
            u121 = false;
        end;
    end);
    table.insert(u39, v137);
    u39[#u39 + 1] = PreferredInputController:GetAttributeChangedSignal("PreferredInput"):Connect(function() -- Line: 783
        -- upvalues: u16 (ref), GetVisibleDeathButtons (copy), UpdateGamepadDeathSelection (copy)
        if not (u16 and u16.Visible) then
            return;
        end;

        UpdateGamepadDeathSelection((GetVisibleDeathButtons()));
    end);
    u30 = u12:WaitForChild("GamepadControls");
    u26 = u30:WaitForChild("DeathBar");
    u27 = u26:WaitForChild("Bar"):WaitForChild("Fill");
    u28 = u26:WaitForChild("ImageLabel");
    u29 = u30:WaitForChild("RespawnLabel");
    local UDim2_new_ret = UDim2.new(0.153, 0, 2.03, 0);
    local UDim2_new_ret2 = UDim2.new(0.13, 0, 1.73, 0);
    local UDim2_new_ret3 = UDim2.new(0.18, 0, 2.4, 0);
    local UDim2_new_ret4 = UDim2.new(0.236, 0, 0.0275, 0);
    local UDim2_new_ret5 = UDim2.new(0.21, 0, 0.025, 0);
    local u138 = 0;

    u31 = function() -- Line: 804
        -- upvalues: u32 (ref), u26 (ref), u27 (ref), u28 (ref), UDim2_new_ret (copy), u29 (ref), u3 (ref), PreferredInputController (ref)
        u32 = false;
        u26.Visible = false;
        u27.Size = UDim2.new(0, 0, 1, 0);
        u28.Size = UDim2_new_ret;
        local v139 = u3:GetAttribute("Downed") and PreferredInputController and PreferredInputController:GetAttribute("PreferredInput") == "Gamepad";
        u29.Visible = v139;
    end;

    u3:GetAttributeChangedSignal("Downed"):Connect(function() -- Line: 813
        -- upvalues: u3 (ref), u29 (ref), PreferredInputController (ref), u32 (ref), u31 (ref)
        local Attribute = u3:GetAttribute("Downed");
        local v140;

        if Attribute then
            v140 = PreferredInputController and PreferredInputController:GetAttribute("PreferredInput") == "Gamepad" and not u32;
        else
            v140 = Attribute;
        end;

        u29.Visible = v140;

        if not Attribute then
            u31();
        end;
    end);
    u39[#u39 + 1] = PreferredInputController:GetAttributeChangedSignal("PreferredInput"):Connect(function() -- Line: 820
        -- upvalues: u3 (ref), u32 (ref), u29 (ref), PreferredInputController (ref)
        if u3:GetAttribute("Downed") and not u32 then
            local v141 = PreferredInputController and PreferredInputController:GetAttribute("PreferredInput") == "Gamepad";
            u29.Visible = v141;
        end;
    end);
    u39[#u39 + 1] = UserInputService.InputBegan:Connect(function(p142) -- Line: 827
        -- upvalues: PreferredInputController (ref), u16 (ref), u32 (ref), u138 (ref), u3 (ref), u31 (ref), u29 (ref), u26 (ref), UDim2_new_ret5 (copy), TweenUtil (ref), UDim2_new_ret4 (copy), u27 (ref), u28 (ref), UDim2_new_ret2 (copy), UDim2_new_ret (copy), UDim2_new_ret3 (copy), LocalPlayer (ref)
        if p142.UserInputType ~= Enum.UserInputType.Gamepad1 then
            return;
        end;

        if p142.KeyCode ~= Enum.KeyCode.ButtonR3 then
            return;
        end;

        local v143 = PreferredInputController and PreferredInputController:GetAttribute("PreferredInput") == "Gamepad";

        if not v143 then
            return;
        end;

        if u16 and u16.Visible then
            return;
        end;

        if u32 then
            return;
        end;

        u32 = true;
        u138 = os.clock();
        local u144 = false;
        task.spawn(function() -- Line: 838
            -- upvalues: u32 (ref), u3 (ref), u31 (ref), u138 (ref), u144 (ref), u29 (ref), u26 (ref), UDim2_new_ret5 (ref), TweenUtil (ref), UDim2_new_ret4 (ref), u27 (ref), u28 (ref), UDim2_new_ret2 (ref), UDim2_new_ret (ref), UDim2_new_ret3 (ref), LocalPlayer (ref)
            while true do
                local v145;
                local u144, v145;
                local v146 = 0;

                while true do
                    if v146 == 0 then
                        v146 = -1;

                        if not u32 then
                            return;
                        end;

                        if u3.Health <= 0 and not u3:GetAttribute("Downed") then
                            u31();

                            return;
                        end;

                        v145 = os.clock() - u138;

                        if not u144 then
                            v146 = 2;
                            continue;
                        end;

                        v146 = 1;
                        continue;
                    elseif v146 == 1 then
                        v146 = -1;
                        local math_clamp_ret = math.clamp(v145 / 3, 0, 1);
                        u27.Size = UDim2.new(math_clamp_ret, 0, 1, 0);
                        u28.Size = UDim2.new(UDim2_new_ret2.X.Scale + (UDim2_new_ret.X.Scale - UDim2_new_ret2.X.Scale) * math_clamp_ret, 0, UDim2_new_ret2.Y.Scale + (UDim2_new_ret.Y.Scale - UDim2_new_ret2.Y.Scale) * math_clamp_ret, 0);

                        if math_clamp_ret >= 1 then
                            TweenUtil:Tween(u28, "Size", UDim2_new_ret3, 0.15, "Back", "Out");
                            task.wait(0.15);
                            TweenUtil:Tween(u28, "Size", UDim2_new_ret, 0.1, "Quad", "In");
                            task.wait(0.1);
                            local TextChatService = game:GetService("TextChatService");
                            local u147 = TextChatService:FindFirstChild("TextChannels") and TextChatService.TextChannels:FindFirstChild("WHISPER/" .. LocalPlayer.UserId);

                            if u147 then
                                pcall(function() -- Line: 871
                                    -- upvalues: u147 (copy)
                                    u147:SendAsync("/kill");
                                end);
                            end;

                            u31();

                            return;
                        end;

                        task.wait();
                        v146 = 0;
                        continue;
                    elseif v146 == 2 then
                        v146 = -1;

                        if v145 >= 0.25 then
                            u144 = true;
                            u29.Visible = true;
                            u26.Size = UDim2_new_ret5;
                            u26.Visible = true;
                            TweenUtil:Tween(u26, "Size", UDim2_new_ret4, 0.3, "Back", "Out");
                            u27.Size = UDim2.new(0, 0, 1, 0);
                            u28.Size = UDim2_new_ret2;
                            v146 = 1;
                            continue;
                        end;

                        task.wait();
                        break;
                    else
                        break;
                    end;
                end;
            end;
        end);
    end);
    u39[#u39 + 1] = UserInputService.InputEnded:Connect(function(p148) -- Line: 883
        -- upvalues: u32 (ref), u31 (ref)
        if p148.UserInputType ~= Enum.UserInputType.Gamepad1 then
            return;
        end;

        if p148.KeyCode ~= Enum.KeyCode.ButtonR3 then
            return;
        end;

        if u32 then
            u31();
        end;
    end);
    u13 = u12:WaitForChild("Inventory");
    u14 = u12:WaitForChild("Toolbar");
    u15 = u12:WaitForChild("Down");
    u17 = u16:WaitForChild("Background");
    u18 = u16:WaitForChild("Header");
    u20 = u12:WaitForChild("Compass");
    u21 = u12:WaitForChild("Stats");
    u22 = u12:WaitForChild("Map");
    u23 = u12:WaitForChild("Blood");
    u24 = u12:WaitForChild("Revive");
    u25 = u24:WaitForChild("Fill");
end;

local function _(p150) -- Line: 906
    -- upvalues: Vector2_new_ret (copy)
    local v151 = 0.5 + (p150.X - Vector2_new_ret.X) / 12800;
    local v152 = typeof(p150) == "Vector3" and p150.Z or p150.Y;

    return UDim2.new(v151, 0, 0.5 + (v152 - Vector2_new_ret.Y) / 12800, 0);
end;

u33("Setup", "7\15\159EH\20\15\221\215\196 8\21P\138\228\240{<\1", "n*\140\2\133W\189\208\240J*\235\t\226\138$\154\1\f\194", function(p153, p154, u155) -- Line: 914
    -- upvalues: Values (copy), LocalPlayer (copy), u33 (copy), NumberUtil (copy), Items (copy), u18 (ref), UserService (copy), Players (copy), ReplicatedStorage (copy), os_clock_ret (ref), u3 (ref), u19 (ref), u22 (ref), u41 (ref), u40 (ref), UserInputService (copy), workspace_CurrentCamera (copy), u2 (ref), u50 (copy), u16 (ref), u30 (ref), u29 (ref), u31 (ref), PreferredInputController (copy), GamepadIconModule (copy), u15 (ref), u13 (ref), u14 (ref), u20 (ref), u21 (ref), u17 (ref), u47 (copy)
    if Values.InstantRespawn.Value then
        local Character = LocalPlayer.Character;
        local v156;

        if Character then
            v156 = Character:FindFirstChildOfClass("Humanoid");
        else
            v156 = Character;
        end;

        task.wait(2);

        while LocalPlayer.Character == Character and (not v156 or v156.Health <= 0) do
            u33(
                "Fire",
                "7\15\159EH\20\15\221\215\196 8\21P\138\228\240{<\1",
                "T\139#\255\177\141\234\180\173\30\2222\'^\1\23\130\143%\206",
                0
            );
            task.wait(3);
        end;

        return;
    end;

    local v157 = NumberUtil:FormatTime(p153 or 0, "Days", "Minutes", true);
    local v158 = nil;

    if type(p154) == "number" then
        local v159 = Items[p154];

        if v159 then
            v158 = v159.Name;
            u18.KillerWeapon.Image = type(v159.Image) == "table" and v159.Image.Default or v159.Image;
            u18.KillerWeapon.Visible = true;
            u18.KillerDetail.Visible = true;
        end;
    end;

    local v160 = nil;

    if type(u155) == "number" then
        local success, result = pcall(function() -- Line: 944
            -- upvalues: UserService (ref), u155 (copy)
            return UserService:GetUserInfosByUserIdsAsync({ u155 });
        end);

        if success and result then
            local v161 = result[1];

            if v161 then
                task.defer(function() -- Line: 950
                    -- upvalues: Players (ref), u155 (copy), u18 (ref)
                    local UserThumbnailAsync = Players:GetUserThumbnailAsync(u155, Enum.ThumbnailType.AvatarBust, Enum.ThumbnailSize.Size352x352);
                    u18.KillerCharacter.Image = UserThumbnailAsync;
                    u18.Visible = UserThumbnailAsync ~= nil;
                end);
                local v162 = not v161.HasVerifiedBadge and "" or utf8.char(57344);

                if v161.DisplayName == v161.Username then
                    v160 = `@{v161.Username}{v162}`;
                else
                    v160 = `{v161.DisplayName}{v162}(@{v161.Username})`;
                end;
            end;
        end;
    end;

    u18.KillerName.Text = v160 or (v158 or (p154 or "Unknown"));
    u18.AliveFor.Text = v157;

    require(ReplicatedStorage:WaitForChild("MapRender"):WaitForChild("MapLook")).Respawn = function(u163) -- Line: 966
        -- upvalues: os_clock_ret (ref), u3 (ref), u33 (ref)
        task.defer(function() -- Line: 967
            -- upvalues: os_clock_ret (ref), u3 (ref), u33 (ref), u163 (copy)
            if os.clock() - os_clock_ret <= 0.2 then
                return;
            end;

            os_clock_ret = os.clock();

            if u3 then
                u3:SetAttribute("AttemptRespawn", true);
            end;

            u33("Fire", "7\15\159EH\20\15\221\215\196 8\21P\138\228\240{<\1", "T\139#\255\177\141\234\180\173\30\2222\'^\1\23\130\143%\206", u163);
        end);
    end;

    local u164 = nil;
    local u165 = 0;

    local function u169() -- Line: 979
        -- upvalues: u164 (ref), u165 (ref), u19 (ref), u22 (ref), Items (ref)
        u164 = shared.Beds;
        u165 = 0;

        for _, descendant in pairs(u19:GetDescendants()) do
            if descendant:IsA("TextButton") and descendant.Name ~= "00" then
                descendant.Visible = false;
                descendant:SetAttribute("Index", nil);
            end;
        end;

        for _, child in pairs(u22.Frame.Map:GetChildren()) do
            if child.Name:match("^Bed%d") then
                child:Destroy();
            end;
        end;

        for i, v in pairs(u164) do
            local v166 = Items[v.ID];
            local v167 = u19:FindFirstChild((i <= 9 and "0" or "") .. i, true);

            if v167 then
                local v168 = v.Name or (v.ID == 194 and "Unnamed Bed" or "Unnamed Bag");
                v167.Ring.Icon.Image = v166.Image.Default;
                v167.TextLabel.Text = string.upper(v168);
                v167:SetAttribute("Index", v.Index);
                v167.Visible = true;
                u165 = u165 + 1;
            end;
        end;
    end;

    u169();
    local u170 = false;
    task.defer(function() -- Line: 1012
        -- upvalues: u19 (ref), u164 (ref), u41 (ref), u169 (copy), u40 (ref), Values (ref), u170 (ref), UserInputService (ref)
        local v171 = u19;
        local v172 = {
            Ready = { Color3.fromRGB(78, 94, 40), Color3.fromRGB(150, 180, 70) },
            Cooling = { Color3.fromRGB(150, 52, 38), Color3.fromRGB(215, 95, 70) },
            Picked = { Color3.fromRGB(40, 105, 165), Color3.fromRGB(95, 165, 230) }
        };

        while true do
            if not (v171 and (v171.Parent and u19 == v171)) then
                UserInputService.MouseBehavior = Enum.MouseBehavior.LockCenter;
                UserInputService.MouseIconEnabled = false;

                return;
            end;

            if shared.Beds ~= u164 then
                local v173 = u41 and u41.Parent;

                if v173 then
                    v173 = v173:GetAttribute("Index");
                end;

                u169();
                local v174 = {};

                for _, descendant in pairs(u19:GetDescendants()) do
                    if descendant:IsA("TextButton") and descendant.Visible then
                        table.insert(v174, descendant);
                    end;
                end;

                table.sort(v174, function(p175, p176) -- Line: 1028
                    return p175.Name < p176.Name;
                end);
                u40 = 0;

                for i, v in ipairs(v174) do
                    if v173 ~= nil and v:GetAttribute("Index") == v173 then
                        u40 = i - 1;
                        break;
                    end;
                end;

                if u41 and v174[u40 + 1] then
                    u41.Parent = v174[u40 + 1];
                end;
            end;

            for i, v in pairs(u164) do
                local math_max_ret = math.max(v.BedTimer - (Values.ServerOS.Value - (v.LastRespawn or 0)), 0);
                local v177 = u19:FindFirstChild((i <= 9 and "0" or "") .. i, true);

                if v177 then
                    local v178 = v177:GetAttribute("Hover") or u41 and u41.Visible and u41.Parent == v177;
                    local v179;

                    if v178 then
                        v179 = v172.Picked;
                    elseif math_max_ret == 0 then
                        v179 = v172.Ready;
                    else
                        v179 = v172.Cooling;
                    end;

                    v177.Back.Body.BackgroundColor3 = v179[1];
                    v177.Back.Cap.Round.BackgroundColor3 = v179[1];
                    v177.Ring.UIStroke.Color = v179[2];
                    v177.Ring.Icon.ImageColor3 = math_max_ret == 0 and Color3.fromRGB(255, 255, 255) or Color3.fromRGB(150, 150, 150);
                    v177.Timer.Visible = math_max_ret ~= 0;
                    v177.Timer.Text = math_max_ret;
                    local X = v177.AbsoluteSize.X;
                    local Y = v177.AbsoluteSize.Y;
                    local v180 = (math_max_ret == 0 or X <= 0) and 0 or (#tostring(math_max_ret) * 0.26 + 0.08) * Y / X;
                    v177.TextLabel.Size = UDim2.new(math.max(0.74 - v180, 0.2), 0, 0.5, 0);
                    local TextLabel = v177.TextLabel;
                    local math_floor_ret = math.floor(Y * 0.32);
                    TextLabel.TextSize = math.max(math_floor_ret, 8);
                    local Timer = v177.Timer;
                    local math_floor_ret2 = math.floor(Y * 0.46);
                    Timer.TextSize = math.max(math_floor_ret2, 8);
                end;
            end;

            if u41 and u41.Parent then
                u41.UIStroke.Enabled = u41.Parent.Name == "00";
            end;

            if u170 then
                UserInputService.MouseBehavior = Enum.MouseBehavior.Default;
                UserInputService.MouseIconEnabled = true;
            end;

            task.wait(0.1);
        end;
    end);
    workspace_CurrentCamera.CameraType = Enum.CameraType.Scriptable;

    if u2 and (u2.Parent and not workspace_CurrentCamera:GetAttribute("DeathCam")) then
        u50(u2.CFrame * CFrame.new(0, -2.5, 0), 1.2);
    end;

    u16.Visible = true;

    if u30 then
        local ToolbarLeft = u30:FindFirstChild("ToolbarLeft");
        local ToolbarRight = u30:FindFirstChild("ToolbarRight");
        local ToolTip = u30:FindFirstChild("ToolTip");

        if ToolbarLeft then
            ToolbarLeft.Visible = false;
        end;

        if ToolbarRight then
            ToolbarRight.Visible = false;
        end;

        if ToolTip then
            ToolTip.Visible = false;
        end;
    end;

    u29.Visible = false;
    u31();
    u40 = 0;

    if u41 and u19 then
        local v181 = {};

        for _, descendant in u19:GetDescendants() do
            if descendant:IsA("TextButton") and descendant.Visible then
                table.insert(v181, descendant);
            end;
        end;

        table.sort(v181, function(p182, p183) -- Line: 1098
            return p182.Name < p183.Name;
        end);

        if #v181 > 0 and u41 then
            u41.Parent = v181[1];
            local v184 = PreferredInputController and PreferredInputController:GetAttribute("PreferredInput") == "Gamepad";
            u41.Visible = v184;
            u41.ImageLabel.Image = GamepadIconModule.GetIcon("ButtonA");
        end;
    end;

    u15.Visible = false;
    u13.Visible = false;
    u14.Visible = false;
    u20.Visible = false;
    u21.Visible = false;
    task.delay(0.5, function() -- Line: 1110
        -- upvalues: u2 (ref), workspace_CurrentCamera (ref), u50 (ref)
        if not (u2 and (u2.Parent and not workspace_CurrentCamera:GetAttribute("DeathCam"))) then
            return;
        end;

        u50(u2.CFrame * CFrame.new(0, -2.5, 0) * CFrame.Angles(0, 0, -0.4363323129985824), 1);
    end);
    task.wait(1);

    if not u17.Parent then
        return;
    end;

    u47(true, 2.5);
    task.wait(2.5);

    if not u17.Parent then
        return;
    end;

    u22:SetAttribute("Locked", true);
    u22.Visible = true;
    u18.Visible = true;
    u19.Visible = true;
    u47(false, 2.5);
    workspace_CurrentCamera.CameraType = Enum.CameraType.Custom;
    u170 = true;
end);
u33("Setup", "7\15\159EH\20\15\221\215\196 8\21P\138\228\240{<\1", "T\139#\255\177\141\234\180\173\30\2222\'^\1\23\130\143%\206", function(p185, p186, p187) -- Line: 1128
    -- upvalues: u54 (copy), u12 (ref), u57 (copy), workspace_CurrentCamera (copy), RunService (copy)
    u54(p185 >= 2 and (p185 <= 6 and 0.8 or (p185 <= 10 and 0.75 or (p185 <= 20 and 0.65 or (p185 <= 30 and 0.5 or 0.3)))) or nil);

    if p187 then
        if not (u12 and u12.Parent) then
            return;
        end;

        local v188 = u12.BloodMarker:Clone();
        v188.Parent = u12;

        if p186 == "Fire" then
            v188.Img.ImageColor3 = Color3.fromRGB(255, 141, 48);
        end;

        v188.Visible = true;
        u57(v188, true);
        local v189 = tick();
        local v190 = true;

        while v190 or tick() - v189 <= 0.8 do
            local CFrame2 = workspace_CurrentCamera.CFrame;
            local LookVector = CFrame2.LookVector;
            local CFrame_new_ret = CFrame.new(CFrame2.Position, CFrame2.Position + Vector3.new(LookVector.X, 0, LookVector.Z));
            local LookVector2 = CFrame_new_ret.LookVector;
            local Unit = (CFrame_new_ret.Position - p187).Unit;
            local v191 = LookVector2:Dot(Unit);
            local math_acos_ret = math.acos(v191);
            local v192 = -math.deg(math_acos_ret);
            local Y = LookVector2:Cross(Unit).Y;
            v188.Rotation = v192 * math.sign(Y) + 180;

            if v190 and tick() - v189 >= 0.5 then
                u57(v188, false);
                v190 = false;
            end;

            RunService.RenderStepped:Wait();
        end;

        v188:Destroy();
    end;
end);
local CollectionService = game:GetService("CollectionService");
local u193 = { "LeftWheel", "RightWheel", "FrontWheel" };
local RaycastParams_new_ret = RaycastParams.new();
RaycastParams_new_ret.FilterType = Enum.RaycastFilterType.Exclude;
RaycastParams_new_ret.RespectCanCollide = true;

local function cockpitConfig(u194: userdata) -- Line: 1211
    local function degrees(p195: string, p196: number) -- Line: 1212
        -- upvalues: u194 (copy)
        local Attribute = u194:GetAttribute(p195);

        if type(Attribute) == "number" then
            return math.rad(Attribute);
        end;

        return p196;
    end;

    local Attribute = u194:GetAttribute("CockpitCmdRate");
    local Attribute2 = u194:GetAttribute("CockpitStickPivot");
    local Attribute3 = u194:GetAttribute("CockpitRightGrip");
    local v197;

    if u194:GetAttribute("CockpitArms") == "Right" then
        v197 = {
            {
                side = "Right",
                pole = Vector3.new(1.6, 1, 0.3),
                grip = typeof(Attribute3) ~= "Vector3" and Vector3.new(0.06, 1.2, 0.06) or Attribute3
            }
        };
        local Attribute4 = u194:GetAttribute("CockpitLeftGrip");

        if typeof(Attribute4) == "Vector3" then
            table.insert(v197, {
                side = "Left",
                on = "Collective",
                pole = Vector3.new(-1.6, 0.6, 0.4),
                grip = Attribute4
            });
        end;
    else
        v197 = nil;
    end;

    local v198;

    if u194:GetAttribute("PassengerArms") == "Lap" then
        local Attribute4 = u194:GetAttribute("PassengerHand");
        local v199 = typeof(Attribute4) ~= "Vector3" and Vector3.new(0.38, 1.25, -0.9) or Attribute4;
        v198 = {
            {
                side = "Right",
                on = "Seat",
                pole = Vector3.new(1.2, -0.6, 0.15),
                grip = v199
            },
            {
                side = "Left",
                on = "Seat",
                pole = Vector3.new(-1.2, -0.6, 0.15),
                grip = v199 * Vector3.new(-1, 1, 1)
            }
        };
    else
        v198 = nil;
    end;

    local v200 = {};
    local v201;

    if typeof(Attribute) == "Vector3" then
        local math_rad_ret = math.rad(Attribute.X);
        local math_rad_ret2 = math.rad(Attribute.Y);
        local math_rad_ret3 = math.rad(Attribute.Z);
        v201 = Vector3.new(math_rad_ret, math_rad_ret2, math_rad_ret3);
    else
        v201 = Vector3.new(0.7853982, 0.6981317, 1.0471976);
    end;

    v200.cmdRate = v201;
    v200.stickPivot = typeof(Attribute2) ~= "Vector3" and Vector3.new(0, -1.3, -0.09) or Attribute2;
    local Attribute4 = u194:GetAttribute("CockpitStickBack");
    v200.stickBack = type(Attribute4) ~= "number" and 0.17453292519943295 or math.rad(Attribute4);
    local Attribute5 = u194:GetAttribute("CockpitStickForward");
    v200.stickForward = type(Attribute5) ~= "number" and 0.4886921905584123 or math.rad(Attribute5);
    local Attribute6 = u194:GetAttribute("CockpitStickRoll");
    v200.stickRoll = type(Attribute6) ~= "number" and 0.24434609527920614 or math.rad(Attribute6);
    v200.minimal = u194:GetAttribute("CockpitMinimal") == true;
    v200.armDefs = v197;
    v200.passengerArms = v198;
    local Attribute7 = u194:GetAttribute("CockpitLean");
    v200.lean = type(Attribute7) ~= "number" and 0 or math.rad(Attribute7);
    local Attribute8 = u194:GetAttribute("CockpitHeadDown");
    v200.headDown = type(Attribute8) ~= "number" and 0 or math.rad(Attribute8);
    local Attribute9 = u194:GetAttribute("CockpitMaxLean");
    v200.maxLean = type(Attribute9) ~= "number" and 0.5061454830783556 or math.rad(Attribute9);
    local v202;

    if type(u194:GetAttribute("CockpitHip")) == "number" then
        local Attribute10 = u194:GetAttribute("CockpitHip");
        v202 = type(Attribute10) ~= "number" and 0 or math.rad(Attribute10);
    else
        v202 = nil;
    end;

    v200.hip = v202;
    local Attribute10 = u194:GetAttribute("CockpitKnee");
    v200.knee = type(Attribute10) ~= "number" and 0 or math.rad(Attribute10);

    return v200;
end;

local u203 = setmetatable({}, {
    __mode = "k"
});
local u204 = {};
local u205 = nil;

local function springStep(p206: any, p207: any, p208: any, p209: number, p210: number) -- Line: 1259
    local v211 = p206 - p208;
    local math_exp_ret = math.exp(-p209 * p210);
    local v212 = (p207 + v211 * p209) * p210;

    return p208 + (v211 + v212) * math_exp_ret, (p207 - v212 * p209) * math_exp_ret;
end;

local function makeJoint(p213: userdata, p214, p215: userdata?, p216: vector) -- Line: 1267
    if not p215 then
        return nil;
    end;

    local v217 = p213:FindFirstChild(p215.Name);

    if not (v217 and (v217:IsA("Motor6D") and v217.Part1 == p215)) then
        return nil;
    end;

    local v218 = p214:ToObjectSpace(p213.CFrame);
    local v219 = v218 * v217.C0 * v217.C1:Inverse();
    local v220 = v218:Inverse() * CFrame.new(v219 * p216);

    return {
        motor = v217,
        c0 = v217.C0,
        pivotInMain = v220
    };
end;

local function poseJoint(p221: any, p222) -- Line: 1277
    if not (p221 and p221.motor.Parent) then
        return;
    end;

    p221.motor.Transform = p221.c0:Inverse() * p221.pivotInMain * p222 * p221.pivotInMain:Inverse() * p221.c0;
end;

local function pedalRot(p223: number) -- Line: 1282
    return CFrame.Angles(-(p223 >= 0 and 0.5235987755982988 or 0.3490658503988659) * p223, 0, 0);
end;

local function resetControls(p224) -- Line: 1286
    for _, v in { p224.stick, p224.leftPedal, p224.rightPedal } do
        if v and v.motor.Parent then
            v.motor.Transform = CFrame.identity;
        end;
    end;

    for _, v in p224.linked do
        if v.joint.motor.Parent then
            v.joint.motor.Transform = CFrame.identity;
        end;
    end;

    p224.stickPos = Vector3.new(0, 0, 0);
    p224.stickVel = Vector3.new(0, 0, 0);
    p224.pedalPos = 0;
    p224.pedalVel = 0;
    p224.collectivePos = 0;
    p224.collectiveVel = 0;
    p224.barrelRate = 0;
    p224.barrelAngle = 0;
    p224.posed = false;
end;

local u225 = { {
        side = "Right",
        grip = Vector3.new(0.06, 1.2, 0.06),
        pole = Vector3.new(1.6, 1, 0.3)
    }, {
        side = "Left",
        grip = Vector3.new(-0.06, 0.92, 0.06),
        pole = Vector3.new(-1.6, 1, 0.3)
    } };

local function asJoint(u226: userdata?) -- Line: 1321
    if not u226 then
        return nil;
    end;

    if u226:IsA("Motor6D") then
        return u226;
    end;

    if not u226:IsA("AnimationConstraint") then
        return nil;
    end;

    local Attachment0 = u226.Attachment0;
    local Attachment1 = u226.Attachment1;

    if Attachment0 and (Attachment1 and (Attachment0.Parent and Attachment1.Parent)) then
        return setmetatable({
            C0 = Attachment0.CFrame,
            C1 = Attachment1.CFrame,
            Part0 = Attachment0.Parent,
            Part1 = Attachment1.Parent
        }, {
            __index = function(p227, p228) -- Line: 1328, Name: __index
                -- upvalues: u226 (copy)
                return u226[p228];
            end,

            __newindex = function(p229, p230, p231) -- Line: 1329, Name: __newindex
                -- upvalues: u226 (copy)
                u226[p230] = p231;
            end
        });
    end;

    return nil;
end;

local function jointsBetween(p232: userdata?, p233: string) -- Line: 1334
    -- upvalues: asJoint (copy)
    local v234 = {};

    if not p232 then
        return v234;
    end;

    for _, child in p232:GetChildren() do
        local v235 = asJoint(child);

        if v235 and (v235.Part1 == p232 and (v235.Part0 and v235.Part0.Name == p233)) then
            table.insert(v234, v235);
        end;
    end;

    return v234;
end;

local function jointsStale(p236: any, p237: userdata?) -- Line: 1349
    if not p237 then
        return true;
    end;

    for _, v in p236 do
        local Part1 = v.Part1;

        if not (v.Parent and (Part1 and (Part1.Parent == p237 and p237:FindFirstChild(Part1.Name) == Part1))) then
            return true;
        end;

        if typeof(v) == "Instance" and v.Parent:FindFirstChild(v.Name) ~= v then
            return true;
        end;
    end;

    return false;
end;

local function clearPilotIK(p238: any, p239: string?) -- Line: 1359
    local v240 = p239 or "pilotIK";
    local v241 = p238[v240];

    if not v241 then
        return;
    end;

    p238[v240] = nil;

    for _, v in v241.motors do
        if v.Parent then
            v.Transform = CFrame.identity;
        end;
    end;
end;

local function setupPilotIK(p242: any, p243: userdata, p244: string?, p245: any, p246: userdata?) -- Line: 1373
    -- upvalues: u225 (copy), asJoint (copy), jointsBetween (copy)
    local v247 = p244 or "pilotIK";
    local v248 = p242[v247];

    if v248 then
        p242[v247] = nil;

        for _, v in v248.motors do
            if v.Parent then
                v.Transform = CFrame.identity;
            end;
        end;
    end;

    local Parent = p243.Parent;

    if not Parent then
        return;
    end;

    local v249 = p245 or (p242.cfg and p242.cfg.armDefs or u225);
    local v250 = {};
    local v251 = {};

    for _, v in v249 do
        local v252 = Parent:FindFirstChild(v.side .. "UpperArm");
        local v253 = Parent:FindFirstChild(v.side .. "LowerArm");
        local v254 = Parent:FindFirstChild(v.side .. "Hand");

        if v252 then
            v252 = v252:FindFirstChild(v.side .. "Shoulder");
        end;

        local v255 = asJoint(v252);

        if v253 then
            v253 = v253:FindFirstChild(v.side .. "Elbow");
        end;

        local v256 = asJoint(v253);

        if v254 then
            v254 = v254:FindFirstChild(v.side .. "Wrist");
        end;

        local v257 = asJoint(v254);

        if v255 and (v256 and v257) then
            local v258 = v256.C0.Position - v255.C1.Position;
            local v259 = (v257.C0 * v257.C1:Inverse()).Position - v256.C1.Position;
            table.insert(v250, {
                def = v,
                shoulder = v255,
                elbow = v256,
                wrist = v257,
                upperAxis = v258,
                lowerAxis = v259,
                reach = (v258.Magnitude + v259.Magnitude) * 0.98
            });
            table.insert(v251, v255);
            table.insert(v251, v256);
            table.insert(v251, v257);
        end;
    end;

    local v260 = jointsBetween(Parent:FindFirstChild("UpperTorso"), "LowerTorso");
    local v261 = jointsBetween(Parent:FindFirstChild("Head"), "UpperTorso");
    local v262 = v260[1];

    for _, v in v260 do
        if v.Name == "NewWaist" then
            v262 = v;
        end;
    end;

    if not v262 or #v250 ~= #v249 then
        return;
    end;

    for _, v in v260 do
        table.insert(v251, v);
    end;

    for _, v in v261 do
        table.insert(v251, v);
    end;

    local v263 = {};

    for _, v in { "Right", "Left" } do
        local v264 = Parent:FindFirstChild(v .. "UpperLeg");
        local v265 = Parent:FindFirstChild(v .. "LowerLeg");

        if v264 then
            v264 = v264:FindFirstChild(v .. "Hip");
        end;

        local v266 = asJoint(v264);

        if v265 then
            v265 = v265:FindFirstChild(v .. "Knee");
        end;

        local v267 = asJoint(v265);

        if v266 and v267 then
            table.insert(v263, {
                hip = v266,
                knee = v267
            });
            table.insert(v251, v266);
            table.insert(v251, v267);
        end;
    end;

    p242[p244 or "pilotIK"] = {
        lean = 0,
        leanVel = 0,
        humanoid = p243,
        seat = p246 or p242.seat,
        arms = v250,
        legs = v263,
        motors = v251,
        waist = v262,
        waists = v260,
        necks = v261
    };
end;

local function axisFrame(p268: vector, p269: vector) -- Line: 1423
    local Unit = p268.Unit;
    local v270 = -(p269 - Unit * p269:Dot(Unit)).Unit;

    return CFrame.fromMatrix(Vector3.new(0, 0, 0), Unit:Cross(v270), Unit, v270);
end;

local function limbFrame(p271: vector, p272: vector, p273: vector, p274: vector, p275: vector) -- Line: 1428
    local Unit = p272.Unit;
    local v276 = -(p273 - Unit * p273:Dot(Unit)).Unit;
    local CFrame_fromMatrix_ret = CFrame.fromMatrix(Vector3.new(0, 0, 0), Unit:Cross(v276), Unit, v276);
    local Unit2 = p271.Unit;
    local v277 = -(Vector3.new(-0, -0, -1) - Unit2 * (Vector3.new(-0, -0, -1)):Dot(Unit2)).Unit;
    local v278 = CFrame_fromMatrix_ret * CFrame.fromMatrix(Vector3.new(0, 0, 0), Unit2:Cross(v277), Unit2, v277):Inverse();

    return v278 + (p275 - v278 * p274);
end;

local function stepPilotIK(p279: any, p280: number, p281: string?) -- Line: 1433
    local v282 = p279[p281 or "pilotIK"];

    if not v282 then
        return;
    end;

    local waist = v282.waist;
    local Part0 = waist.Part0;

    if not (Part0 and (waist.Parent and v282.seat.Parent)) then
        return;
    end;

    local u283 = nil;
    local u284 = nil;
    local v285 = p279.stick and p279.stick.motor;

    if v285 and v285.Part0 then
        u283 = v285.Part0.CFrame * v285.C0 * v285.Transform * v285.C1:Inverse();
    end;

    for _, v in p279.linked or {} do
        local motor = v.joint.motor;

        if v.kind == "Collective" and (motor.Parent and motor.Part0) then
            u284 = motor.Part0.CFrame * motor.C0 * motor.Transform * motor.C1:Inverse();
            break;
        end;
    end;

    local CFrame2 = v282.seat.CFrame;

    local function targetOf(p286) -- Line: 1453
        -- upvalues: CFrame2 (copy), u284 (ref), u283 (ref)
        if p286.on == "Seat" then
            return CFrame2 * p286.grip;
        end;

        if p286.on == "Collective" then
            return u284 and u284 * p286.grip;
        end;

        return u283 and u283 * p286.grip;
    end;

    local cfg = p279.cfg;
    local v287 = cfg and (cfg.lean or 0) or 0;
    local v288 = cfg and (cfg.headDown or 0) or 0;
    local math_max_ret = math.max(cfg and (cfg.maxLean or 0.5061454830783556) or 0.5061454830783556, v287);

    local function torsoAt(p289: number) -- Line: 1462
        -- upvalues: Part0 (copy), waist (copy)
        return Part0.CFrame * waist.C0 * CFrame.Angles(-p289, 0, 0) * waist.C1:Inverse();
    end;

    local v290 = Part0.CFrame * waist.C0 * CFrame.Angles(-0, 0, 0) * waist.C1:Inverse();

    for _, v in v282.arms do
        local def = v.def;
        local v291;

        if def.on == "Seat" then
            v291 = CFrame2 * def.grip;
        elseif def.on == "Collective" then
            v291 = u284 and u284 * def.grip;
        else
            v291 = u283 and u283 * def.grip;
        end;

        if v291 then
            local v292 = v291 - (v290 * v.shoulder.C0).Position;
            local v293 = v292.Magnitude - v.reach;

            if v293 > 0 then
                local Y = (v.shoulder.C0.Position - waist.C1.Position).Y;
                local v294 = v292.Unit:Dot(v290.LookVector);
                local v295 = v293 / (Y * math.max(v294, 0.3));
                local math_sin_ret = math.sin(math_max_ret);
                local math_clamp_ret = math.clamp(v295, 0, math_sin_ret);
                local math_asin_ret = math.asin(math_clamp_ret);
                v287 = math.max(v287, math_asin_ret);
            end;
        end;
    end;

    local leanVel = v282.leanVel;
    local v296 = v282.lean - v287;
    local math_exp_ret = math.exp(p280 * -6);
    local v297 = (leanVel + v296 * 6) * p280;
    v282.lean = v287 + (v296 + v297) * math_exp_ret;
    v282.leanVel = (leanVel - v297 * 6) * math_exp_ret;
    local math_clamp_ret = math.clamp(v282.lean, 0, math_max_ret);
    local v298 = Part0.CFrame * waist.C0 * CFrame.Angles(-math_clamp_ret, 0, 0) * waist.C1:Inverse();

    for _, v in v282.waists do
        if v.Parent then
            v.Transform = CFrame.Angles(-math_clamp_ret, 0, 0);
        end;
    end;

    for _, v in v282.necks do
        if v.Parent then
            v.Transform = CFrame.Angles(math_clamp_ret - v288, 0, 0);
        end;
    end;

    if cfg and cfg.hip then
        for _, v in v282.legs do
            if v.hip.Parent then
                v.hip.Transform = CFrame.Angles(cfg.hip, 0, 0);
            end;

            if v.knee.Parent then
                v.knee.Transform = CFrame.Angles(-cfg.knee, 0, 0);
            end;
        end;
    end;

    for _, v in v282.arms do
        local shoulder = v.shoulder;
        local elbow = v.elbow;

        if shoulder.Parent and (elbow.Parent and v.wrist.Parent) then
            local def = v.def;
            local v299;

            if def.on == "Seat" then
                v299 = CFrame2 * def.grip;
            elseif def.on == "Collective" then
                v299 = u284 and u284 * def.grip;
            else
                v299 = u283 and u283 * def.grip;
            end;

            if v299 then
                local Magnitude = v.upperAxis.Magnitude;
                local Magnitude2 = v.lowerAxis.Magnitude;
                local Position = (v298 * shoulder.C0).Position;
                local v300 = (v299 - Position).Magnitude - v.reach;

                if v300 > 0 then
                    Position = Position + (v299 - Position).Unit * math.min(v300, 0.25);
                end;

                local v301 = v299 - Position;
                local math_clamp_ret2 = math.clamp(v301.Magnitude, 0.05, v.reach);
                local Unit = v301.Unit;
                local math_clamp_ret3 = math.clamp((Magnitude * Magnitude + math_clamp_ret2 * math_clamp_ret2 - Magnitude2 * Magnitude2) / (2 * Magnitude * math_clamp_ret2), -1, 1);
                local v302 = CFrame2 * v.def.pole - Position;
                local v303 = v302 - Unit * v302:Dot(Unit);
                local v304;

                if v303.Magnitude > 0.001 then
                    v304 = v303.Unit;
                else
                    v304 = -v298.LookVector;
                end;

                local v305 = Position + Unit * (Magnitude * math_clamp_ret3) + v304 * (Magnitude * math.sqrt(1 - math_clamp_ret3 * math_clamp_ret3));
                local v306 = Position + Unit * math_clamp_ret2 - v305;
                local v307 = v305 - Position;
                local v308;

                if (v306 - v307.Unit * v306:Dot(v307.Unit)).Magnitude > 0.001 then
                    v308 = v306;
                else
                    v308 = -v304;
                end;

                local upperAxis = v.upperAxis;
                local Position2 = shoulder.C1.Position;
                local Unit2 = v307.Unit;
                local v309 = -(v308 - Unit2 * v308:Dot(Unit2)).Unit;
                local CFrame_fromMatrix_ret = CFrame.fromMatrix(Vector3.new(0, 0, 0), Unit2:Cross(v309), Unit2, v309);
                local Unit3 = upperAxis.Unit;
                local v310 = -(Vector3.new(-0, -0, -1) - Unit3 * (Vector3.new(-0, -0, -1)):Dot(Unit3)).Unit;
                local v311 = CFrame_fromMatrix_ret * CFrame.fromMatrix(Vector3.new(0, 0, 0), Unit3:Cross(v310), Unit3, v310):Inverse();
                local v312 = v311 + (Position - v311 * Position2);
                local v313;

                if (v307 - v306.Unit * v307:Dot(v306.Unit)).Magnitude > 0.001 then
                    v313 = -v307;
                else
                    v313 = -v312.ZVector;
                end;

                local lowerAxis = v.lowerAxis;
                local Position3 = elbow.C1.Position;
                local Unit4 = v306.Unit;
                local v314 = -(v313 - Unit4 * v313:Dot(Unit4)).Unit;
                local CFrame_fromMatrix_ret2 = CFrame.fromMatrix(Vector3.new(0, 0, 0), Unit4:Cross(v314), Unit4, v314);
                local Unit5 = lowerAxis.Unit;
                local v315 = -(Vector3.new(-0, -0, -1) - Unit5 * (Vector3.new(-0, -0, -1)):Dot(Unit5)).Unit;
                local v316 = CFrame_fromMatrix_ret2 * CFrame.fromMatrix(Vector3.new(0, 0, 0), Unit5:Cross(v315), Unit5, v315):Inverse();
                shoulder.Transform = shoulder.C0:Inverse() * v298:Inverse() * v312 * shoulder.C1;
                elbow.Transform = elbow.C0:Inverse() * v312:Inverse() * (v316 + (v305 - v316 * Position3)) * elbow.C1;
                v.wrist.Transform = CFrame.identity;
            end;
        end;
    end;
end;

local function isIntact(p317) -- Line: 1529
    if not p317.engine.Parent then
        return false;
    end;

    for _, v in { p317.stick, p317.leftPedal, p317.rightPedal } do
        if v and not v.motor.Parent then
            return false;
        end;
    end;

    for _, v in p317.linked do
        if not v.joint.motor.Parent then
            return false;
        end;
    end;

    for _, v in p317.wheels do
        if not (v.joint.motor.Parent and v.part.Parent) then
            return false;
        end;
    end;

    return p317.needle == nil and true or p317.needle.Parent ~= nil;
end;

local function stepWheels(p318: any, p319: userdata, p320: number) -- Line: 1543
    local wheels = p318.wheels;

    if #wheels < 3 then
        return;
    end;

    local v321 = wheels[3];

    if not (wheels[1].grounded or (wheels[2].grounded or (v321.grounded or (wheels[1].rate ~= 0 or (wheels[2].rate ~= 0 or (v321.rate ~= 0 or (p318.steer ~= 0 or p318.steerVel ~= 0))))))) then
        return;
    end;

    local v322 = p319.AssemblyLinearVelocity:Dot(p319.CFrame.LookVector);
    local v323;

    if v321.grounded and math.abs(v322) > 1 then
        local math_atan_ret = math.atan(-p319.AssemblyAngularVelocity.Y * p318.wheelbase / v322);
        v323 = math.clamp(math_atan_ret, -0.5235987755982988, 0.5235987755982988);
    else
        v323 = 0;
    end;

    if p318.steer ~= v323 or p318.steerVel ~= 0 then
        local steerVel = p318.steerVel;
        local v324 = p318.steer - v323;
        local math_exp_ret = math.exp(p320 * -12);
        local v325 = (steerVel + v324 * 12) * p320;
        p318.steer = v323 + (v324 + v325) * math_exp_ret;
        p318.steerVel = (steerVel - v325 * 12) * math_exp_ret;

        if math.abs(p318.steer - v323) < 0.0001 and math.abs(p318.steerVel) < 0.0001 then
            p318.steer = v323;
            p318.steerVel = 0;
        end;
    end;

    for _, v in wheels do
        if v.grounded then
            v.rate = -v322 / v.radius;
        elseif v.rate ~= 0 then
            v.rate = math.abs(v.rate) < 0.05 and 0 or v.rate * math.exp(-p320 * 0.8);
        end;

        v.angle = (v.angle + v.rate * p320) % 6.283185307179586;
        local v326;

        if v == v321 then
            v326 = CFrame.Angles(0, -p318.steer, 0) * CFrame.Angles(v.angle, 0, 0);
        else
            v326 = CFrame.Angles(v.angle, 0, 0);
        end;

        if v326 ~= v.posed then
            v.posed = v326;
            local joint = v.joint;

            if joint then
                if joint.motor.Parent then
                    joint.motor.Transform = joint.c0:Inverse() * joint.pivotInMain * v326 * joint.pivotInMain:Inverse() * joint.c0;
                end;
            end;
        end;
    end;
end;

local function benchSeatsOf(p327: userdata) -- Line: 1576
    local v328 = {};

    for _, child in p327:GetChildren() do
        if child:IsA("Seat") and child:GetAttribute("BenchPose") == true then
            table.insert(v328, {
                humanoid = nil,
                joints = nil,
                seat = child
            });
        end;
    end;

    return v328;
end;

local function getState(p329: userdata, p330: userdata) -- Line: 1587
    -- upvalues: u203 (copy), isIntact (copy), cockpitConfig (copy), makeJoint (copy), u193 (copy), benchSeatsOf (copy)
    local v331 = u203[p329];

    if v331 and (v331.engine == p330 and isIntact(v331)) then
        return v331;
    end;

    if v331 then
        local v332 = nil or "pilotIK";
        local v333 = v331[v332];

        if v333 then
            v331[v332] = nil;

            for _, v in v333.motors do
                if v.Parent then
                    v.Transform = CFrame.identity;
                end;
            end;
        end;

        local v334 = "passengerIK" or "pilotIK";
        local v335 = v331[v334];

        if v335 then
            v331[v334] = nil;

            for _, v in v335.motors do
                if v.Parent then
                    v.Transform = CFrame.identity;
                end;
            end;
        end;
    end;

    u203[p329] = nil;
    local Main = p329:FindFirstChild("Main");
    local Body = p329:FindFirstChild("Body");
    local VehicleSeat = p329:FindFirstChild("VehicleSeat");
    local v336;

    if Body then
        v336 = Body:FindFirstChild("FuelMeter");
    else
        v336 = Body;
    end;

    if v336 then
        v336 = v336:FindFirstChild("FuelIndicator");
    end;

    local v337 = cockpitConfig(p329);

    if v336 and not v336:IsA("Motor6D") then
        v336 = nil;
    end;

    if not (Main and (Body and (VehicleSeat and (v336 or v337.minimal)))) then
        return nil;
    end;

    local CFrame2 = p330.CFrame;
    local v338 = makeJoint(Main, CFrame2, Body:FindFirstChild("SteerStick"), v337.stickPivot);
    local v339 = makeJoint(Main, CFrame2, Body:FindFirstChild("LeftHandle"), Vector3.new(0, -0.455, 0.12));
    local v340 = makeJoint(Main, CFrame2, Body:FindFirstChild("RightHandle"), Vector3.new(0, -0.455, 0.12));

    if not (v338 and (v339 and v340 or v337.minimal)) then
        return nil;
    end;

    local v341 = {};

    for _, child in Body:GetChildren() do
        local Attribute = child:GetAttribute("CockpitControl");
        local Attribute2 = child:GetAttribute("CockpitPivot");

        if child:IsA("BasePart") and (type(Attribute) == "string" and typeof(Attribute2) == "Vector3") then
            local v342 = makeJoint(Main, CFrame2, child, Attribute2);

            if not v342 then
                return nil;
            end;

            local v343;

            if Attribute == "Barrels" then
                v343 = (CFrame2:ToObjectSpace(Main.CFrame) * v342.motor.C0 * v342.motor.C1:Inverse() * child.PivotOffset).ZVector;
            else
                v343 = nil;
            end;

            local v344 = {
                kind = Attribute,
                joint = v342,
                axis = v343,
                deg = child:GetAttribute("CockpitDeg") or 0,
                up = child:GetAttribute("CockpitUp") or 0,
                down = child:GetAttribute("CockpitDown") or 0
            };
            table.insert(v341, v344);
        end;
    end;

    local Gear = p329:FindFirstChild("Gear");
    local v345 = {};

    for _, v in u193 do
        local v346;

        if Gear then
            v346 = Gear:FindFirstChild(v);
        else
            v346 = Gear;
        end;

        local v347 = v346 and v346:IsA("BasePart") and makeJoint(Main, CFrame2, v346, Vector3.new(0, 0, 0));

        if v347 then
            local v348 = {
                angle = 0,
                rate = 0,
                grounded = false,
                posed = nil,
                joint = v347,
                part = v346,
                radius = math.max(v346.Size.Y, v346.Size.Z) / 2
            };
            table.insert(v345, v348);
        elseif not v337.minimal then
            return nil;
        end;
    end;

    local function zOf(p349: userdata) -- Line: 1632
        -- upvalues: CFrame2 (copy)
        return CFrame2:PointToObjectSpace(p349.Position).Z;
    end;

    local v350;

    if #v345 == 3 then
        local v351 = CFrame2:PointToObjectSpace(v345[3].part.Position).Z - (CFrame2:PointToObjectSpace(v345[1].part.Position).Z + CFrame2:PointToObjectSpace(v345[2].part.Position).Z) / 2;
        local math_abs_ret = math.abs(v351);
        v350 = math.max(1, math_abs_ret);
    else
        v350 = 8;
    end;

    local v352;

    if v336 then
        v352 = v336.C0;
    else
        v352 = v336;
    end;

    local v353 = {
        needleAngle = nil,
        stickPos = Vector3.new(0, 0, 0),
        stickVel = Vector3.new(0, 0, 0),
        pedalPos = 0,
        pedalVel = 0,
        posed = false,
        collectivePos = 0,
        collectiveVel = 0,
        barrelRate = 0,
        barrelAngle = 0,
        steer = 0,
        steerVel = 0,
        engine = p330,
        seat = VehicleSeat,
        passengerSeat = p329:FindFirstChild("PassengerSeat1"),
        stick = v338,
        leftPedal = v339,
        rightPedal = v340,
        needle = v336,
        needleRest = v352
    };
    local v354;

    if v352 then
        v354 = v352 * Vector3.new(0, -0.0555, 0.0193);
    else
        v354 = v352;
    end;

    v353.needlePivot = v354;

    if v352 then
        v352 = v352:VectorToWorldSpace((Vector3.new(1, 0, 0)):Cross(Vector3.new(0, 0.1385, -0.0418)).Unit);
    end;

    v353.needleAxis = v352;
    v353.cfg = v337;
    v353.linked = v341;
    v353.wheels = v345;
    v353.wheelbase = v350;
    v353.benchSeats = benchSeatsOf(p329);
    u203[p329] = v353;

    return v353;
end;

local function releaseBench(p355) -- Line: 1655
    for _, v in p355.joints and (p355.joints.all or {}) or {} do
        if v.Parent then
            v.Transform = CFrame.identity;
        end;
    end;

    p355.joints = nil;
    p355.humanoid = nil;
end;

local function benchJoints(p356: userdata) -- Line: 1663
    -- upvalues: jointsBetween (copy), asJoint (copy)
    local v357 = {
        legs = {},
        arms = {},
        all = {},
        waists = jointsBetween(p356:FindFirstChild("UpperTorso"), "LowerTorso"),
        necks = jointsBetween(p356:FindFirstChild("Head"), "UpperTorso")
    };

    for _, v in { "Right", "Left" } do
        local v358 = p356:FindFirstChild(v .. "UpperLeg");
        local v359 = p356:FindFirstChild(v .. "LowerLeg");

        if v358 then
            v358 = v358:FindFirstChild(v .. "Hip");
        end;

        local v360 = asJoint(v358);

        if v359 then
            v359 = v359:FindFirstChild(v .. "Knee");
        end;

        local v361 = asJoint(v359);

        if v360 and v361 then
            table.insert(v357.legs, {
                hip = v360,
                knee = v361
            });
        end;

        local v362 = p356:FindFirstChild(v .. "UpperArm");
        local v363 = p356:FindFirstChild(v .. "LowerArm");

        if v362 then
            v362 = v362:FindFirstChild(v .. "Shoulder");
        end;

        local v364 = asJoint(v362);

        if v363 then
            v363 = v363:FindFirstChild(v .. "Elbow");
        end;

        local v365 = asJoint(v363);

        if v364 and v365 then
            table.insert(v357.arms, {
                shoulder = v364,
                elbow = v365
            });
        end;
    end;

    for _, v in { v357.waists, v357.necks } do
        for _, v2 in v do
            table.insert(v357.all, v2);
        end;
    end;

    for _, v in v357.legs do
        table.insert(v357.all, v.hip);
        table.insert(v357.all, v.knee);
    end;

    for _, v in v357.arms do
        table.insert(v357.all, v.shoulder);
        table.insert(v357.all, v.elbow);
    end;

    return v357;
end;

local function stepBench(p366) -- Line: 1694
    -- upvalues: jointsStale (copy), releaseBench (copy), benchJoints (copy)
    local seat = p366.seat;
    local v367 = seat.Parent and seat.Occupant;
    local os_clock_ret2 = os.clock();
    local v368;

    if p366.joints == nil or v367 == nil then
        v368 = false;
    else
        v368 = os_clock_ret2 - (p366.checkedAt or 0) >= 0.5;
    end;

    if v368 then
        p366.checkedAt = os_clock_ret2;
    end;

    if v367 ~= p366.humanoid or v368 and jointsStale(p366.joints.all, v367.Parent) then
        releaseBench(p366);

        if v367 and v367.Parent then
            p366.humanoid = v367;
            p366.joints = benchJoints(v367.Parent);
        end;
    end;

    local joints = p366.joints;

    if not joints then
        return;
    end;

    local function deg(p369: string, p370: number) -- Line: 1710
        -- upvalues: seat (copy)
        local Attribute = seat:GetAttribute(p369);

        if type(Attribute) ~= "number" then
            Attribute = p370;
        end;

        return math.rad(Attribute);
    end;

    local Attribute = seat:GetAttribute("BenchHip");
    local v371 = type(Attribute) ~= "number" and 88 or Attribute;
    local math_rad_ret = math.rad(v371);
    local Attribute2 = seat:GetAttribute("BenchKnee");
    local v372 = type(Attribute2) ~= "number" and 88 or Attribute2;
    local math_rad_ret2 = math.rad(v372);
    local Attribute3 = seat:GetAttribute("BenchLean");
    local v373 = type(Attribute3) ~= "number" and 6 or Attribute3;
    local math_rad_ret3 = math.rad(v373);
    local Attribute4 = seat:GetAttribute("BenchShoulder");
    local v374 = type(Attribute4) ~= "number" and 30 or Attribute4;
    local math_rad_ret4 = math.rad(v374);
    local Attribute5 = seat:GetAttribute("BenchElbow");
    local v375 = type(Attribute5) ~= "number" and 50 or Attribute5;
    local math_rad_ret5 = math.rad(v375);

    for _, v in joints.legs do
        if v.hip.Parent then
            v.hip.Transform = CFrame.Angles(math_rad_ret, 0, 0);
        end;

        if v.knee.Parent then
            v.knee.Transform = CFrame.Angles(-math_rad_ret2, 0, 0);
        end;
    end;

    for _, v in joints.waists do
        if v.Parent then
            v.Transform = CFrame.Angles(math_rad_ret3, 0, 0);
        end;
    end;

    for _, v in joints.necks do
        if v.Parent then
            v.Transform = CFrame.Angles(-math_rad_ret3, 0, 0);
        end;
    end;

    for _, v in joints.arms do
        if v.shoulder.Parent then
            v.shoulder.Transform = CFrame.Angles(math_rad_ret4, 0, 0);
        end;

        if v.elbow.Parent then
            v.elbow.Transform = CFrame.Angles(math_rad_ret5, 0, 0);
        end;
    end;
end;

local function stepCockpits(p376: number) -- Line: 1732
    -- upvalues: LocalPlayer (copy), u204 (copy), releaseBench (copy), stepPilotIK (copy), stepWheels (copy), resetControls (copy), u205 (ref)
    local Character = LocalPlayer.Character;

    if Character then
        Character = Character:FindFirstChildOfClass("Humanoid");
    end;

    for i, v in u204 do
        local engine = v.engine;

        if engine.Parent then
            local v377 = (0.5 - (i:GetAttribute("FuelLevel") or 0)) * 3.141592653589793;
            local needleAngle = v.needleAngle;

            if v.needle and needleAngle ~= v377 then
                if needleAngle ~= nil and math.abs(v377 - needleAngle) >= 0.001 then
                    v377 = needleAngle + (v377 - needleAngle) * math.min(1, p376 * 4);
                end;

                v.needleAngle = v377;
                local math_deg_ret = math.deg(v377);
                i:SetAttribute("CockpitNeedle", (math.round(math_deg_ret)));
                local needlePivot = v.needlePivot;
                v.needle.C0 = CFrame.new(needlePivot) * CFrame.fromAxisAngle(v.needleAxis, v377) * CFrame.new(-needlePivot) * v.needleRest;
            end;

            local v378 = i:GetAttribute("GunsFiring") == true and 30 or 0;
            local v379, v380;

            if v.barrelRate == v378 and v378 <= 0 then
                v379 = i;
                v380 = v;
            else
                v.barrelRate = v.barrelRate + (v378 - v.barrelRate) * math.min(1, p376 * (v378 > 0 and 6 or 1.5));

                if v378 == 0 and v.barrelRate < 0.05 then
                    v.barrelRate = 0;
                end;

                v.barrelAngle = (v.barrelAngle + v.barrelRate * p376) % 6.283185307179586;
                v379 = i;
                v380 = v;

                for _, v2 in v.linked do
                    if v2.kind == "Barrels" then
                        local joint = v2.joint;
                        local CFrame_fromAxisAngle_ret = CFrame.fromAxisAngle(v2.axis or Vector3.new(0, 0, 1), v380.barrelAngle);

                        if joint then
                            if joint.motor.Parent then
                                joint.motor.Transform = joint.c0:Inverse() * joint.pivotInMain * CFrame_fromAxisAngle_ret * joint.pivotInMain:Inverse() * joint.c0;
                            end;
                        end;
                    end;
                end;
            end;

            stepPilotIK(v380, p376, "passengerIK");
            local Occupant = v380.seat.Occupant;

            if Occupant == nil or Occupant ~= Character then
                stepWheels(v380, engine, p376);

                if Occupant ~= nil or v380.posed then
                    local v381, v382, v383;

                    if Occupant then
                        local AssemblyAngularVelocity = engine.AssemblyAngularVelocity;
                        local v384 = engine.CFrame:VectorToObjectSpace(AssemblyAngularVelocity);
                        local cmdRate = v380.cfg.cmdRate;
                        local math_clamp_ret = math.clamp(-v384.X / cmdRate.X, -1, 1);
                        local math_clamp_ret2 = math.clamp(-v384.Z / cmdRate.Z, -1, 1);
                        v381 = Vector3.new(math_clamp_ret, 0, math_clamp_ret2);
                        v382 = math.clamp(-AssemblyAngularVelocity.Y / cmdRate.Y, -1, 1);
                        v383 = math.clamp(engine.AssemblyLinearVelocity.Y / 15, -1, 1);
                        local Attribute = v379:GetAttribute("Controls");

                        if typeof(Attribute) == "Vector3" then
                            v381 = Vector3.new(Attribute.X, 0, Attribute.Z);
                            v382 = Attribute.Y;
                            v383 = v379:GetAttribute("ControlsCollective") or 0;
                        end;
                    else
                        v381 = Vector3.new(0, 0, 0);
                        v382 = 0;
                        v383 = 0;
                    end;

                    local stickVel = v380.stickVel;
                    local v385 = v380.stickPos - v381;
                    local math_exp_ret = math.exp(p376 * -8);
                    local v386 = (stickVel + v385 * 8) * p376;
                    v380.stickPos = v381 + (v385 + v386) * math_exp_ret;
                    v380.stickVel = (stickVel - v386 * 8) * math_exp_ret;
                    local pedalVel = v380.pedalVel;
                    local v387 = v380.pedalPos - v382;
                    local math_exp_ret2 = math.exp(p376 * -12);
                    local v388 = (pedalVel + v387 * 12) * p376;
                    v380.pedalPos = v382 + (v387 + v388) * math_exp_ret2;
                    v380.pedalVel = (pedalVel - v388 * 12) * math_exp_ret2;
                    local collectiveVel = v380.collectiveVel;
                    local v389 = v380.collectivePos - v383;
                    local math_exp_ret3 = math.exp(p376 * -6);
                    local v390 = (collectiveVel + v389 * 6) * p376;
                    v380.collectivePos = v383 + (v389 + v390) * math_exp_ret3;
                    v380.collectiveVel = (collectiveVel - v390 * 6) * math_exp_ret3;

                    if Occupant or (v380.stickPos.Magnitude >= 0.001 or (v380.stickVel.Magnitude >= 0.001 or (math.abs(v380.pedalPos) >= 0.001 or (math.abs(v380.pedalVel) >= 0.001 or (math.abs(v380.collectivePos) >= 0.001 or math.abs(v380.collectiveVel) >= 0.001))))) then
                        v380.posed = true;
                        local v391 = -v380.stickPos.X;
                        local cfg = v380.cfg;
                        local v392;

                        if v391 >= 0 then
                            v392 = cfg.stickBack;
                        else
                            v392 = cfg.stickForward;
                        end;

                        local v393 = v392 * v391;
                        local CFrame_Angles_ret = CFrame.Angles(v393, 0, -cfg.stickRoll * v380.stickPos.Z);
                        local stick = v380.stick;

                        if stick and stick.motor.Parent then
                            stick.motor.Transform = stick.c0:Inverse() * stick.pivotInMain * CFrame_Angles_ret * stick.pivotInMain:Inverse() * stick.c0;
                        end;

                        local leftPedal = v380.leftPedal;
                        local v394 = -v380.pedalPos;
                        local CFrame_Angles_ret2 = CFrame.Angles(-(v394 >= 0 and 0.5235987755982988 or 0.3490658503988659) * v394, 0, 0);

                        if leftPedal and leftPedal.motor.Parent then
                            leftPedal.motor.Transform = leftPedal.c0:Inverse() * leftPedal.pivotInMain * CFrame_Angles_ret2 * leftPedal.pivotInMain:Inverse() * leftPedal.c0;
                        end;

                        local rightPedal = v380.rightPedal;
                        local pedalPos = v380.pedalPos;
                        local CFrame_Angles_ret3 = CFrame.Angles(-(pedalPos >= 0 and 0.5235987755982988 or 0.3490658503988659) * pedalPos, 0, 0);

                        if rightPedal and rightPedal.motor.Parent then
                            rightPedal.motor.Transform = rightPedal.c0:Inverse() * rightPedal.pivotInMain * CFrame_Angles_ret3 * rightPedal.pivotInMain:Inverse() * rightPedal.c0;
                        end;

                        for _, v2 in v380.linked do
                            local v395;

                            if v2.kind == "Stick" then
                                v395 = CFrame_Angles_ret;
                            elseif v2.kind == "Pitch" then
                                v395 = CFrame.Angles(v393, 0, 0);
                            elseif v2.kind == "Pedals" then
                                v395 = CFrame.Angles(-math.rad(v2.deg) * v380.pedalPos, 0, 0);
                            elseif v2.kind == "Collective" then
                                local v396;

                                if v380.collectivePos >= 0 then
                                    v396 = v2.up;
                                else
                                    v396 = v2.down;
                                end;

                                v395 = CFrame.Angles(math.rad(v396) * v380.collectivePos, 0, 0);
                            else
                                v395 = nil;
                            end;

                            if v395 then
                                local joint = v2.joint;

                                if joint then
                                    if joint.motor.Parent then
                                        joint.motor.Transform = joint.c0:Inverse() * joint.pivotInMain * v395 * joint.pivotInMain:Inverse() * joint.c0;
                                    end;
                                end;
                            end;
                        end;

                        stepPilotIK(v380, p376);
                    else
                        resetControls(v380);
                    end;
                end;
            else
                v380.posed = false;

                for _, v2 in v380.wheels do
                    v2.posed = nil;
                end;
            end;
        else
            local v397 = nil or "pilotIK";
            local v398 = v[v397];
            local v399, v400;

            if v398 then
                v[v397] = nil;
                v399 = i;
                v400 = v;

                for _, v2 in v398.motors do
                    if v2.Parent then
                        v2.Transform = CFrame.identity;
                    end;
                end;
            else
                v399 = i;
                v400 = v;
            end;

            local v401 = "passengerIK" or "pilotIK";
            local v402 = v400[v401];

            if v402 then
                v400[v401] = nil;

                for _, v2 in v402.motors do
                    if v2.Parent then
                        v2.Transform = CFrame.identity;
                    end;
                end;
            end;

            for _, v2 in v400.benchSeats do
                releaseBench(v2);
            end;

            u204[v399] = nil;
        end;
    end;

    if next(u204) == nil and u205 then
        u205:Disconnect();
        u205 = nil;
    end;
end;

local function scanCockpits() -- Line: 1836
    -- upvalues: u204 (copy), isIntact (copy), resetControls (copy), CollectionService (copy), getState (copy), LocalPlayer (copy), jointsStale (copy), setupPilotIK (copy), stepBench (copy), RaycastParams_new_ret (copy), u205 (ref), RunService (copy), stepCockpits (copy)
    local workspace_CurrentCamera2 = workspace.CurrentCamera;

    if not workspace_CurrentCamera2 then
        return;
    end;

    local Position = workspace_CurrentCamera2.CFrame.Position;

    for i, v in u204 do
        local Engine = i:FindFirstChild("Engine");

        if not (Engine and (Engine == v.engine and (Engine.Position - Position).Magnitude <= 150)) then
            if v.posed and isIntact(v) then
                resetControls(v);
            end;

            local v403 = nil or "pilotIK";
            local v404 = v[v403];
            local v405, v406;

            if v404 then
                v[v403] = nil;
                v405 = i;
                v406 = v;

                for _, v2 in v404.motors do
                    if v2.Parent then
                        v2.Transform = CFrame.identity;
                    end;
                end;
            else
                v405 = i;
                v406 = v;
            end;

            local v407 = "passengerIK" or "pilotIK";
            local v408 = v406[v407];

            if v408 then
                v406[v407] = nil;

                for _, v2 in v408.motors do
                    if v2.Parent then
                        v2.Transform = CFrame.identity;
                    end;
                end;
            end;

            u204[v405] = nil;
        end;
    end;

    for _, v in CollectionService:GetTagged("Flycopter") do
        if not u204[v] and v:IsDescendantOf(workspace) then
            local Engine = v:FindFirstChild("Engine");

            if Engine and (Engine:IsA("BasePart") and (Engine.Position - Position).Magnitude <= 150) then
                local v409 = getState(v, Engine);
                v:SetAttribute("CockpitFound", v409 ~= nil);

                if v409 then
                    u204[v] = v409;
                end;
            end;
        end;
    end;

    local Character = LocalPlayer.Character;

    if Character then
        Character = Character:FindFirstChildOfClass("Humanoid");
    end;

    for i, v in u204 do
        local engine = v.engine;
        local Occupant = v.seat.Occupant;
        local v410 = v.pilotIK and v.pilotIK.humanoid;
        local v411, v412;

        if Occupant and (Occupant ~= Character and Occupant.Parent) then
            if v410 == Occupant and not jointsStale(v.pilotIK.motors, Occupant.Parent) then
                v411 = i;
                v412 = v;
            else
                setupPilotIK(v, Occupant);
                v411 = i;
                v412 = v;
            end;
        elseif v410 then
            local v413 = nil or "pilotIK";
            local v414 = v[v413];

            if v414 then
                v[v413] = nil;
                v411 = i;
                v412 = v;

                for _, v2 in v414.motors do
                    if v2.Parent then
                        v2.Transform = CFrame.identity;
                    end;
                end;
            else
                v411 = i;
                v412 = v;
            end;
        else
            v411 = i;
            v412 = v;
        end;

        local passengerSeat = v412.passengerSeat;
        local v415;

        if passengerSeat then
            v415 = passengerSeat.Occupant;
        else
            v415 = passengerSeat;
        end;

        local v416 = v412.passengerIK and v412.passengerIK.humanoid;

        if v412.cfg.passengerArms and (v415 and (v415 ~= Character and v415.Parent)) then
            if v416 ~= v415 or jointsStale(v412.passengerIK.motors, v415.Parent) then
                setupPilotIK(v412, v415, "passengerIK", v412.cfg.passengerArms, passengerSeat);
            end;
        elseif v416 then
            local v417 = "passengerIK" or "pilotIK";
            local v418 = v412[v417];

            if v418 then
                v412[v417] = nil;

                for _, v2 in v418.motors do
                    if v2.Parent then
                        v2.Transform = CFrame.identity;
                    end;
                end;
            end;
        end;

        for _, v2 in v412.benchSeats do
            stepBench(v2);
        end;

        if Occupant == nil or Occupant ~= Character then
            local CFrame2 = engine.CFrame;
            local v419 = engine.AssemblyLinearVelocity:Dot(CFrame2.LookVector);
            local v420 = math.abs(v419) > 0.2;

            if v420 then
                RaycastParams_new_ret.FilterDescendantsInstances = { v411, workspace:FindFirstChild("VFX") };
            end;

            local v421 = -CFrame2.UpVector;

            for _, v2 in v412.wheels do
                local v422;

                if v420 then
                    v422 = workspace:Raycast(v2.part.Position, v421 * (v2.radius + 0.35), RaycastParams_new_ret) ~= nil;
                else
                    v422 = v420;
                end;

                v2.grounded = v422;
            end;
        end;
    end;

    if next(u204) ~= nil and not u205 then
        u205 = RunService.PreSimulation:Connect(function(p423) -- Line: 1905
            -- upvalues: stepCockpits (ref)
            pcall(stepCockpits, p423);
        end);
    end;
end;

task.spawn(function() -- Line: 1913
    -- upvalues: scanCockpits (copy)
    while true do
        pcall(scanCockpits);
        task.wait(0.5);
    end;
end);
local CollectionService2 = game:GetService("CollectionService");
local Lighting = game:GetService("Lighting");
local u424 = {
    Blink = { 1, { 0, 0.55 } },
    Strobe = { 1.4, { 0, 0.08 }, { 0.18, 0.26 } },
    AntiCollision = { 1.1, { 0, 0.12 } }
};
local u425 = {
    Airspeed = { { 0, 0 }, { 20, 35 }, { 40, 95 }, { 60, 145 }, { 80, 200 }, { 100, 245 }, { 120, 290 }, { 140, 322 }, { 160, 350 } },
    VerticalSpeed = { { -6000, -180 }, { -4000, -140 }, { -2000, -90 }, { -1000, -50 }, { -500, -25 }, { 0, 0 }, { 500, 25 }, { 1000, 50 }, { 2000, 90 }, { 4000, 140 }, { 6000, 180 } },
    RPM = { { 0, 0 }, { 110, 319 } }
};

local function dial(p426: any, p427: number) -- Line: 1952
    if p427 <= p426[1][1] then
        return p426[1][2];
    end;

    for i = 2, #p426 do
        local v428 = p426[i - 1];
        local v429 = p426[i];

        if p427 <= v429[1] then
            return v428[2] + (v429[2] - v428[2]) * (p427 - v428[1]) / (v429[1] - v428[1]);
        end;

        local _ = i;
    end;

    return p426[#p426][2];
end;

local function patternOn(p430: any, p431: number) -- Line: 1962
    local v432 = p431 % p430[1];

    for i = 2, #p430 do
        local v433 = p430[i];

        if v433[1] <= v432 and v432 < v433[2] then
            return true;
        end;

        local _ = i;
    end;

    return false;
end;

local function isNight() -- Line: 1970
    -- upvalues: Lighting (copy)
    local ClockTime = Lighting.ClockTime;

    return ClockTime >= 18.5 and true or ClockTime < 5.5;
end;

local u434 = setmetatable({}, {
    __mode = "k"
});
local u435 = {};
local u436 = nil;
local RaycastParams_new_ret2 = RaycastParams.new();
RaycastParams_new_ret2.FilterType = Enum.RaycastFilterType.Exclude;
RaycastParams_new_ret2.RespectCanCollide = true;

local function buildState(p437: userdata) -- Line: 1982
    local Body = p437:FindFirstChild("Body");
    local Main = p437:FindFirstChild("Main");
    local MainRotor = p437:FindFirstChild("MainRotor");

    if not (Body and (Main and Main:IsA("BasePart"))) then
        return nil;
    end;

    local v438 = {
        gaugesPosed = false,
        beamAt = 0,
        main = Main
    };
    local v439;

    if MainRotor then
        v439 = MainRotor:FindFirstChild("Blades");
    else
        v439 = MainRotor;
    end;

    v438.blades = v439;
    v438.lights = {};
    v438.gauges = {};

    for _, child in Body:GetChildren() do
        if child:IsA("BasePart") then
            local Attribute = child:GetAttribute("NavLight");
            local v440;

            if type(Attribute) == "string" then
                v440 = child;
                local v441 = {};

                for _, descendant in child:GetDescendants() do
                    if descendant:IsA("Light") or (descendant:IsA("ParticleEmitter") or descendant:IsA("Beam")) then
                        table.insert(v441, descendant);
                    end;
                end;

                local Attribute2 = v440:GetAttribute("DarkMaterial");
                local lights = v438.lights;
                local v442 = {
                    lit = nil,
                    part = v440,
                    kind = Attribute,
                    effects = v441,
                    litColor = v440:GetAttribute("LitColor"),
                    darkColor = v440:GetAttribute("DarkColor")
                };
                local v443;

                if type(Attribute2) == "string" then
                    v443 = Enum.Material[Attribute2];
                else
                    v443 = Enum.Material.SmoothPlastic;
                end;

                v442.darkMaterial = v443;
                v442.lamp = v440:FindFirstChild("LandingLamp");
                v442.beamEnd = v440:FindFirstChild("BeamEnd");
                v442.glow = v440:FindFirstChild("Glow");
                table.insert(lights, v442);
                local LensGlow = v440:FindFirstChild("LensGlow");

                if LensGlow then
                    LensGlow = LensGlow:FindFirstChildWhichIsA("ParticleEmitter");
                end;

                if LensGlow then
                    local v444 = v438.lights[#v438.lights];
                    local Size = LensGlow.Size;
                    v444.flare = LensGlow;
                    v444.flareSize = Size;
                    v444.flareScale = 1;
                end;
            else
                v440 = child;
            end;

            local Attribute2 = v440:GetAttribute("Gauge");
            local v445 = Main:FindFirstChild(v440.Name);

            if type(Attribute2) == "string" and (v445 and (v445:IsA("Motor6D") and v445.Part1 == v440)) then
                local gauges = v438.gauges;
                local v446 = {
                    angle = 0,
                    kind = Attribute2,
                    motor = v445,
                    c0 = v445.C0,
                    pivot = v445.C0 * v445.C1:Inverse() * v440.PivotOffset
                };
                table.insert(gauges, v446);
            end;
        end;
    end;

    if MainRotor then
        MainRotor = MainRotor:FindFirstChild("BladeDisc");
    end;

    if MainRotor then
        local v447 = {};

        for _, child in MainRotor:GetChildren() do
            if child:IsA("Decal") then
                local v448 = {
                    decal = child,
                    full = child:GetAttribute("FullTransparency") or 0
                };
                table.insert(v447, v448);
            end;
        end;

        v438.disc = {
            alpha = 0,
            decals = v447
        };
    end;

    local v449 = {};

    for _, descendant in Body:GetDescendants() do
        if descendant:IsA("SurfaceAppearance") and descendant:GetAttribute("FullEmissiveStrength") then
            local v450 = {
                appearance = descendant,
                full = descendant:GetAttribute("FullEmissiveStrength")
            };
            table.insert(v449, v450);
        end;
    end;

    v438.panels = #v449 > 0 and {
        glow = -1,
        list = v449
    } or nil;
    local v451 = Body:FindFirstChild("FuelDisplay") and Body.FuelDisplay:FindFirstChild("Label");

    if v451 then
        local v452 = {};

        for i = 1, 64 do
            local v453 = v451:FindFirstChild("Segment" .. i, true);

            if not v453 then
                break;
            end;

            table.insert(v452, v453);
            local _ = i;
        end;

        local Readout = v451:FindFirstChild("Readout", true);
        v438.fuel = {
            shown = nil,
            gui = v451,
            readout = Readout,
            defaultText = Readout and Readout.Text or "",
            segments = v452
        };
    end;

    if #v438.lights == 0 and (#v438.gauges == 0 and not (v438.disc or (v438.panels or v438.fuel))) then
        return nil;
    end;

    return v438;
end;

local function step(p454: number) -- Line: 2052
    -- upvalues: Lighting (copy), LocalPlayer (copy), u435 (copy), u424 (copy), RaycastParams_new_ret2 (copy), u425 (copy), dial (copy), u436 (ref)
    local os_clock_ret2 = os.clock();
    local ClockTime = Lighting.ClockTime;
    local v455 = ClockTime >= 18.5 and true or ClockTime < 5.5;
    local Character = LocalPlayer.Character;
    local v456;

    if Character then
        v456 = Character:FindFirstChildOfClass("Humanoid");
    else
        v456 = Character;
    end;

    if v456 then
        v456 = v456.SeatPart;
    end;

    for i, v in u435 do
        local main = v.main;

        if main.Parent then
            local v457 = i:GetAttribute("EngineRunning") == true;
            local v458 = i:GetAttribute("LandingLight") == true;
            local v459 = v457 and v455;
            local panels = v.panels;
            local v460, v461;

            if panels then
                local ClockTime2 = Lighting.ClockTime;
                local math_clamp_ret = math.clamp((ClockTime2 - 17.5) / 0.5, 0, 1);
                local math_clamp_ret2 = math.clamp((6 - ClockTime2) / 0.5, 0, 1);
                local v462 = not v457 and 0 or math.max(math_clamp_ret, math_clamp_ret2);
                local math_max_ret = math.max(panels.glow, 0);

                if math_max_ret < v462 then
                    v462 = math.min(v462, math_max_ret + p454 / 4);
                end;

                if math.abs(v462 - panels.glow) > 0.001 then
                    panels.glow = v462;
                    v460 = i;
                    v461 = v;

                    for _, v2 in panels.list do
                        v2.appearance.EmissiveStrength = v2.full * v462;
                    end;

                    local v463 = v461.fuel and v461.fuel.gui;

                    if v463 then
                        v463.LightInfluence = 1 - v462;
                        v463.Brightness = v462 * 1.5 + 1;
                    end;
                else
                    v460 = i;
                    v461 = v;
                end;
            else
                v460 = i;
                v461 = v;
            end;

            for _, v2 in v461.lights do
                local v464 = u424[v2.kind];
                local v465, v466;

                if v2.kind == "Landing" then
                    v465 = v458;
                    v466 = v2;
                elseif v2.kind == "Steady" or not v459 then
                    v465 = v459;
                    v466 = v2;
                elseif v464 == nil then
                    v466 = v2;
                    v465 = false;
                else
                    local v467 = os_clock_ret2 % v464[1];
                    v466 = v2;
                    v465 = false;

                    for i2 = 2, #v464 do
                        local v468 = v464[i2];

                        if v468[1] <= v467 and v467 < v468[2] then
                            v465 = true;
                            break;
                        end;

                        local _ = i2;
                    end;
                end;

                if v465 ~= v466.lit then
                    v466.lit = v465;
                    local part = v466.part;
                    local v469;

                    if v465 then
                        v469 = Enum.Material.Neon;
                    else
                        v469 = v466.darkMaterial;
                    end;

                    part.Material = v469;
                    local v470;

                    if v465 then
                        v470 = v466.litColor;
                    else
                        v470 = v466.darkColor;
                    end;

                    if typeof(v470) == "Color3" then
                        part.Color = v470;
                    end;

                    for _, v3 in v466.effects do
                        v3.Enabled = v465;

                        if not v465 and v3:IsA("ParticleEmitter") then
                            v3:Clear();
                        end;
                    end;
                end;

                if v465 and (v466.lamp and (v466.beamEnd and os_clock_ret2 - v461.beamAt >= 0.1)) then
                    v461.beamAt = os_clock_ret2;
                    local WorldCFrame = v466.lamp.WorldCFrame;
                    RaycastParams_new_ret2.FilterDescendantsInstances = { v460, Character };
                    local v471 = workspace:Raycast(WorldCFrame.Position, WorldCFrame.LookVector * 80, RaycastParams_new_ret2);
                    local v472;

                    if v471 then
                        v472 = v471.Position;
                    else
                        v472 = WorldCFrame.Position + WorldCFrame.LookVector * 80;
                    end;

                    v466.beamEnd.WorldPosition = v472;

                    if v466.glow then
                        v466.glow.WorldPosition = v472 - WorldCFrame.LookVector * 2;
                    end;

                    local flare = v466.flare;

                    if flare then
                        local v473 = flare:GetAttribute("FlareNearDist") or 20;
                        local v474 = flare:GetAttribute("FlareFarDist") or 250;
                        local math_max_ret = math.max(v473 + 1, v474);
                        local v475 = 1 + ((flare:GetAttribute("FlareMaxScale") or 3) - 1) * math.clamp(((workspace.CurrentCamera.CFrame.Position - WorldCFrame.Position).Magnitude - v473) / (math_max_ret - v473), 0, 1);

                        if math.abs(v475 - v466.flareScale) > 0.02 then
                            v466.flareScale = v475;
                            local v476 = {};

                            for i2, v3 in v466.flareSize.Keypoints do
                                v476[i2] = NumberSequenceKeypoint.new(v3.Time, v3.Value * v475, v3.Envelope * v475);
                            end;

                            flare.Size = NumberSequence.new(v476);
                        end;
                    end;
                end;
            end;

            local fuel = v461.fuel;

            if fuel then
                local v477;

                if v456 == nil then
                    v477 = false;
                else
                    v477 = v456.Parent == v460;
                end;

                local v478 = v460:GetAttribute("FuelAmount") or 0;
                local v479 = not v477 and -1 or v478;

                if v479 ~= fuel.shown then
                    fuel.shown = v479;
                    local v480;

                    if v477 then
                        local v481 = v460:GetAttribute("FuelMax") or 500;
                        local v482 = v478 / math.max(1, v481) * #fuel.segments - 1e-6;
                        v480 = math.ceil(v482);
                    else
                        v480 = #fuel.segments;
                    end;

                    if fuel.readout then
                        local readout = fuel.readout;
                        local v483;

                        if v477 then
                            v483 = tostring(v478);
                        else
                            v483 = fuel.defaultText;
                        end;

                        readout.Text = v483;
                    end;

                    for i2, v2 in fuel.segments do
                        v2.BackgroundTransparency = i2 <= v480 and 0 or 0.82;
                    end;
                end;
            end;

            local disc = v461.disc;

            if disc and v461.blades then
                local v484 = (v461.blades.AssemblyAngularVelocity - main.AssemblyAngularVelocity):Dot(main.CFrame.UpVector);
                local v485 = (math.abs(v484) / 30 - 0.55) / 0.4;
                local math_clamp_ret = math.clamp(v485, 0, 1);
                local alpha = disc.alpha;

                if alpha ~= math_clamp_ret then
                    local v486;

                    if alpha < math_clamp_ret then
                        v486 = math.min(math_clamp_ret, alpha + p454 * 0.8);
                    else
                        v486 = math.max(math_clamp_ret, alpha - p454 * 4);
                    end;

                    disc.alpha = v486;

                    for _, v2 in disc.decals do
                        v2.decal.Transparency = 1 - (1 - v2.full) * v486;
                    end;
                end;
            end;

            local v487;

            if v456 == nil then
                v487 = false;
            else
                v487 = v456.Parent == v460;
            end;

            if v487 and #v461.gauges > 0 then
                v461.gaugesPosed = true;
                local CFrame2 = main.CFrame;
                local AssemblyLinearVelocity = main.AssemblyLinearVelocity;
                local v488 = 1 - math.exp(p454 * -5);

                for _, v2 in v461.gauges do
                    if v2.kind == "Attitude" then
                        local v489 = CFrame2:VectorToObjectSpace(Vector3.new(0, 1, 0));
                        local Vector3_new_ret = Vector3.new(v489.X, v489.Y, -v489.Z);
                        local v490 = (Vector3.new(0, 1, 0)):Cross(Vector3_new_ret);
                        local v491;

                        if v490.Magnitude > 0.0001 then
                            local CFrame_fromAxisAngle = CFrame.fromAxisAngle;
                            local Unit = v490.Unit;
                            local math_clamp_ret = math.clamp(Vector3_new_ret.Y, -1, 1);
                            v491 = CFrame_fromAxisAngle(Unit, (math.acos(math_clamp_ret)));
                        else
                            v491 = CFrame.identity;
                        end;

                        local Position = v2.pivot.Position;
                        v2.motor.Transform = v2.c0:Inverse() * CFrame.new(Position) * v491 * CFrame.new(-Position) * v2.c0;
                    else
                        local v492 = nil;

                        if v2.kind == "Airspeed" then
                            v492 = (AssemblyLinearVelocity * Vector3.new(1, 0, 1)).Magnitude * 0.544;
                        elseif v2.kind == "VerticalSpeed" then
                            v492 = AssemblyLinearVelocity.Y * 0.919 * 60;
                        elseif v2.kind == "RPM" then
                            local v493 = not v461.blades and 0 or (v461.blades.AssemblyAngularVelocity - main.AssemblyAngularVelocity):Dot(CFrame2.UpVector);
                            v492 = math.abs(v493) / 30 * 100;
                        end;

                        local v494 = u425[v2.kind];

                        if v494 and v492 then
                            v2.angle = v2.angle + (dial(v494, v492) - v2.angle) * v488;
                            local CFrame_Angles_ret = CFrame.Angles(-math.rad(v2.angle), 0, 0);
                            v2.motor.Transform = v2.c0:Inverse() * v2.pivot * CFrame_Angles_ret * v2.pivot:Inverse() * v2.c0;
                        end;
                    end;
                end;
            elseif v461.gaugesPosed then
                v461.gaugesPosed = false;

                for _, v2 in v461.gauges do
                    v2.angle = 0;

                    if v2.motor.Parent then
                        v2.motor.Transform = CFrame.identity;
                    end;
                end;
            end;
        else
            u435[i] = nil;
        end;
    end;

    if next(u435) == nil and u436 then
        u436:Disconnect();
        u436 = nil;
    end;
end;

local function scan() -- Line: 2222
    -- upvalues: u435 (copy), CollectionService2 (copy), u434 (copy), buildState (copy), u436 (ref), RunService (copy), step (copy)
    local workspace_CurrentCamera2 = workspace.CurrentCamera;

    if not workspace_CurrentCamera2 then
        return;
    end;

    local Position = workspace_CurrentCamera2.CFrame.Position;

    for i, v in u435 do
        if not v.main.Parent or (v.main.Position - Position).Magnitude > 2000 then
            u435[i] = nil;
        end;
    end;

    for _, v in CollectionService2:GetTagged("Flycopter") do
        if not u435[v] and v:IsDescendantOf(workspace) then
            local Main = v:FindFirstChild("Main");

            if Main and (Main:IsA("BasePart") and (Main.Position - Position).Magnitude <= 2000) then
                local v495 = u434[v];

                if v495 == nil or v495 and not v495.main.Parent then
                    v495 = buildState(v) or false;
                    u434[v] = v495;
                end;

                if v495 then
                    u435[v] = v495;
                end;
            end;
        end;
    end;

    if next(u435) ~= nil and not u436 then
        u436 = RunService.RenderStepped:Connect(function(p496) -- Line: 2245
            -- upvalues: step (ref)
            pcall(step, p496);
        end);
    end;
end;

task.spawn(function() -- Line: 2251
    -- upvalues: scan (copy)
    while true do
        pcall(scan);
        task.wait(0.5);
    end;
end);
local Events = workspace:WaitForChild("Events");
local VFX = workspace:WaitForChild("VFX");
local AttackHeliWash = ReplicatedStorage:WaitForChild("VFX"):WaitForChild("AttackHeliWash");
local ColorSequence_new_ret = ColorSequence.new(Color3.fromRGB(214, 228, 235));
local v497 = { 1, { 0, 0.55 } };

local function _(p498: any, p499: number) -- Line: 2288
    local v500 = p499 % p498[1];

    for i = 2, #p498 do
        local v501 = p498[i];

        if v501[1] <= v500 and v500 < v501[2] then
            return true;
        end;

        local _ = i;
    end;

    return false;
end;

local RaycastParams_new_ret3 = RaycastParams.new();
RaycastParams_new_ret3.FilterType = Enum.RaycastFilterType.Exclude;
local v502 = { Events, VFX };
local u503 = {
    LightRed = v497,
    LightGreen = v497,
    LightBack = { 1.4, { 0, 0.08 }, { 0.18, 0.26 } }
};

for _, v in { "Trees", "Nodes", "Plants", "Animals" } do
    local v504 = workspace:FindFirstChild(v);

    if v504 then
        table.insert(v502, v504);
    end;
end;

RaycastParams_new_ret3.FilterDescendantsInstances = v502;
RaycastParams_new_ret3.IgnoreWater = false;
RaycastParams_new_ret3.RespectCanCollide = true;

local function castWash(p505: vector, p506: number) -- Line: 2313
    -- upvalues: RaycastParams_new_ret3 (copy)
    for i = 1, 4 do
        local v507 = workspace:Raycast(p505, Vector3.new(0, -p506, 0), RaycastParams_new_ret3);

        if not (v507 and (not v507.Instance:IsA("Terrain") and v507.Instance.Transparency >= 0.95)) then
            return v507;
        end;

        RaycastParams_new_ret3:AddToFilter(v507.Instance);
        local _ = i;
    end;

    return nil;
end;

local u508 = {};
local u509 = nil;
local u510 = nil;
local u511 = { {
        Name = "Rotor",
        Rest = "RotorRest",
        Spin = Vector3.new(0, 1, 0)
    }, {
        Name = "BackRotor",
        Rest = "BackRotorRest",
        Spin = Vector3.new(1, 0, 0)
    }, {
        Name = "TurretMain",
        Rest = "TurretRest"
    }, {
        Name = "LightDetail",
        Rest = "LampRest"
    } };

local function findPosed(p512: userdata, p513: any) -- Line: 2338
    -- upvalues: u511 (copy)
    p513.mainRest = p512:GetAttribute("MainRest");

    for _, v in u511 do
        local v514 = p513.posed[v.Name];

        if not (v514.part and v514.part.Parent) then
            local v515 = p512:FindFirstChild(v.Name);
            local v516;

            if v515 and v515:IsA("BasePart") then
                v516 = v515;
            else
                v516 = nil;
            end;

            v514.part = v516;

            if v.Name == "LightDetail" then
                local v517;

                if v515 then
                    v517 = v515:FindFirstChild("light");
                else
                    v517 = v515;
                end;

                v514.beam = v517;
                local v518;

                if v515 then
                    v518 = v515:FindFirstChild("BeamEnd");
                else
                    v518 = v515;
                end;

                v514.beamEnd = v518;

                if v515 then
                    v515 = v515:FindFirstChild("Glow");
                end;

                v514.glow = v515;
            end;
        end;

        local Attribute = p512:GetAttribute(v.Rest);

        if typeof(Attribute) ~= "CFrame" then
            Attribute = nil;
        end;

        v514.rest = Attribute;
    end;
end;

local function dropHeli(p519: userdata) -- Line: 2356
    -- upvalues: u508 (copy)
    local v520 = u508[p519];
    u508[p519] = nil;

    if not v520 then
        return;
    end;

    local smooth = v520.smooth;

    if smooth and (v520.main.Parent and v520.main.CFrame == smooth.written) then
        v520.main.CFrame = smooth.base;
    end;

    for _, v in { v520.a, v520.b, v520.wash } do
        if v then
            v:Destroy();
        end;
    end;
end;

local function addHeli(p521: userdata) -- Line: 2370
    -- upvalues: u511 (copy), findPosed (copy), u503 (copy), AttackHeliWash (copy), VFX (copy), u508 (copy)
    local Main = p521:FindFirstChild("Main");
    local v522;

    if Main then
        v522 = Main:FindFirstChild("Fly");
    else
        v522 = Main;
    end;

    if not (v522 and v522:IsA("Sound")) then
        return;
    end;

    local v523 = {
        started = false,
        main = Main,
        base = v522.Volume,
        posed = {}
    };

    for _, v in u511 do
        v523.posed[v.Name] = {};
    end;

    v523.spin = 0;
    v523.yaw = 0;
    v523.pitch = 0;
    findPosed(p521, v523);
    v523.a = v522:Clone();
    v523.b = v522:Clone();

    for i, v in { v523.a, v523.b } do
        v.Name = "RotorLoop" .. i;
        v.Looped = true;
        v.Volume = 0;
        v.Parent = Main;
    end;

    v523.nav = {};

    for i, v in u503 do
        local v524 = p521:FindFirstChild(i);
        local v525;

        if v524 then
            v525 = v524:FindFirstChildWhichIsA("PointLight", true);
        else
            v525 = v524;
        end;

        if v525 then
            local nav = v523.nav;
            local v526 = {
                lit = nil,
                part = v524,
                light = v525,
                base = v525.Brightness,
                glow = v524:FindFirstChild("CandleLight"),
                pattern = v
            };
            table.insert(nav, v526);
        end;
    end;

    local v527 = AttackHeliWash:Clone();
    v523.wash = v527;
    v523.emitter = v527:FindFirstChildWhichIsA("ParticleEmitter", true);
    v523.wind = v527:FindFirstChildWhichIsA("Sound", true);
    v523.rate = not v523.emitter and 0 or v523.emitter.Rate;
    local v528;

    if v523.emitter then
        v528 = v523.emitter.Color;
    else
        v528 = nil;
    end;

    v523.dust = v528;
    v527.Parent = VFX;
    u508[p521] = v523;
end;

local function stepHelis(p529: number) -- Line: 2409
    -- upvalues: u508 (copy), dropHeli (copy), castWash (copy), ColorSequence_new_ret (copy)
    for i, v in u508 do
        local main = v.main;

        if i.Parent and main.Parent then
            local v530 = i:GetAttribute("RotorPower") or 1;
            local a = v.a;
            local b = v.b;
            local TimeLength = a.TimeLength;

            if TimeLength > 0 then
                if not v.started then
                    v.started = true;
                    a.TimePosition = 0;
                    b.TimePosition = TimeLength / 2;
                    a:Play();
                    b:Play();
                end;

                local v531 = v.base * v530;
                local v532 = math.clamp(a.TimePosition / TimeLength, 0, 1) * 3.141592653589793;
                a.Volume = v531 * math.sin(v532);
                local v533 = math.clamp(b.TimePosition / TimeLength, 0, 1) * 3.141592653589793;
                b.Volume = v531 * math.sin(v533);
                local v534 = 0.85 + 0.15 * v530;
                a.PlaybackSpeed = v534;
                b.PlaybackSpeed = v534;
            end;

            local os_clock_ret2 = os.clock();
            local v535 = v;

            for _, v2 in v.nav do
                if v2.light.Enabled then
                    local pattern = v2.pattern;
                    local v536 = os_clock_ret2 % pattern[1];
                    local v537 = v2;
                    local v538 = false;

                    for i2 = 2, #pattern do
                        local v539 = pattern[i2];

                        if v539[1] <= v536 and v536 < v539[2] then
                            v538 = true;
                            break;
                        end;

                        local _ = i2;
                    end;

                    if v538 ~= v537.lit then
                        v537.lit = v538;
                        v537.light.Brightness = not v538 and 0 or v537.base;
                        local v540;

                        if v538 then
                            v540 = Enum.Material.Neon;
                        else
                            v540 = Enum.Material.SmoothPlastic;
                        end;

                        v537.part.Material = v540;

                        if v537.glow then
                            v537.glow.Enabled = v538;

                            if not v538 then
                                v537.glow:Clear();
                            end;
                        end;
                    end;
                else
                    v2.lit = nil;
                end;
            end;

            local emitter = v535.emitter;

            if emitter then
                v535.washTimer = (v535.washTimer or 0) - p529;

                if v535.washTimer <= 0 then
                    v535.washTimer = 0.1;
                    local Position = main.Position;
                    local v541 = castWash(Position, 240);
                    local v542 = (not v541 or v530 <= 0.5) and 0 or (1 - math.clamp((Position.Y - v541.Position.Y - 10) / 220, 0, 1)) ^ 1 * v530;
                    local wind = v535.wind;

                    if v542 > 0.02 then
                        v535.wash.CFrame = CFrame.new(v541.Position + Vector3.new(0, 0.5, 0));
                        local v543 = v541.Material == Enum.Material.Water;

                        if v543 ~= v535.onWater then
                            v535.onWater = v543;
                            local v544;

                            if v543 then
                                v544 = ColorSequence_new_ret;
                            else
                                v544 = v535.dust;
                            end;

                            emitter.Color = v544;
                        end;

                        local math_floor_ret = math.floor(v535.rate * v542 + 0.5);

                        if math_floor_ret ~= v535.lastRate then
                            v535.lastRate = math_floor_ret;
                            emitter.Rate = math_floor_ret;
                        end;

                        emitter.Enabled = true;

                        if wind then
                            wind.Volume = v542 * 0.5;

                            if not wind.IsPlaying then
                                wind:Play();
                            end;
                        end;
                    elseif emitter.Enabled then
                        emitter.Enabled = false;

                        if wind then
                            wind:Stop();
                        end;
                    end;
                end;
            end;
        else
            dropHeli(i);
        end;
    end;
end;

local function smoothMain(p545: any, p546: number, p547: number) -- Line: 2505
    -- upvalues: Events (copy)
    local main = p545.main;
    local smooth = p545.smooth;

    if not main.Anchored or Events:GetAttribute("HeliSmoothOff") then
        p545.smooth = nil;

        return;
    end;

    local CFrame2 = main.CFrame;

    if not smooth then
        smooth = {
            written = nil,
            velocity = Vector3.new(0, 0, 0),
            spinAxis = Vector3.new(0, 1, 0),
            spinRate = 0,
            errorPos = Vector3.new(0, 0, 0),
            samples = {},
            errorRot = CFrame.identity,
            base = CFrame2,
            baseAt = p546,
            drawn = CFrame2
        };
        p545.smooth = smooth;
    end;

    if CFrame2 ~= smooth.written then
        local drawn = smooth.drawn;

        if p546 - p547 - smooth.baseAt < 0.12 then
            local v548;

            if smooth.spinRate > 0.0001 and smooth.spinAxis.Magnitude > 0.5 then
                v548 = CFrame.fromAxisAngle(smooth.spinAxis, smooth.spinRate * p547);
            else
                v548 = CFrame.identity;
            end;

            drawn = CFrame.new(drawn.Position + smooth.velocity * p547) * v548 * drawn.Rotation;
        end;

        local samples = smooth.samples;
        table.insert(samples, { CFrame2, p546 });

        if #samples > 8 then
            table.remove(samples, 1);
        end;

        local v549 = nil;

        for _, v in samples do
            local v550 = p546 - v[2];

            if v550 <= 0.25 and v550 >= 0.05 then
                v549 = v;
                break;
            end;
        end;

        if v549 then
            local v551 = p546 - v549[2];
            smooth.velocity = (CFrame2.Position - v549[1].Position) / v551;
            local v552, v553 = (CFrame2.Rotation * v549[1].Rotation:Inverse()):ToAxisAngle();
            smooth.spinAxis = v552;
            smooth.spinRate = v553 / v551;
        else
            smooth.velocity = Vector3.new(0, 0, 0);
            smooth.spinRate = 0;
        end;

        smooth.errorPos = drawn.Position - CFrame2.Position;
        smooth.errorRot = drawn.Rotation * CFrame2.Rotation:Inverse();

        if smooth.errorPos.Magnitude > 40 then
            local CFrame_identity = CFrame.identity;
            smooth.errorPos = Vector3.new(0, 0, 0);
            smooth.errorRot = CFrame_identity;
        end;

        smooth.base = CFrame2;
        smooth.baseAt = p546;
    end;

    local math_exp_ret = math.exp(-p547 / 0.08);
    smooth.errorPos = smooth.errorPos * math_exp_ret;
    smooth.errorRot = CFrame.identity:Lerp(smooth.errorRot, math_exp_ret);
    local v554 = p546 - smooth.baseAt;
    local v555 = math.min(v554, 0.12) * math.clamp(2 - v554 / 0.12, 0, 1);
    local base = smooth.base;
    local Rotation = base.Rotation;

    if smooth.spinRate > 0.0001 and smooth.spinAxis.Magnitude > 0.5 then
        Rotation = CFrame.fromAxisAngle(smooth.spinAxis, smooth.spinRate * v555) * Rotation;
    end;

    local v556 = CFrame.new(base.Position + smooth.velocity * v555 + smooth.errorPos) * smooth.errorRot * Rotation;
    smooth.drawn = v556;
    main.CFrame = v556;
    smooth.written = main.CFrame;
end;

local function poseHelis(p557: number) -- Line: 2574
    -- upvalues: u508 (copy), smoothMain (copy), u511 (copy)
    local v558 = 1 - math.exp(p557 * -15);
    local os_clock_ret2 = os.clock();

    for i, v in u508 do
        local main = v.main;

        if i.Parent and main.Parent then
            smoothMain(v, os_clock_ret2, p557);
        end;

        local mainRest = v.mainRest;

        if i.Parent and (main.Parent and typeof(mainRest) == "CFrame") then
            local v559 = main.CFrame * mainRest:Inverse();
            local v560 = i:GetAttribute("RotorPower") or 1;
            local Attribute = i:GetAttribute("RotorSpeed");
            v.spin = (v.spin + (type(Attribute) ~= "number" and 0 or Attribute) * v560 * p557) % 6.283185307179586;
            local Attribute2 = i:GetAttribute("TurretAim");

            if typeof(Attribute2) == "Vector2" then
                if v.aimed then
                    v.yaw = v.yaw + ((Attribute2.X - v.yaw + 3.141592653589793) % 6.283185307179586 - 3.141592653589793) * v558;
                    v.pitch = v.pitch + (Attribute2.Y - v.pitch) * v558;
                else
                    v.aimed = true;
                    local Y = Attribute2.Y;
                    v.yaw = Attribute2.X;
                    v.pitch = Y;
                end;
            end;

            local v561 = i;
            local v562 = v;

            for _, v2 in u511 do
                local v563 = v562.posed[v2.Name];
                local part = v563.part;
                local rest = v563.rest;

                if part and (rest and part.Parent) then
                    if v2.Spin then
                        part.CFrame = v559 * rest * CFrame.fromAxisAngle(v2.Spin, v562.spin);
                    elseif v2.Name == "TurretMain" then
                        part.CFrame = v559 * CFrame.new(rest.Position) * CFrame.Angles(0, v562.yaw, 0) * CFrame.Angles(v562.pitch, 0, 0) * rest.Rotation;
                    else
                        local Attribute3 = v561:GetAttribute("BeamAt");
                        local Attribute4 = v561:GetAttribute("GlowAt");

                        if v563.beam and (v563.beam.Enabled and typeof(Attribute3) == "Vector3") then
                            if v563.beamAt then
                                Attribute3 = v563.beamAt:Lerp(Attribute3, v558);
                            end;

                            v563.beamAt = Attribute3;
                            part.CFrame = CFrame.lookAt((v559 * rest).Position, v563.beamAt);

                            if v563.beamEnd and v563.beamEnd.Parent then
                                v563.beamEnd.WorldPosition = v563.beamAt;
                            end;

                            if typeof(Attribute4) == "Vector3" and (v563.glow and v563.glow.Parent) then
                                if v563.glowAt then
                                    Attribute4 = v563.glowAt:Lerp(Attribute4, v558);
                                end;

                                v563.glowAt = Attribute4;
                                v563.glow.WorldPosition = v563.glowAt;
                            end;
                        else
                            v563.beamAt = nil;
                            v563.glowAt = nil;
                            part.CFrame = v559 * rest;
                        end;
                    end;
                end;
            end;
        end;
    end;
end;

local function scanHelis() -- Line: 2631
    -- upvalues: workspace_CurrentCamera (copy), Events (copy), u508 (copy), addHeli (copy), dropHeli (copy), findPosed (copy), u509 (ref), RunService (copy), stepHelis (copy), u510 (ref), poseHelis (copy)
    local Position = workspace_CurrentCamera.CFrame.Position;

    for _, child in Events:GetChildren() do
        if child.Name == "AttackHeli" and child:IsA("Model") then
            local Main = child:FindFirstChild("Main");
            local v564;

            if Main == nil then
                v564 = false;
            else
                v564 = (Main.Position - Position).Magnitude <= 2400;
            end;

            if v564 and not u508[child] then
                addHeli(child);
            elseif not v564 and u508[child] then
                dropHeli(child);
            end;
        end;
    end;

    for i, v in u508 do
        if i.Parent then
            findPosed(i, v);
        else
            dropHeli(i);
        end;
    end;

    if next(u508) == nil or u509 then
        if next(u508) == nil and u509 then
            u509:Disconnect();
            u509 = nil;

            if u510 then
                u510:Disconnect();
                u510 = nil;
            end;
        end;

        return;
    end;

    u509 = RunService.Heartbeat:Connect(function(p565) -- Line: 2651
        -- upvalues: stepHelis (ref)
        pcall(stepHelis, p565);
    end);
    u510 = RunService.RenderStepped:Connect(function(p566) -- Line: 2655
        -- upvalues: poseHelis (ref)
        pcall(poseHelis, p566);
    end);
end;

task.spawn(function() -- Line: 2668
    -- upvalues: scanHelis (copy)
    while true do
        pcall(scanHelis);
        task.wait(0.5);
    end;
end);
local CollectionService3 = game:GetService("CollectionService");
local u567 = {
    ["Military Boat"] = {
        rush = "rbxassetid://9112780932",
        rushVolume = 0.85,
        rushPitch = 0.85,
        lapVolume = 0.4
    }
};
local u568 = {};
local u569 = false;
local RaycastParams_new_ret4 = RaycastParams.new();
RaycastParams_new_ret4.FilterType = Enum.RaycastFilterType.Include;
RaycastParams_new_ret4.FilterDescendantsInstances = { workspace.Terrain };

local function seq(...) -- Line: 2728
    local v570 = { ... };
    local v571 = {};

    for i = 1, #v570, 2 do
        table.insert(v571, NumberSequenceKeypoint.new(v570[i], v570[i + 1]));
        local _ = i;
    end;

    return NumberSequence.new(v571);
end;

local ColorSequence_new_ret2 = ColorSequence.new(Color3.fromRGB(250, 252, 255));
local u572 = {
    Name = "BowSpray",
    Texture = "rbxasset://textures/particles/smoke_main.dds",
    LightEmission = 0.35,
    LightInfluence = 0.55,
    Acceleration = Vector3.new(0, -55, 0),
    Drag = 1.5,
    VelocityInheritance = 0.85,
    Color = ColorSequence_new_ret2,
    Size = seq(0, 0.5, 0.25, 1.6, 1, 2.8),
    Transparency = seq(0, 0.12, 0.6, 0.5, 1, 1),
    Lifetime = NumberRange.new(0.35, 0.6),
    Speed = NumberRange.new(10, 14),
    SpreadAngle = Vector2.new(10, 18),
    Rotation = NumberRange.new(0, 360),
    RotSpeed = NumberRange.new(-120, 120),
    EmissionDirection = Enum.NormalId.Front
};
local u573 = {
    Name = "BowMist",
    Texture = "rbxasset://textures/particles/smoke_main.dds",
    LightEmission = 0.2,
    LightInfluence = 0.8,
    Acceleration = Vector3.new(0, -3, 0),
    Drag = 2.5,
    VelocityInheritance = 0.7,
    Color = ColorSequence_new_ret2,
    Size = seq(0, 2, 1, 7),
    Transparency = seq(0, 0.72, 0.3, 0.64, 1, 1),
    Lifetime = NumberRange.new(0.8, 1.3),
    Speed = NumberRange.new(4, 7),
    SpreadAngle = Vector2.new(25, 25),
    Rotation = NumberRange.new(0, 360),
    RotSpeed = NumberRange.new(-20, 20),
    EmissionDirection = Enum.NormalId.Front
};
local u574 = {
    Name = "Churn",
    Texture = "rbxasset://textures/particles/smoke_main.dds",
    LightEmission = 0.3,
    LightInfluence = 0.6,
    Acceleration = Vector3.new(0, -45, 0),
    Drag = 1.5,
    VelocityInheritance = 0.35,
    Color = ColorSequence_new_ret2,
    Size = seq(0, 1.2, 1, 3.5),
    Transparency = seq(0, 0.2, 1, 1),
    Lifetime = NumberRange.new(0.4, 0.7),
    Speed = NumberRange.new(6, 10),
    SpreadAngle = Vector2.new(30, 30),
    Rotation = NumberRange.new(0, 360),
    RotSpeed = NumberRange.new(-90, 90),
    EmissionDirection = Enum.NormalId.Front
};
local u575 = {
    Name = "Foam",
    Texture = "rbxasset://textures/particles/smoke_main.dds",
    LightEmission = 0.05,
    LightInfluence = 1,
    Drag = 2,
    Color = ColorSequence_new_ret2,
    Size = seq(0, 2, 1, 8),
    Transparency = seq(0, 1, 0.1, 0.5, 1, 1),
    Lifetime = NumberRange.new(1.6, 2.4),
    Speed = NumberRange.new(0.05, 0.1),
    SpreadAngle = Vector2.zero,
    Rotation = NumberRange.new(0, 360),
    RotSpeed = NumberRange.new(-10, 10),
    Orientation = Enum.ParticleOrientation.VelocityPerpendicular,
    EmissionDirection = Enum.NormalId.Top
};
local u576 = {
    Name = "Splash",
    Texture = "rbxasset://textures/particles/smoke_main.dds",
    LightEmission = 0.3,
    LightInfluence = 0.6,
    Acceleration = Vector3.new(0, -40, 0),
    Drag = 1,
    Color = ColorSequence_new_ret2,
    Size = seq(0, 1.2, 1, 3.5),
    Transparency = seq(0, 0.1, 1, 1),
    Lifetime = NumberRange.new(0.6, 1),
    Speed = NumberRange.new(10, 18),
    SpreadAngle = Vector2.new(55, 55),
    Rotation = NumberRange.new(0, 360),
    RotSpeed = NumberRange.new(-120, 120),
    EmissionDirection = Enum.NormalId.Top
};
local u577 = {
    Name = "WakeArm",
    Texture = "rbxasset://textures/particles/smoke_main.dds",
    LightEmission = 0.15,
    LightInfluence = 0.8,
    Lifetime = 2.2,
    MinLength = 0.3,
    FaceCamera = false,
    TextureMode = Enum.TextureMode.Stretch,
    Color = ColorSequence_new_ret2,
    WidthScale = seq(0, 1, 1, 4.5)
};
local u578 = {
    Name = "WakeWash",
    Texture = "rbxasset://textures/particles/smoke_main.dds",
    LightEmission = 0.2,
    LightInfluence = 0.8,
    Lifetime = 1.3,
    MinLength = 0.3,
    FaceCamera = false,
    TextureMode = Enum.TextureMode.Stretch,
    Color = ColorSequence_new_ret2,
    WidthScale = seq(0, 1, 1, 2)
};

local function make(p579: string, p580: any, p581: userdata) -- Line: 2791
    local Instance_new_ret = Instance.new(p579);

    for i, v in p580 do
        Instance_new_ret[i] = v;
    end;

    Instance_new_ret.Enabled = false;

    if p579 == "ParticleEmitter" then
        Instance_new_ret.Rate = 0;
    end;

    Instance_new_ret.Parent = p581;

    return Instance_new_ret;
end;

local function setRate(p582: userdata, p583: number) -- Line: 2804
    local v584 = p583 > 0.5;

    if math.abs(p582.Rate - p583) > 1 then
        p582.Rate = p583;
    end;

    if p582.Enabled ~= v584 then
        p582.Enabled = v584;
    end;
end;

local u585 = {
    HAND_FOLLOW = 0.5235987755982988,
    MAX_LEAN = 0.5235987755982988,
    SHOULDER_GIVE = 0.3,
    LEAN_EASE = 10,
    BOATS = {
        ["Wooden Boat"] = {
            handle = "EngineHandle",
            arms = { {
                    side = "Left",
                    grip = Vector3.new(-0.37, 1.33, -1.47),
                    pole = Vector3.new(-1.6, 0.3, 0.6)
                } }
        },
        ["Military Boat"] = {
            wheel = true,
            give = 0.35,
            arms = { {
                    side = "Left",
                    grip = Vector3.new(-0.87, 0.02, 0.38),
                    pole = Vector3.new(-2.2, 0.6, -0.6)
                }, {
                    side = "Right",
                    grip = Vector3.new(0.87, 0.02, 0.38),
                    pole = Vector3.new(2.2, 0.6, -0.6)
                } }
        }
    },
    turns = setmetatable({}, {
        __mode = "k"
    })
};

function u585.stepPassengers(p586: any, p587: number) -- Line: 2844
    -- upvalues: LocalPlayer (copy), u585 (copy)
    local v588 = 1 - math.exp(-p587 * 8);

    for _, v in p586.passengerSeats do
        local SeatWeld = v:FindFirstChild("SeatWeld");

        if SeatWeld and SeatWeld:IsA("Weld") then
            local Occupant = v.Occupant;

            if Occupant then
                Occupant = Occupant.Parent;
            end;

            if Occupant and Occupant ~= LocalPlayer.Character then
                local v589 = u585.turns[SeatWeld];
                local Attribute = Occupant:GetAttribute("SeatTurn");
                local v590 = (type(Attribute) ~= "number" or Attribute ~= Attribute) and 0 or math.clamp(Attribute, -3.141592653589793, 3.141592653589793);

                if v589 then
                    if v589.turn ~= v590 then
                        v589.turn = v589.turn + (v590 - v589.turn) * v588;

                        if math.abs(v590 - v589.turn) < 0.002 then
                            v589.turn = v590;
                        end;

                        SeatWeld.C0 = CFrame.Angles(0, v589.turn, 0) * v589.base;
                    end;
                elseif v590 ~= 0 then
                    v589 = {
                        turn = 0,
                        base = SeatWeld.C0
                    };
                    u585.turns[SeatWeld] = v589;

                    if v589.turn ~= v590 then
                        v589.turn = v589.turn + (v590 - v589.turn) * v588;

                        if math.abs(v590 - v589.turn) < 0.002 then
                            v589.turn = v590;
                        end;

                        SeatWeld.C0 = CFrame.Angles(0, v589.turn, 0) * v589.base;
                    end;
                end;
            end;
        end;
    end;
end;

u585.WHEELS = {
    ["Military Boat"] = {
        part = "DetailSteering",
        axle = Vector3.new(0, 0.6489, 0.7609),
        rotator = "EngineRotator",
        lock = 0.5235987755982988,
        turn = 2.0943951023931953
    }
};

function u585.stepWheel(p591: any, p592: number) -- Line: 2874
    local wheel = p591.wheel;

    if not (wheel and (wheel.motor.Parent and wheel.rotator.Parent)) then
        return;
    end;

    local _, v593 = wheel.rotator.C0:ToOrientation();
    local v594 = -math.clamp(v593 / wheel.cfg.lock, -1, 1) * wheel.cfg.turn;

    if wheel.angle == v594 then
        return;
    end;

    wheel.angle = wheel.angle + (v594 - wheel.angle) * (1 - math.exp(-p592 * 12));

    if math.abs(v594 - wheel.angle) < 0.001 then
        wheel.angle = v594;
    end;

    wheel.motor.Transform = CFrame.fromAxisAngle(wheel.cfg.axle, wheel.angle);
end;

function u585.clear(p595) -- Line: 2888
    local driverArm = p595.driverArm;
    p595.driverArm = nil;
    p595.driverHumanoid = nil;

    if not driverArm then
        return;
    end;

    for _, v in driverArm.motors do
        if v.Parent then
            v.Transform = CFrame.identity;
        end;
    end;
end;

function u585.setup(p596: any, p597: userdata) -- Line: 2898
    -- upvalues: u585 (copy)
    u585.clear(p596);
    p596.driverHumanoid = p597;
    local tillerCfg = p596.tillerCfg;
    local Parent = p597.Parent;
    local v598;

    if Parent then
        v598 = Parent:FindFirstChild("UpperTorso");
    else
        v598 = Parent;
    end;

    if not (tillerCfg and v598) then
        return;
    end;

    local v599 = {
        lean = 0,
        torso = v598,
        arms = {},
        motors = {},
        waists = {},
        necks = {}
    };

    for _, v in tillerCfg.arms do
        local v600 = Parent:FindFirstChild(v.side .. "UpperArm");
        local v601 = Parent:FindFirstChild(v.side .. "LowerArm");
        local v602 = Parent:FindFirstChild(v.side .. "Hand");

        if v600 then
            v600 = v600:FindFirstChild(v.side .. "Shoulder");
        end;

        if v601 then
            v601 = v601:FindFirstChild(v.side .. "Elbow");
        end;

        if v602 then
            v602 = v602:FindFirstChild(v.side .. "Wrist");
        end;

        if not (v600 and (v601 and (v602 and (v600:IsA("Motor6D") and (v601:IsA("Motor6D") and v602:IsA("Motor6D")))))) then
            return;
        end;

        local v603 = v601.C0.Position - v600.C1.Position;
        local v604 = (v602.C0 * v602.C1:Inverse()).Position - v601.C1.Position;
        table.insert(v599.arms, {
            def = v,
            shoulder = v600,
            elbow = v601,
            wrist = v602,
            upperAxis = v603,
            lowerAxis = v604,
            reach = (v603.Magnitude + v604.Magnitude) * 0.98
        });
        table.insert(v599.motors, v600);
        table.insert(v599.motors, v601);
        table.insert(v599.motors, v602);
    end;

    if tillerCfg.lean then
        local Head = Parent:FindFirstChild("Head");

        for _, child in v598:GetChildren() do
            if child:IsA("Motor6D") and (child.Part1 == v598 and (child.Part0 and child.Part0.Name == "LowerTorso")) then
                table.insert(v599.waists, child);
                table.insert(v599.motors, child);

                if not v599.waist or child.Name == "NewWaist" then
                    v599.waist = child;
                end;
            end;
        end;

        for _, v in not Head and {} or Head:GetChildren() do
            if v:IsA("Motor6D") and (v.Part1 == Head and v.Part0 == v598) then
                table.insert(v599.necks, v);
                table.insert(v599.motors, v);
            end;
        end;

        if not v599.waist then
            return;
        end;
    end;

    p596.driverArm = v599;
end;

function u585.limbFrame(p605: vector, p606: vector, p607: vector, p608: vector, p609: vector) -- Line: 2942
    local function _(p610: vector, p611: vector) -- Line: 2943
        local Unit = p610.Unit;
        local v612 = -(p611 - Unit * p611:Dot(Unit)).Unit;

        return CFrame.fromMatrix(Vector3.new(0, 0, 0), Unit:Cross(v612), Unit, v612);
    end;

    local Unit = p606.Unit;
    local v613 = -(p607 - Unit * p607:Dot(Unit)).Unit;
    local CFrame_fromMatrix_ret = CFrame.fromMatrix(Vector3.new(0, 0, 0), Unit:Cross(v613), Unit, v613);
    local Unit2 = p605.Unit;
    local v614 = -(Vector3.new(-0, -0, -1) - Unit2 * (Vector3.new(-0, -0, -1)):Dot(Unit2)).Unit;
    local v615 = CFrame_fromMatrix_ret * CFrame.fromMatrix(Vector3.new(0, 0, 0), Unit2:Cross(v614), Unit2, v614):Inverse();

    return v615 + (p609 - v615 * p608);
end;

function u585.step(p616: any, p617: number) -- Line: 2951
    -- upvalues: u585 (copy)
    local driverArm = p616.driverArm;
    local tillerCfg = p616.tillerCfg;

    if not (driverArm and (tillerCfg and driverArm.torso.Parent)) then
        return;
    end;

    if not p616.driverHumanoid or p616.seat.Occupant ~= p616.driverHumanoid then
        u585.clear(p616);

        return;
    end;

    local v618;

    if tillerCfg.wheel then
        local wheel = p616.wheel;
        local v619;

        if wheel then
            v619 = wheel.motor.Part0;
        else
            v619 = wheel;
        end;

        if not (v619 and wheel.motor.Parent) then
            return;
        end;

        local math_clamp_ret = math.clamp(wheel.angle, -u585.HAND_FOLLOW, u585.HAND_FOLLOW);
        v618 = v619.CFrame * wheel.motor.C0 * CFrame.fromAxisAngle(wheel.cfg.axle, math_clamp_ret);
    else
        if not (p616.tiller and p616.tiller.Parent) then
            return;
        end;

        v618 = p616.tiller.CFrame;
    end;

    local CFrame2 = p616.seat.CFrame;
    local CFrame3 = driverArm.torso.CFrame;

    if tillerCfg.lean then
        local waist = driverArm.waist;
        local Part0 = waist.Part0;

        if not (Part0 and waist.Parent) then
            return;
        end;

        local function _(p620: number) -- Line: 2977
            -- upvalues: Part0 (copy), waist (copy)
            return Part0.CFrame * waist.C0 * CFrame.Angles(-p620, 0, 0) * waist.C1:Inverse();
        end;

        local v621 = Part0.CFrame * waist.C0 * CFrame.Angles(-0, 0, 0) * waist.C1:Inverse();
        local v622 = 0;

        for _, v in driverArm.arms do
            local v623 = v618 * v.def.grip - (v621 * v.shoulder.C0).Position;
            local v624 = v623.Magnitude - v.reach;

            if v624 > 0 then
                local Y = (v.shoulder.C0.Position - waist.C1.Position).Y;
                local v625 = v623.Unit:Dot(v621.LookVector);
                local v626 = v624 / (Y * math.max(v625, 0.3));
                local math_sin_ret = math.sin(u585.MAX_LEAN);
                local math_clamp_ret = math.clamp(v626, 0, math_sin_ret);
                local math_asin_ret = math.asin(math_clamp_ret);
                v622 = math.max(v622, math_asin_ret);
            end;
        end;

        driverArm.lean = driverArm.lean + (v622 - driverArm.lean) * (1 - math.exp(-p617 * u585.LEAN_EASE));
        local math_clamp_ret = math.clamp(driverArm.lean, 0, u585.MAX_LEAN);
        CFrame3 = Part0.CFrame * waist.C0 * CFrame.Angles(-math_clamp_ret, 0, 0) * waist.C1:Inverse();

        for _, v in driverArm.waists do
            if v.Parent then
                v.Transform = CFrame.Angles(-math_clamp_ret, 0, 0);
            end;
        end;

        for _, v in driverArm.necks do
            if v.Parent then
                v.Transform = CFrame.Angles(math_clamp_ret, 0, 0);
            end;
        end;
    end;

    for _, v in driverArm.arms do
        local shoulder = v.shoulder;
        local elbow = v.elbow;

        if shoulder.Parent and (elbow.Parent and v.wrist.Parent) then
            local v627 = v618 * v.def.grip;
            local Position = (CFrame3 * shoulder.C0).Position;
            local Magnitude = v.upperAxis.Magnitude;
            local Magnitude2 = v.lowerAxis.Magnitude;
            local v628 = tillerCfg.give or (not tillerCfg.lean and 0 or u585.SHOULDER_GIVE);

            if v628 > 0 then
                local v629 = (v627 - Position).Magnitude - v.reach;

                if v629 > 0 then
                    Position = Position + (v627 - Position).Unit * math.min(v629, v628);
                end;
            end;

            local v630 = v627 - Position;
            local math_clamp_ret = math.clamp(v630.Magnitude, 0.05, v.reach);
            local Unit = v630.Unit;
            local math_clamp_ret2 = math.clamp((Magnitude * Magnitude + math_clamp_ret * math_clamp_ret - Magnitude2 * Magnitude2) / (2 * Magnitude * math_clamp_ret), -1, 1);
            local v631 = CFrame2 * v.def.pole - Position;
            local v632 = v631 - Unit * v631:Dot(Unit);
            local v633;

            if v632.Magnitude > 0.001 then
                v633 = v632.Unit;
            else
                v633 = -CFrame3.LookVector;
            end;

            local v634 = Position + Unit * (Magnitude * math_clamp_ret2) + v633 * (Magnitude * math.sqrt(1 - math_clamp_ret2 * math_clamp_ret2));
            local v635 = Position + Unit * math_clamp_ret - v634;
            local v636 = v634 - Position;
            local v637;

            if (v635 - v636.Unit * v635:Dot(v636.Unit)).Magnitude > 0.001 then
                v637 = v635;
            else
                v637 = -v633;
            end;

            local v638 = u585.limbFrame(v.upperAxis, v636, v637, shoulder.C1.Position, Position);
            local v639;

            if (v636 - v635.Unit * v636:Dot(v635.Unit)).Magnitude > 0.001 then
                v639 = -v636;
            else
                v639 = -v638.ZVector;
            end;

            local v640 = u585.limbFrame(v.lowerAxis, v635, v639, elbow.C1.Position, v634);
            shoulder.Transform = shoulder.C0:Inverse() * CFrame3:Inverse() * v638 * shoulder.C1;
            elbow.Transform = elbow.C0:Inverse() * v638:Inverse() * v640 * elbow.C1;
            v.wrist.Transform = CFrame.identity;
        end;
    end;
end;

function u585.reapply(p641: number) -- Line: 3038
    -- upvalues: u568 (copy), u585 (copy)
    for _, v in u568 do
        if v.driverArm and v.dist <= 120 then
            u585.step(v, p641);
        end;
    end;
end;

local function clearBoat(p642) -- Line: 3046
    -- upvalues: u568 (copy), u585 (copy)
    local v643 = u568[p642];

    if not v643 then
        return;
    end;

    u568[p642] = nil;
    u585.clear(v643);

    if v643.wheel and v643.wheel.motor.Parent then
        v643.wheel.motor.Transform = CFrame.identity;
    end;

    if v643.swaying and p642.Parent then
        p642:SetAttribute("SwayUp", nil);
    end;

    for _, v in v643.made do
        v:Destroy();
    end;

    if v643.motor.Parent then
        v643.motor.Transform = CFrame.identity;
    end;
end;

local function makeLoop(p644: any, p645: string, p646: number, p647: number) -- Line: 3065
    local Sound = Instance.new("Sound");
    Sound.Name = "BoatWater";
    Sound.SoundId = p645;
    Sound.Looped = true;
    Sound.Volume = 0;
    Sound.RollOffMinDistance = p646;
    Sound.RollOffMaxDistance = p647;
    Sound.SoundGroup = game:GetService("SoundService"):FindFirstChild("General");
    Sound.Parent = p644.main;
    table.insert(p644.made, Sound);

    return Sound;
end;

local function setLoop(p648: userdata, p649: number, p650: number) -- Line: 3080
    local v651 = p648.Volume + (p649 - p648.Volume) * 0.4;

    if math.abs(v651 - p649) < 0.01 then
        v651 = p649;
    end;

    if p648.Volume ~= v651 then
        p648.Volume = v651;
    end;

    if math.abs(p648.PlaybackSpeed - p650) > 0.01 then
        p648.PlaybackSpeed = p650;
    end;

    local v652 = v651 > 0;

    if not v652 or p648.IsPlaying then
        if not v652 and p648.IsPlaying then
            p648:Stop();
        end;

        return;
    end;

    p648.TimePosition = math.random() * 20;
    p648:Play();
end;

local function placeBoatPoints(p653: any, p654: number) -- Line: 3101
    p653.waterU = p654;
    local fwd = p653.fwd;
    local side = p653.side;
    local up = p653.up;
    local math_clamp_ret = math.clamp(p654, p653.minU, p653.maxU);
    local v655 = fwd * ((p653.minF + p653.maxF) / 2) + side * ((p653.minS + p653.maxS) / 2) + up * math_clamp_ret;
    p653.pivot = CFrame.new(v655);
    p653.pivotInv = p653.pivot:Inverse();

    local function _(p656: vector) -- Line: 3108
        -- upvalues: side (copy), up (copy)
        return CFrame.fromMatrix(p656, side, up);
    end;

    local v657 = p653.maxF - (p653.maxF - p653.minF) * 0.15;
    local v658 = p653.minF + 0.3;
    local math_max_ret = math.max(p653.maxS, -p653.minS);
    local v659 = up * (math_clamp_ret + 0.25);

    for i, v in { -1, 1 } do
        local v660 = fwd * v657 + side * (math_max_ret * 0.85 * v) + up * (math_clamp_ret + 0.2);
        p653.bow[i].CFrame = CFrame.lookAt(v660, v660 + (side * (0.8 * v) + up * 0.55 - fwd * 0.2), up);
        p653.arm[i][1].CFrame = CFrame.fromMatrix(fwd * v658 + side * (math_max_ret * 0.9 * v) + v659, side, up);
        p653.arm[i][2].CFrame = CFrame.fromMatrix(fwd * v658 + side * ((math_max_ret * 0.9 + 1) * v) + v659, side, up);
    end;

    local v661 = p653.engineF - 0.4;
    p653.wash[1].CFrame = CFrame.fromMatrix(fwd * v661 + side * (p653.engineS - math_max_ret * 0.45) + v659, side, up);
    p653.wash[2].CFrame = CFrame.fromMatrix(fwd * v661 + side * (p653.engineS + math_max_ret * 0.45) + v659, side, up);

    for i, v in p653.engines do
        local v662 = fwd * (v.f - 0.5) + side * v.s + up * (math_clamp_ret + 0.1);
        p653.churnPoints[i].CFrame = CFrame.lookAt(v662, v662 + up * 0.8 - fwd * 0.6, up);
    end;

    p653.foamPoint.CFrame = CFrame.fromMatrix(fwd * (p653.engineF - 0.8) + side * p653.engineS + up * (math_clamp_ret + 0.15), side, up);
    p653.splashPoint.CFrame = CFrame.fromMatrix(v655 + up * 0.2, side, up);
end;

local function buildBoat(p663) -- Line: 3136
    -- upvalues: u572 (copy), u573 (copy), u577 (copy), u578 (copy), u574 (copy), u575 (copy), u576 (copy), u567 (copy), u585 (copy), makeLoop (copy), placeBoatPoints (copy)
    local u664 = p663.PrimaryPart or p663:FindFirstChild("Main");
    local BoatMain = p663:FindFirstChild("BoatMain");
    local VehicleSeat = p663:FindFirstChild("VehicleSeat");
    local v665;

    if u664 then
        v665 = u664:FindFirstChild("BoatMain");
    else
        v665 = u664;
    end;

    if not (u664 and (BoatMain and (VehicleSeat and (v665 and (v665:IsA("Motor6D") and v665.Part1 == BoatMain))))) then
        return nil;
    end;

    local CFrame2 = u664.CFrame;
    local v666 = CFrame2:VectorToObjectSpace(Vector3.new(0, 1, 0));
    local v667 = CFrame2:VectorToObjectSpace(VehicleSeat.CFrame.LookVector);
    local Unit = (v667 - v666 * v667:Dot(v666)).Unit;
    local v668 = Unit:Cross(v666);
    local v669 = v665.C0 * v665.C1:Inverse();
    local v670 = BoatMain.Size / 2;
    local u671 = {
        main = u664,
        motor = v665,
        c0 = v665.C0,
        c0Inv = v665.C0:Inverse(),
        fwd = Unit,
        side = v668,
        up = v666,
        minF = (1 / 0),
        maxF = (-1 / 0),
        minS = (1 / 0),
        maxS = (-1 / 0),
        minU = (1 / 0),
        maxU = (-1 / 0),
        phase1 = math.random() * 6.283185307179586,
        phase2 = math.random() * 6.283185307179586,
        boat = p663,
        rock = 0,
        lean = 0,
        rocked = false,
        inWater = nil,
        speed = 0,
        dist = 0,
        nextCheck = 0,
        rateMult = 1,
        level = -1,
        made = {},
        bow = {},
        arm = {},
        wash = {},
        engines = {},
        churnPoints = {},
        churn = {},
        spray = {},
        mist = {},
        arms = {}
    };

    for _, v in { -1, 1 } do
        local v672 = v;

        for _, v2 in { -1, 1 } do
            local v673 = v2;

            for _, v3 in { -1, 1 } do
                local v674 = v669 * Vector3.new(v670.X * v672, v670.Y * v673, v670.Z * v3);
                local v675 = v674:Dot(Unit);
                local v676 = v674:Dot(v668);
                local v677 = v674:Dot(v666);
                local math_min_ret = math.min(u671.minF, v675);
                local math_max_ret = math.max(u671.maxF, v675);
                u671.minF = math_min_ret;
                u671.maxF = math_max_ret;
                local math_min_ret2 = math.min(u671.minS, v676);
                local math_max_ret2 = math.max(u671.maxS, v676);
                u671.minS = math_min_ret2;
                u671.maxS = math_max_ret2;
                local math_min_ret3 = math.min(u671.minU, v677);
                local math_max_ret3 = math.max(u671.maxU, v677);
                u671.minU = math_min_ret3;
                u671.maxU = math_max_ret3;
            end;
        end;
    end;

    for _, descendant in p663:GetDescendants() do
        if #u671.engines < 2 and (descendant:IsA("BasePart") and descendant.Name:sub(1, 13) == "EngineRotator") then
            local v678 = CFrame2:PointToObjectSpace(descendant.Position);
            local engines = u671.engines;
            local v679 = {};
            local v680 = v678:Dot(Unit);
            v679.f = math.min(v680, u671.minF);
            v679.s = v678:Dot(v668);
            table.insert(engines, v679);
        end;
    end;

    if #u671.engines == 0 then
        table.insert(u671.engines, {
            f = u671.minF,
            s = (u671.minS + u671.maxS) / 2
        });
    end;

    u671.engineF = 0;
    u671.engineS = 0;

    for _, v in u671.engines do
        u671.engineF = u671.engineF + v.f / #u671.engines;
        u671.engineS = u671.engineS + v.s / #u671.engines;
    end;

    local function point() -- Line: 3185
        -- upvalues: u664 (copy), u671 (copy)
        local Attachment = Instance.new("Attachment");
        Attachment.Name = "BoatFX";
        Attachment.Parent = u664;
        table.insert(u671.made, Attachment);

        return Attachment;
    end;

    for i = 1, 2 do
        local bow = u671.bow;
        local Attachment = Instance.new("Attachment");
        Attachment.Name = "BoatFX";
        Attachment.Parent = u664;
        table.insert(u671.made, Attachment);
        bow[i] = Attachment;
        local spray = u671.spray;
        local v681 = u671.bow[i];
        local ParticleEmitter = Instance.new("ParticleEmitter");
        local v682 = i;

        for i2, v in u572 do
            ParticleEmitter[i2] = v;
        end;

        ParticleEmitter.Enabled = false;
        ParticleEmitter.Rate = 0;
        ParticleEmitter.Parent = v681;
        spray[v682] = ParticleEmitter;
        local mist = u671.mist;
        local v683 = u671.bow[v682];
        local ParticleEmitter2 = Instance.new("ParticleEmitter");

        for i2, v in u573 do
            ParticleEmitter2[i2] = v;
        end;

        ParticleEmitter2.Enabled = false;
        ParticleEmitter2.Rate = 0;
        ParticleEmitter2.Parent = v683;
        mist[v682] = ParticleEmitter2;
        local arm = u671.arm;
        local v684 = {};
        local Attachment2 = Instance.new("Attachment");
        Attachment2.Name = "BoatFX";
        Attachment2.Parent = u664;
        table.insert(u671.made, Attachment2);
        local Attachment3 = Instance.new("Attachment");
        Attachment3.Name = "BoatFX";
        Attachment3.Parent = u664;
        table.insert(u671.made, Attachment3);
        v684[1], v684[2] = Attachment2, Attachment3;
        arm[v682] = v684;
        local Trail = Instance.new("Trail");

        for i2, v in u577 do
            Trail[i2] = v;
        end;

        Trail.Enabled = false;
        Trail.Parent = u664;
        local v685 = u671.arm[v682][2];
        Trail.Attachment0 = u671.arm[v682][1];
        Trail.Attachment1 = v685;
        table.insert(u671.made, Trail);
        u671.arms[v682] = Trail;
    end;

    local v686 = {};
    local Attachment = Instance.new("Attachment");
    Attachment.Name = "BoatFX";
    Attachment.Parent = u664;
    table.insert(u671.made, Attachment);
    local Attachment2 = Instance.new("Attachment");
    Attachment2.Name = "BoatFX";
    Attachment2.Parent = u664;
    table.insert(u671.made, Attachment2);
    v686[1], v686[2] = Attachment, Attachment2;
    u671.wash = v686;
    local Trail = Instance.new("Trail");

    for i, v in u578 do
        Trail[i] = v;
    end;

    Trail.Enabled = false;
    Trail.Parent = u664;
    u671.washTrail = Trail;
    local washTrail = u671.washTrail;
    local v687 = u671.wash[2];
    u671.washTrail.Attachment0 = u671.wash[1];
    washTrail.Attachment1 = v687;
    table.insert(u671.made, u671.washTrail);

    for i in u671.engines do
        local churnPoints = u671.churnPoints;
        local Attachment3 = Instance.new("Attachment");
        Attachment3.Name = "BoatFX";
        Attachment3.Parent = u664;
        table.insert(u671.made, Attachment3);
        churnPoints[i] = Attachment3;
        local churn = u671.churn;
        local v688 = u671.churnPoints[i];
        local ParticleEmitter = Instance.new("ParticleEmitter");

        for i2, v in u574 do
            ParticleEmitter[i2] = v;
        end;

        ParticleEmitter.Enabled = false;
        ParticleEmitter.Rate = 0;
        ParticleEmitter.Parent = v688;
        churn[i] = ParticleEmitter;
    end;

    local Attachment3 = Instance.new("Attachment");
    Attachment3.Name = "BoatFX";
    Attachment3.Parent = u664;
    table.insert(u671.made, Attachment3);
    u671.foamPoint = Attachment3;
    local foamPoint = u671.foamPoint;
    local ParticleEmitter = Instance.new("ParticleEmitter");

    for i, v in u575 do
        ParticleEmitter[i] = v;
    end;

    ParticleEmitter.Enabled = false;
    ParticleEmitter.Rate = 0;
    ParticleEmitter.Parent = foamPoint;
    u671.foam = ParticleEmitter;
    local Attachment4 = Instance.new("Attachment");
    Attachment4.Name = "BoatFX";
    Attachment4.Parent = u664;
    table.insert(u671.made, Attachment4);
    u671.splashPoint = Attachment4;
    local splashPoint = u671.splashPoint;
    local ParticleEmitter2 = Instance.new("ParticleEmitter");

    for i, v in u576 do
        ParticleEmitter2[i] = v;
    end;

    ParticleEmitter2.Enabled = false;
    ParticleEmitter2.Rate = 0;
    ParticleEmitter2.Parent = splashPoint;
    u671.splash = ParticleEmitter2;
    local v689 = u567[p663.Name];
    u671.lapVolume = v689 and (v689.lapVolume or 0.35) or 0.35;
    u671.rushVolume = v689 and (v689.rushVolume or 0.75) or 0.75;
    u671.rushPitch = v689 and (v689.rushPitch or 0.9) or 0.9;
    u671.seat = VehicleSeat;
    u671.passengerSeats = {};
    local v690 = u585.WHEELS[p663.Name];

    if v690 then
        local v691 = p663:FindFirstChild(v690.part);
        local v692 = BoatMain:FindFirstChild(v690.rotator);
        local v693 = nil;

        for _, child in BoatMain:GetChildren() do
            if child:IsA("Motor6D") and child.Part1 == v691 then
                v693 = child;
            end;
        end;

        if v693 and (v692 and v692:IsA("Motor6D")) then
            u671.wheel = {
                angle = 0,
                cfg = v690,
                motor = v693,
                rotator = v692
            };
        end;
    end;

    for _, child in p663:GetChildren() do
        if child:IsA("Seat") then
            table.insert(u671.passengerSeats, child);
        end;
    end;

    u671.tillerCfg = u585.BOATS[p663.Name];
    local v694 = u671.tillerCfg and u671.tillerCfg.handle and p663:FindFirstChild(u671.tillerCfg.handle);
    u671.tiller = v694;
    u671.lapSound = makeLoop(u671, "rbxassetid://9120570874", 6, 60);
    u671.rushSound = makeLoop(u671, v689 and v689.rush or "rbxassetid://9112865277", 10, 120);
    placeBoatPoints(u671, u671.minU + (u671.maxU - u671.minU) * 0.3);

    return u671;
end;

local function applyLevel(p695: any, p696: number) -- Line: 3248
    -- upvalues: seq (copy)
    p695.level = p696;
    local v697 = p696 >= 0;
    local math_max_ret = math.max(p696, 0);

    for i = 1, 2 do
        p695.spray[i].Speed = NumberRange.new(math_max_ret * 6 + 10, math_max_ret * 10 + 14);
        local v698;

        if p695.arms[i].Enabled == v697 then
            v698 = i;
        else
            p695.arms[i].Enabled = v697;
            v698 = i;
        end;
    end;

    if p695.washTrail.Enabled ~= v697 then
        p695.washTrail.Enabled = v697;
    end;

    if v697 then
        local v699 = 0.75 - math_max_ret * 0.45;
        local v700 = 0.6 - math_max_ret * 0.4;

        local function _(p701: number) -- Line: 3264
            -- upvalues: seq (ref)
            return seq(0, 1, 0.03, p701, 0.5, p701 + (1 - p701) * 0.4, 1, 1);
        end;

        p695.arms[1].Transparency = seq(0, 1, 0.03, v699, 0.5, v699 + (1 - v699) * 0.4, 1, 1);
        p695.arms[2].Transparency = seq(0, 1, 0.03, v699, 0.5, v699 + (1 - v699) * 0.4, 1, 1);
        p695.washTrail.Transparency = seq(0, 1, 0.03, v700, 0.5, v700 + (1 - v700) * 0.4, 1, 1);
        local math_clamp_ret = math.clamp(60 / (math_max_ret * 46 + 4), 0.9, 2.2);
        p695.arms[1].Lifetime = math_clamp_ret;
        p695.arms[2].Lifetime = math_clamp_ret;
        p695.washTrail.Lifetime = math_clamp_ret * 0.6;
    end;
end;

local function checkBoatWater(p702: any, p703: number) -- Line: 3278
    -- upvalues: u585 (copy), RaycastParams_new_ret4 (copy), placeBoatPoints (copy), applyLevel (copy), LocalPlayer (copy), setLoop (copy)
    local main = p702.main;

    if p702.tillerCfg then
        local Occupant = p702.seat.Occupant;

        if Occupant ~= p702.driverHumanoid then
            if Occupant then
                u585.setup(p702, Occupant);
            else
                u585.clear(p702);
            end;
        end;
    end;

    local AssemblyLinearVelocity = main.AssemblyLinearVelocity;
    local Magnitude = Vector3.new(AssemblyLinearVelocity.X, 0, AssemblyLinearVelocity.Z).Magnitude;
    local Position = main.Position;
    local v704 = workspace:Raycast(Position + Vector3.new(0, 4, 0), Vector3.new(0, -14, 0), RaycastParams_new_ret4);
    local v705;

    if v704 == nil then
        v705 = false;
    else
        v705 = v704.Material == Enum.Material.Water;
    end;

    if v705 then
        local v706 = v704.Position.Y - Position.Y;

        if math.abs(v706 - p702.waterU) > 0.05 then
            placeBoatPoints(p702, v706);
        end;

        if p702.inWater == false and Magnitude >= 2 then
            local splash = p702.splash;
            local math_floor_ret = math.floor(Magnitude * 2 * p702.rateMult);
            splash:Emit((math.clamp(math_floor_ret, 8, 40)));
        end;
    end;

    p702.inWater = v705;
    p702.speed = Magnitude;
    local v707;

    if v705 then
        v707 = Magnitude >= 4;
    else
        v707 = v705;
    end;

    local v708;

    if v707 then
        local v709 = math.clamp((Magnitude - 4) / 46, 0, 1) * 10 + 0.5;
        v708 = math.floor(v709) / 10;
    else
        v708 = -1;
    end;

    if v708 ~= p702.level then
        applyLevel(p702, v708);
    end;

    local Character = LocalPlayer.Character;

    if Character then
        Character = Character:FindFirstChildOfClass("Humanoid");
    end;

    if Character then
        Character = Character.SeatPart;
    end;

    local v710 = p702.rateMult * (Character and Character.Parent == p702.boat and 0.5 or 1);
    local math_max_ret = math.max(v708, 0);

    for i = 1, 2 do
        local v711 = p702.spray[i];
        local v712 = not v707 and 0 or (math_max_ret * 60 + 20) * v710;
        local v713 = v712 > 0.5;

        if math.abs(v711.Rate - v712) > 1 then
            v711.Rate = v712;
        end;

        if v711.Enabled ~= v713 then
            v711.Enabled = v713;
        end;

        local v714 = p702.mist[i];
        local v715 = not v707 and 0 or (math_max_ret * 10 + 3) * v710;
        local v716 = v715 > 0.5;

        if math.abs(v714.Rate - v715) > 1 then
            v714.Rate = v715;
        end;

        local v717;

        if v714.Enabled == v716 then
            v717 = i;
        else
            v714.Enabled = v716;
            v717 = i;
        end;
    end;

    for _, v in p702.churn do
        local v718 = not v707 and 0 or (math_max_ret * 22 + 8) * v710;
        local v719 = v718 > 0.5;

        if math.abs(v.Rate - v718) > 1 then
            v.Rate = v718;
        end;

        if v.Enabled ~= v719 then
            v.Enabled = v719;
        end;
    end;

    local foam = p702.foam;
    local v720 = not v707 and 0 or math.min(Magnitude / 3, 20) * v710;
    local v721 = v720 > 0.5;

    if math.abs(foam.Rate - v720) > 1 then
        foam.Rate = v720;
    end;

    if foam.Enabled ~= v721 then
        foam.Enabled = v721;
    end;

    if v705 then
        v705 = p702.dist <= 90;
    end;

    local math_clamp_ret = math.clamp(Magnitude / 35, 0, 1);
    setLoop(p702.lapSound, not v705 and 0 or p702.lapVolume * (1 - math_clamp_ret * 0.5), 1);
    setLoop(p702.rushSound, (not v705 or Magnitude < 2) and 0 or p702.rushVolume * math_clamp_ret, p702.rushPitch + math_clamp_ret * 0.25);
    p702.nextCheck = p703 + (Magnitude > 1 and 0.12 or 0.5);
end;

local function stepBoats(p722: number) -- Line: 3337
    -- upvalues: u568 (copy), clearBoat (copy), checkBoatWater (copy), u585 (copy), u569 (ref), RunService (copy)
    local os_clock_ret2 = os.clock();
    local v723 = 1 - math.exp(-p722 * 2.5);

    for i, v in u568 do
        if v.main.Parent and v.motor.Parent then
            if v.nextCheck <= os_clock_ret2 then
                checkBoatWater(v, os_clock_ret2);
            end;

            if v.dist <= 120 then
                u585.stepPassengers(v, p722);
                u585.stepWheel(v, p722);
            end;

            local v724;

            if v.inWater == true then
                v724 = v.dist <= 120;
            else
                v724 = false;
            end;

            local v725 = v724 and v.speed < 6 and 1 or 0;

            if v.rock ~= v725 then
                local v726 = v.rock + math.sign(v725 - v.rock) * p722 / 1.5;
                v.rock = math.clamp(v726, 0, 1);
            end;

            local v727 = not v724 and 0 or -math.clamp(v.main.AssemblyAngularVelocity.Y / 0.6, -1, 1) * 0.061086523819801536 * math.clamp(v.speed / 25, 0, 1);
            v.lean = v.lean + (v727 - v.lean) * v723;

            if v727 == 0 and math.abs(v.lean) < 0.0001 then
                v.lean = 0;
            end;

            local v728 = v.main.ReceiveAge == 0;
            local v729, v730, v731, v732;

            if v.rock <= 0 and v.lean == 0 or v728 then
                if v.rocked then
                    v.motor.Transform = CFrame.identity;
                    v.rocked = false;
                end;

                if v.rock <= 0 and v.lean == 0 then
                    if v.swaying then
                        v.swaying = false;
                        v.swayUpSent = nil;
                        v.boat:SetAttribute("SwayUp", nil);
                    end;
                else
                    v729 = v.lean + 0.020943951023931952 * v.rock * math.sin(os_clock_ret2 * 6.283185307179586 / 4.3 + v.phase1);
                    v730 = 0.010471975511965976 * v.rock * math.sin(os_clock_ret2 * 6.283185307179586 / 6.1 + v.phase2);
                    v731 = CFrame.fromAxisAngle(v.fwd, v729) * CFrame.fromAxisAngle(v.side, v730);

                    if v728 then
                        v.swaying = true;
                        v732 = v.main.CFrame:VectorToWorldSpace(v731:VectorToWorldSpace(v.up));

                        if not v.swayUpSent or (v732 - v.swayUpSent).Magnitude > 0.0002 then
                            v.swayUpSent = v732;
                            v.boat:SetAttribute("SwayUp", v732);
                        end;
                    else
                        if v.swaying then
                            v.swaying = false;
                            v.swayUpSent = nil;
                            v.boat:SetAttribute("SwayUp", nil);
                        end;

                        v.motor.Transform = v.c0Inv * v.pivot * v731 * v.pivotInv * v.c0;
                        v.rocked = true;
                    end;
                end;
            else
                v729 = v.lean + 0.020943951023931952 * v.rock * math.sin(os_clock_ret2 * 6.283185307179586 / 4.3 + v.phase1);
                v730 = 0.010471975511965976 * v.rock * math.sin(os_clock_ret2 * 6.283185307179586 / 6.1 + v.phase2);
                v731 = CFrame.fromAxisAngle(v.fwd, v729) * CFrame.fromAxisAngle(v.side, v730);

                if v728 then
                    v.swaying = true;
                    v732 = v.main.CFrame:VectorToWorldSpace(v731:VectorToWorldSpace(v.up));

                    if not v.swayUpSent or (v732 - v.swayUpSent).Magnitude > 0.0002 then
                        v.swayUpSent = v732;
                        v.boat:SetAttribute("SwayUp", v732);
                    end;
                else
                    if v.swaying then
                        v.swaying = false;
                        v.swayUpSent = nil;
                        v.boat:SetAttribute("SwayUp", nil);
                    end;

                    v.motor.Transform = v.c0Inv * v.pivot * v731 * v.pivotInv * v.c0;
                    v.rocked = true;
                end;
            end;
        else
            clearBoat(i);
        end;
    end;

    if next(u568) == nil and u569 then
        u569 = false;
        RunService:UnbindFromRenderStep("BoatFX");

        if u585.afterAnimation then
            u585.afterAnimation:Disconnect();
            u585.afterAnimation = nil;
        end;
    end;
end;

local function scanBoats() -- Line: 3417
    -- upvalues: u568 (copy), clearBoat (copy), CollectionService3 (copy), buildBoat (copy), u569 (ref), RunService (copy), stepBoats (copy), u585 (copy)
    local workspace_CurrentCamera2 = workspace.CurrentCamera;

    if not workspace_CurrentCamera2 then
        return;
    end;

    local Position = workspace_CurrentCamera2.CFrame.Position;

    for i, v in u568 do
        local Magnitude = (v.main.Position - Position).Magnitude;

        if Magnitude > 220 or not i:IsDescendantOf(workspace) then
            clearBoat(i);
        else
            v.rateMult = Magnitude <= 90 and 1 or 0.5;
            v.dist = Magnitude;
        end;
    end;

    for _, v in CollectionService3:GetTagged("Boat") do
        if not u568[v] and v:IsDescendantOf(workspace) then
            local v733 = v.PrimaryPart or v:FindFirstChild("Main");

            if v733 and (v733:IsA("BasePart") and (v733.Position - Position).Magnitude <= 220) then
                local v734 = buildBoat(v);

                if v734 then
                    v734.dist = (v733.Position - Position).Magnitude;
                    v734.rateMult = v734.dist <= 90 and 1 or 0.5;
                end;

                u568[v] = v734;
            end;
        end;
    end;

    if next(u568) ~= nil and not u569 then
        u569 = true;
        RunService:BindToRenderStep("BoatFX", Enum.RenderPriority.Camera.Value - 1, function(p735) -- Line: 3444
            -- upvalues: stepBoats (ref)
            pcall(stepBoats, p735);
        end);

        if not u585.afterAnimation then
            u585.afterAnimation = RunService.Stepped:Connect(function(p736, p737) -- Line: 3448
                -- upvalues: u585 (ref)
                pcall(u585.reapply, p737);
            end);
        end;
    end;
end;

task.spawn(function() -- Line: 3455
    -- upvalues: scanBoats (copy)
    while true do
        pcall(scanBoats);
        task.wait(0.5);
    end;
end);
local CollectionService4 = game:GetService("CollectionService");
local u738 = {};

local function riderTags() -- Line: 3469
    -- upvalues: LocalPlayer (copy), CollectionService4 (copy)
    local v739 = {};
    local Character = LocalPlayer.Character;

    if Character then
        Character = Character:FindFirstChildOfClass("Humanoid");
    end;

    if Character then
        if Character.Health > 0 then
            Character = Character.SeatPart;
        else
            Character = false;
        end;
    end;

    local v740;

    if Character then
        if Character.Name == "VehicleSeat" then
            v740 = Character.Parent;
        else
            v740 = false;
        end;
    else
        v740 = Character;
    end;

    if not (v740 and CollectionService4:HasTag(v740, "Flycopter")) then
        return v739;
    end;

    for _, descendant in v740:GetDescendants() do
        if descendant ~= Character and descendant:IsA("Seat") then
            local Occupant = descendant.Occupant;
            local v741 = Occupant and Occupant.Parent and Occupant.Parent:FindFirstChild("NameTag");

            if v741 and v741:IsA("BillboardGui") then
                v739[v741] = true;
            end;
        end;
    end;

    return v739;
end;

task.spawn(function() -- Line: 3489
    -- upvalues: riderTags (copy), u738 (copy)
    while true do
        pcall(function() -- Line: 3491
            -- upvalues: riderTags (ref), u738 (ref)
            local v742 = riderTags();

            for i in u738 do
                if not v742[i] then
                    if i.Parent then
                        i.Enabled = true;
                    end;

                    u738[i] = nil;
                end;
            end;

            for i in v742 do
                if not u738[i] and i.Enabled then
                    i.Enabled = false;
                    u738[i] = true;
                end;
            end;
        end);
        task.wait(0.2);
    end;
end);
PlayerGui.ChildAdded:Connect(u149);
task.defer(function() -- Line: 3517
    -- upvalues: PlayerGui (copy), u149 (copy)
    for _, child in pairs(PlayerGui:GetChildren()) do
        u149(child);
    end;
end);
local v743 = false;

while task.wait() do
    u42 = math.random(1, 1000000000);

    if not v743 then
        local Character = LocalPlayer.Character;

        if Character and Character.Parent == workspace then
            v109(Character);
            LocalPlayer.CharacterAdded:Connect(v109);
            v743 = true;
        end;
    end;
end;