-- Players.Togglewidget0157.PlayerScripts.CharacterCleanupController
-- Decompiled with Potassium's decompiler.

local LocalPlayer = game:GetService("Players").LocalPlayer;
local Character = LocalPlayer.Character;
LocalPlayer.CharacterAdded:Connect(function(p1) -- Line: 33
    -- upvalues: Character (ref), LocalPlayer (copy)
    if Character and Character ~= p1 then
        local u2 = Character;
        task.delay(5, function() -- Line: 22
            -- upvalues: u2 (copy), LocalPlayer (ref)
            if u2.Parent == nil and u2 ~= LocalPlayer.Character then
                u2:Destroy();
            end;
        end);
    end;

    Character = p1;
end);
LocalPlayer.CharacterRemoving:Connect(function(u3: userdata) -- Line: 21
    -- upvalues: LocalPlayer (copy)
    task.delay(5, function() -- Line: 22
        -- upvalues: u3 (copy), LocalPlayer (ref)
        if u3.Parent == nil and u3 ~= LocalPlayer.Character then
            u3:Destroy();
        end;
    end);
end);