-- ReplicatedStorage.Modules.Client.SoundModule
-- Decompiled with Potassium's decompiler.

local Sounds = game:GetService("ReplicatedStorage"):WaitForChild("Sounds");

return {
    PlaySound = function(p1) -- Line: 13
        -- upvalues: Sounds (copy)
        local v2 = Sounds:FindFirstChild(p1);

        if v2 then
            v2:Play();
        end;
    end
};