-- Players.Togglewidget0157.PlayerGui.MainMenu.MainMenuController
-- Decompiled with Potassium's decompiler.

game:GetService("ReplicatedStorage");
local UserInputService = game:GetService("UserInputService");
local GamepadService = game:GetService("GamepadService");
local Players = game:GetService("Players");
local PreferredInputController = Players.LocalPlayer:WaitForChild("PlayerScripts"):WaitForChild("PreferredInputController");
local script_Parent = script.Parent;
local u1 = nil;

local function _() -- Line: 26
    -- upvalues: PreferredInputController (copy)
    local v2 = PreferredInputController and PreferredInputController:GetAttribute("PreferredInput") == "Gamepad";

    return v2;
end;

local function u3() -- Line: 32
    -- upvalues: Players (copy), script_Parent (copy)
    local Main = Players.LocalPlayer.PlayerGui:FindFirstChild("Main");

    if Main then
        Main = Main:FindFirstChild("ShopInventoryFrame");
    end;

    if Main then
        Main = Main:FindFirstChild("Settings");
    end;

    if Main then
        Main = Main:FindFirstChild("ChangeHotkey");
    end;

    local Enabled = script_Parent.Enabled;

    if Enabled then
        if Main == nil then
            Enabled = false;
        else
            Enabled = Main.Visible;
        end;
    end;

    return Enabled;
end;

local function _() -- Line: 41
    -- upvalues: Players (copy)
    local Character = Players.LocalPlayer.Character;

    if Character then
        Character = Character:FindFirstChild("InventoryController");
    end;

    local v4;

    if Character == nil then
        v4 = false;
    else
        v4 = Character:GetAttribute("CurOpen") == "Knowledge";
    end;

    return v4;
end;

local function u9(p5) -- Line: 48
    -- upvalues: Players (copy), script_Parent (copy), UserInputService (copy), PreferredInputController (copy), GamepadService (copy)
    if p5 then
        local Character = Players.LocalPlayer.Character;

        if Character then
            Character = Character:FindFirstChild("InventoryController");
        end;

        local v6;

        if Character == nil then
            v6 = false;
        else
            v6 = Character:GetAttribute("CurOpen") == "Knowledge";
        end;

        if v6 then
            return;
        end;
    end;

    script_Parent.Enabled = p5;
    local v7;

    if p5 then
        v7 = Enum.MouseBehavior.Default;
    else
        v7 = Enum.MouseBehavior.LockCenter;
    end;

    UserInputService.MouseBehavior = v7;
    UserInputService.MouseIconEnabled = p5;

    if p5 then
        local v8 = PreferredInputController and PreferredInputController:GetAttribute("PreferredInput") == "Gamepad";

        if v8 then
            pcall(function() -- Line: 55
                -- upvalues: GamepadService (ref)
                GamepadService:EnableGamepadCursor(nil);
            end);
        end;
    else
        pcall(function() -- Line: 58
            -- upvalues: GamepadService (ref)
            GamepadService:DisableGamepadCursor();
        end);
    end;
end;

local function u10() -- Line: 64
    -- upvalues: u9 (copy), script_Parent (copy), UserInputService (copy)
    u9(not script_Parent.Enabled);

    while script_Parent.Enabled do
        UserInputService.MouseBehavior = Enum.MouseBehavior.Default;
        UserInputService.MouseIconEnabled = true;
        task.wait();
    end;
end;

