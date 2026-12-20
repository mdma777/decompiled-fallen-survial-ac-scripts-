-- Players.Togglewidget0157.PlayerScripts.CameraController
-- Decompiled with Potassium's decompiler.

local Players = game:GetService("Players");
local TweenService = game:GetService("TweenService");
local RunService = game:GetService("RunService");
local LocalPlayer = Players.LocalPlayer;
local PlayerScripts = LocalPlayer:WaitForChild("PlayerScripts");
local workspace_CurrentCamera = workspace.CurrentCamera;
local CameraFolder = workspace:WaitForChild("CameraFolder");
local SceneController = PlayerScripts:WaitForChild("SceneController");
local UpdateScene = SceneController:WaitForChild("UpdateScene");
local PauseScene = SceneController:WaitForChild("PauseScene");
local ResumeScene = SceneController:WaitForChild("ResumeScene");
local u1 = nil;
local u2 = nil;
local u3 = false;
local u4 = nil;
workspace_CurrentCamera.CameraType = Enum.CameraType.Scriptable;
workspace_CurrentCamera.FieldOfView = 65;

local function DisableMove(p5: userdata) -- Line: 29
    if not p5 then
        return;
    end;

    local Humanoid = p5:FindFirstChild("Humanoid");

    if not Humanoid then
        return;
    end;

    Humanoid.WalkSpeed = 0;
end;

local function UpdateCameraCFrame(p6: userdata) -- Line: 36
    -- upvalues: workspace_CurrentCamera (copy)
    workspace_CurrentCamera.CFrame = p6.CFrame;
end;

local function UpdateCameraReference(p7: number) -- Line: 40
    -- upvalues: u3 (ref), CameraFolder (copy), workspace_CurrentCamera (copy), TweenService (copy), u1 (ref), u2 (ref), RunService (copy), UpdateScene (copy)
    if not p7 then
        return;
    end;

    if u3 then
        return;
    end;

    local v8 = CameraFolder:FindFirstChild("CameraReference" .. p7);

    if not v8 then
        return;
    end;

    local v9 = v8:FindFirstChild("1");
    local v10 = v8:FindFirstChild("2");

    if not (v9 and v10) then
        return;
    end;

    local CameraPart = v8:FindFirstChild("CameraPart");

    if not CameraPart then
        return;
    end;

    CameraPart.CFrame = v9.CFrame;
    workspace_CurrentCamera.CFrame = CameraPart.CFrame;
    local v11 = TweenService:Create(CameraPart, TweenInfo.new(30, Enum.EasingStyle.Linear, Enum.EasingDirection.Out, 0, false), {
        CFrame = v10.CFrame
    });
    u1 = v11;
    u2 = CameraPart;
    v11.Completed:Connect(function() -- Line: 61
        -- upvalues: RunService (ref), UpdateScene (ref)
        RunService:UnbindFromRenderStep("UpdateCamera");
        print("move to next scene");
        UpdateScene:Fire();
    end);
    v11:Play();
    RunService:BindToRenderStep("UpdateCamera", Enum.RenderPriority.Camera.Value - 1, function() -- Line: 69
        -- upvalues: workspace_CurrentCamera (ref), CameraPart (copy)
        workspace_CurrentCamera.CFrame = CameraPart.CFrame;
    end);
end;

local Character = LocalPlayer.Character;
local v12 = Character and Character:FindFirstChild("Humanoid");

if v12 then
    v12.WalkSpeed = 0;
end;

LocalPlayer.CharacterAdded:Connect(function() -- Line: 76
    -- upvalues: Character (copy)
    local v13 = Character;

    if not v13 then
        return;
    end;

    local Humanoid = v13:FindFirstChild("Humanoid");

    if not Humanoid then
        return;
    end;

    Humanoid.WalkSpeed = 0;
end);
UpdateCameraReference(SceneController:GetAttribute("SceneNumber"));
SceneController:GetAttributeChangedSignal("SceneNumber"):Connect(function() -- Line: 82
    -- upvalues: SceneController (copy), UpdateCameraReference (copy)
    UpdateCameraReference((SceneController:GetAttribute("SceneNumber")));
end);
PauseScene.Event:Connect(function() -- Line: 88
    -- upvalues: u3 (ref), u4 (ref), workspace_CurrentCamera (copy), u1 (ref), RunService (copy)
    if not u3 then
        u4 = workspace_CurrentCamera.FieldOfView;
        workspace_CurrentCamera.FieldOfView = 70;
    end;

    u3 = true;

    if u1 then
        u1:Pause();
    end;

    RunService:UnbindFromRenderStep("UpdateCamera");
end);
ResumeScene.Event:Connect(function() -- Line: 101
    -- upvalues: u3 (ref), u4 (ref), workspace_CurrentCamera (copy), u2 (ref), RunService (copy), u1 (ref)
    if u3 and u4 then
        workspace_CurrentCamera.FieldOfView = u4;
        u4 = nil;
    end;

    u3 = false;

    if u2 then
        RunService:BindToRenderStep("UpdateCamera", Enum.RenderPriority.Camera.Value - 1, function() -- Line: 108
            -- upvalues: workspace_CurrentCamera (ref), u2 (ref)
            workspace_CurrentCamera.CFrame = u2.CFrame;
        end);
    end;

    if u1 then
        u1:Play();
    end;
end);