-- ReplicatedStorage.Modules.Client.PlatformInfo
-- Decompiled with Potassium's decompiler.

local Players = game:GetService("Players");
local ReplicatedStorage = game:GetService("ReplicatedStorage");
local UserInputService = game:GetService("UserInputService");
local GuiService = game:GetService("GuiService");
local u4 = {
    CHECK_EVERY = 3,
    Messages = {
        Mobile = "This server is for mobile players only.",
        Console = "This server is for console players only.",
        KeyboardMouse = "Cannot join server with a keyboard or mouse connected."
    },

    Read = function() -- Line: 31, Name: Read
        -- upvalues: GuiService (copy), UserInputService (copy)
        local v1 = GuiService:IsTenFootInterface();
        local TouchEnabled = UserInputService.TouchEnabled;
        local v2 = UserInputService.KeyboardEnabled or UserInputService.MouseEnabled;
        local v3 = v1 and "Console" or (TouchEnabled and "Mobile" or "PC");

        return {
            Device = v3,
            Platform = v2 and "PC" or v3,
            KeyboardMouse = v2,
            TenFoot = v1,
            Touch = TouchEnabled,
            Keyboard = UserInputService.KeyboardEnabled,
            Mouse = UserInputService.MouseEnabled
        };
    end
};

function u4.JoinProblem(p5: string?) -- Line: 47
    -- upvalues: Players (copy), u4 (copy)
    if p5 ~= "Mobile" and p5 ~= "Console" then
        return nil;
    end;

    if Players.LocalPlayer:GetAttribute("PlatformExempt") == true then
        return nil;
    end;

    local v6 = u4.Read();

    if v6.Platform == p5 then
        return nil;
    end;

    if v6.Device == p5 then
        return u4.Messages.KeyboardMouse;
    end;

    return u4.Messages[p5];
end;

local u7 = false;

function u4.Report() -- Line: 57
    -- upvalues: u7 (ref), ReplicatedStorage (copy), u4 (copy), UserInputService (copy)
    if u7 then
        return;
    end;

    u7 = true;
    local PlatformReport = ReplicatedStorage:WaitForChild("Remotes"):WaitForChild("PlatformReport", 60);

    if not PlatformReport then
        return;
    end;

    local u8 = nil;

    local function Send() -- Line: 63
        -- upvalues: u4 (ref), u8 (ref), PlatformReport (copy)
        local v9 = u4.Read();
        local v10 = `{v9.TenFoot}{v9.Touch}{v9.Keyboard}{v9.Mouse}`;

        if v10 == u8 then
            return;
        end;

        u8 = v10;
        PlatformReport:FireServer(v9.TenFoot, v9.Touch, v9.Keyboard, v9.Mouse);
    end;

    local v11 = u4.Read();
    local v12 = `{v11.TenFoot}{v11.Touch}{v11.Keyboard}{v11.Mouse}`;

    if v12 ~= u8 then
        u8 = v12;
        PlatformReport:FireServer(v11.TenFoot, v11.Touch, v11.Keyboard, v11.Mouse);
    end;

    for _, v in { "TouchEnabled", "KeyboardEnabled", "MouseEnabled" } do
        local success, result = pcall(UserInputService.GetPropertyChangedSignal, UserInputService, v);

        if success then
            result:Connect(function() -- Line: 73
                -- upvalues: u4 (ref), u8 (ref), PlatformReport (copy)
                task.wait(0.6);
                local v13 = u4.Read();
                local v14 = `{v13.TenFoot}{v13.Touch}{v13.Keyboard}{v13.Mouse}`;

                if v14 == u8 then
                    return;
                end;

                u8 = v14;
                PlatformReport:FireServer(v13.TenFoot, v13.Touch, v13.Keyboard, v13.Mouse);
            end);
        end;
    end;

    task.spawn(function() -- Line: 75
        -- upvalues: u4 (ref), u8 (ref), PlatformReport (copy)
        local v15 = 0;

        while true do
            task.wait(u4.CHECK_EVERY);
            v15 = v15 + 1;

            if v15 % 10 == 0 then
                u8 = nil;
            end;

            local v16 = u4.Read();
            local v17 = `{v16.TenFoot}{v16.Touch}{v16.Keyboard}{v16.Mouse}`;

            if v17 ~= u8 then
                u8 = v17;
                PlatformReport:FireServer(v16.TenFoot, v16.Touch, v16.Keyboard, v16.Mouse);
            end;
        end;
    end);
end;

return u4;