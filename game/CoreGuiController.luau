-- Players.Togglewidget0157.PlayerScripts.CoreGuiController
-- Decompiled with Potassium's decompiler.

game:GetService("StarterGui"):SetCoreGuiEnabled(Enum.CoreGuiType.All, false);
local PlayerGui = game:GetService("Players").LocalPlayer:WaitForChild("PlayerGui");
task.spawn(function() -- Line: 13
    -- upvalues: PlayerGui (copy)
    local TouchGui = PlayerGui:WaitForChild("TouchGui", 30);

    if not TouchGui then
        return;
    end;

    local TouchControlFrame = TouchGui:WaitForChild("TouchControlFrame", 10);

    if not TouchControlFrame then
        return;
    end;

    local JumpButton = TouchControlFrame:WaitForChild("JumpButton", 10);

    if not JumpButton then
        return;
    end;

    JumpButton.Visible = false;
    JumpButton:GetPropertyChangedSignal("Visible"):Connect(function() -- Line: 21
        -- upvalues: JumpButton (copy)
        if JumpButton.Visible then
            JumpButton.Visible = false;
        end;
    end);
end);