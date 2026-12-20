-- Players.Togglewidget0157.PlayerScripts.PreferredInputController
-- Decompiled with Potassium's decompiler.

local UserInputService = game:GetService("UserInputService");
local ReplicatedStorage = game:GetService("ReplicatedStorage");
local SettingsModule = require(ReplicatedStorage:WaitForChild("Modules"):WaitForChild("SettingsModule"));
script:SetAttribute("JoystickDeadzone", SettingsModule.GetSetting("Gamepad", "Joystick Deadzone") or 0.225);
ReplicatedStorage:GetAttributeChangedSignal("Settings"):Connect(function() -- Line: 13
    -- upvalues: SettingsModule (copy)
    script:SetAttribute("JoystickDeadzone", SettingsModule.GetSetting("Gamepad", "Joystick Deadzone") or 0.225);
end);
local u1 = "KeyboardAndMouse";
script:SetAttribute("PreferredInput", "KeyboardAndMouse");
script:SetAttribute("IsPlayStation", false);

local function RefreshPlayStation() -- Line: 27
    -- upvalues: UserInputService (copy)
    if #UserInputService:GetConnectedGamepads() == 0 then
        return;
    end;

    local v2 = UserInputService:GetStringForKeyCode(Enum.KeyCode.ButtonA) == "ButtonCross";

    if script:GetAttribute("IsPlayStation") ~= v2 then
        script:SetAttribute("IsPlayStation", v2);
    end;
end;

RefreshPlayStation();
UserInputService.GamepadConnected:Connect(RefreshPlayStation);
UserInputService.GamepadDisconnected:Connect(RefreshPlayStation);
script:SetAttribute("IsTouchDevice", false);
local u3 = false;

local function _() -- Line: 43
    -- upvalues: u3 (ref)
    if u3 then
        return;
    end;

    u3 = true;
    script:SetAttribute("IsTouchDevice", true);
end;

if UserInputService.PreferredInput == Enum.PreferredInput.Touch then
    if not u3 then
        u3 = true;
        script:SetAttribute("IsTouchDevice", true);
    end;

    script:SetAttribute("PreferredInput", "Touch");
    u1 = "Touch";
end;

game:GetService("Players").LocalPlayer.CharacterAdded:Connect(function() -- Line: 55
    -- upvalues: u1 (ref), u3 (ref), UserInputService (copy), RefreshPlayStation (copy)
    u1 = u3 and UserInputService.PreferredInput == Enum.PreferredInput.Touch and "Touch" or "KeyboardAndMouse";
    script:SetAttribute("PreferredInput", u1);
    RefreshPlayStation();
end);
UserInputService.InputBegan:Connect(function(p4) -- Line: 64
    -- upvalues: RefreshPlayStation (copy), UserInputService (copy), u3 (ref), u1 (ref)
    if p4.UserInputType == Enum.UserInputType.Gamepad1 then
        RefreshPlayStation();

        if p4.KeyCode == Enum.KeyCode.Thumbstick1 or p4.KeyCode == Enum.KeyCode.Thumbstick2 then
            local Position = p4.Position;
            local v5 = script:GetAttribute("JoystickDeadzone") or 0.225;

            if math.abs(Position.X) < v5 and math.abs(Position.Y) < v5 then
                return;
            end;
        end;
    end;

    local PreferredInput = UserInputService.PreferredInput;
    local v6 = nil;

    if PreferredInput == Enum.PreferredInput.Gamepad then
        v6 = "Gamepad";
    elseif PreferredInput == Enum.PreferredInput.KeyboardAndMouse then
        v6 = "KeyboardAndMouse";
    elseif PreferredInput == Enum.PreferredInput.Touch then
        v6 = "Touch";

        if not u3 then
            u3 = true;
            script:SetAttribute("IsTouchDevice", true);
        end;
    end;

    if not v6 then
        return;
    end;

    if v6 == u1 then
        return;
    end;

    u1 = v6;
    script:SetAttribute("PreferredInput", v6);

    if v6 == "Gamepad" then
        RefreshPlayStation();
        UserInputService.MouseIconEnabled = false;
        UserInputService.MouseBehavior = Enum.MouseBehavior.LockCenter;
    end;
end);
UserInputService:GetPropertyChangedSignal("PreferredInput"):Connect(function() -- Line: 104
    -- upvalues: u3 (ref), UserInputService (copy), u1 (ref)
    if not u3 then
        return;
    end;

    local PreferredInput = UserInputService.PreferredInput;
    local v7 = PreferredInput == Enum.PreferredInput.Touch and "Touch" or (PreferredInput == Enum.PreferredInput.Gamepad and "Gamepad" or (PreferredInput == Enum.PreferredInput.KeyboardAndMouse and "KeyboardAndMouse" or false));

    if not v7 or v7 == u1 then
        return;
    end;

    u1 = v7;
    script:SetAttribute("PreferredInput", v7);
end);
UserInputService.InputChanged:Connect(function(p8: userdata) -- Line: 115
    -- upvalues: u1 (ref), RefreshPlayStation (copy)
    if p8.UserInputType ~= Enum.UserInputType.Gamepad1 then
        return;
    end;

    if p8.KeyCode ~= Enum.KeyCode.Thumbstick1 and p8.KeyCode ~= Enum.KeyCode.Thumbstick2 then
        return;
    end;

    local Position = p8.Position;
    local X = Position.X;
    local Y = Position.Y;
    local v9 = script:GetAttribute("JoystickDeadzone") or 0.225;

    if v9 < X or (X < -v9 or (v9 < Y or Y < -v9)) then
        if u1 ~= "Gamepad" then
            RefreshPlayStation();
        end;

        u1 = "Gamepad";
        script:SetAttribute("PreferredInput", "Gamepad");
    end;
end);