UserInputService.InputBegan:Connect(function(p11) -- Line: 73
    -- upvalues: UserInputService (copy), u3 (copy), u10 (copy), Players (copy), script_Parent (copy), GamepadService (copy), u1 (ref), PreferredInputController (copy)
    if UserInputService:GetFocusedTextBox() then
        return;
    end;

    if u3() then
        return;
    end;

    local UserInputType = p11.UserInputType;

    if UserInputType == Enum.UserInputType.Keyboard then
        if p11.KeyCode == Enum.KeyCode.P then
            u10();
        end;
    elseif UserInputType == Enum.UserInputType.Gamepad1 then
        local KeyCode = p11.KeyCode;

        if KeyCode == Enum.KeyCode.DPadUp then
            local v12 = Players.LocalPlayer.Character and Players.LocalPlayer.Character:FindFirstChild("Humanoid");

            if v12 and v12.Health <= 0 then
                return;
            end;

            if not script_Parent.Enabled then
                u1 = tick();
                task.delay(0.9, function() -- Line: 91
                    -- upvalues: u1 (ref), Players (ref), script_Parent (ref), UserInputService (ref), PreferredInputController (ref), GamepadService (ref)
                    if u1 and tick() - u1 >= 0.85 then
                        local Character = Players.LocalPlayer.Character;

                        if Character then
                            Character = Character:FindFirstChild("InventoryController");
                        end;

                        local v13;

                        if Character == nil then
                            v13 = false;
                        else
                            v13 = Character:GetAttribute("CurOpen") == "Knowledge";
                        end;

                        if not v13 then
                            script_Parent.Enabled = true;
                            UserInputService.MouseBehavior = Enum.MouseBehavior.Default;
                            UserInputService.MouseIconEnabled = true;
                            local v14 = PreferredInputController and PreferredInputController:GetAttribute("PreferredInput") == "Gamepad";

                            if v14 then
                                pcall(function() -- Line: 55
                                    -- upvalues: GamepadService (ref)
                                    GamepadService:EnableGamepadCursor(nil);
                                end);
                            end;
                        end;

                        u1 = nil;

                        while script_Parent.Enabled do
                            UserInputService.MouseBehavior = Enum.MouseBehavior.Default;
                            UserInputService.MouseIconEnabled = true;
                            task.wait();
                        end;
                    end;
                end);

                return;
            end;

            script_Parent.Enabled = false;
            UserInputService.MouseBehavior = Enum.MouseBehavior.LockCenter;
            UserInputService.MouseIconEnabled = false;
            pcall(function() -- Line: 58
                -- upvalues: GamepadService (ref)
                GamepadService:DisableGamepadCursor();
            end);

            return;
        end;

        if KeyCode == Enum.KeyCode.ButtonB and script_Parent.Enabled then
            script_Parent.Enabled = false;
            UserInputService.MouseBehavior = Enum.MouseBehavior.LockCenter;
            UserInputService.MouseIconEnabled = false;
            pcall(function() -- Line: 58
                -- upvalues: GamepadService (ref)
                GamepadService:DisableGamepadCursor();
            end);
        end;
    end;
end);
UserInputService.InputEnded:Connect(function(p15) -- Line: 109
    -- upvalues: u1 (ref)
    if p15.UserInputType ~= Enum.UserInputType.Gamepad1 then
        return;
    end;

    if p15.KeyCode == Enum.KeyCode.DPadUp then
        u1 = nil;
    end;
end);
script:WaitForChild("MobileMenu").Event:Connect(function(p16) -- Line: 119
    -- upvalues: u3 (copy), u10 (copy)
    if p16 == false then
        return;
    end;

    if u3() then
        return;
    end;

    u10();
end);
script_Parent.Enabled = false;
UserInputService.MouseBehavior = Enum.MouseBehavior.LockCenter;
UserInputService.MouseIconEnabled = false;
pcall(function() -- Line: 58
    -- upvalues: GamepadService (copy)
    GamepadService:DisableGamepadCursor();
end);
PreferredInputController:GetAttributeChangedSignal("PreferredInput"):Connect(function() -- Line: 127
    -- upvalues: script_Parent (copy), PreferredInputController (copy), GamepadService (copy)
    if not script_Parent.Enabled then
        return;
    end;

    local v17 = PreferredInputController and PreferredInputController:GetAttribute("PreferredInput") == "Gamepad";

    if v17 then
        pcall(function() -- Line: 130
            -- upvalues: GamepadService (ref)
            GamepadService:EnableGamepadCursor(nil);
        end);

        return;
    end;

    pcall(function() -- Line: 132
        -- upvalues: GamepadService (ref)
        GamepadService:DisableGamepadCursor();
    end);
end);