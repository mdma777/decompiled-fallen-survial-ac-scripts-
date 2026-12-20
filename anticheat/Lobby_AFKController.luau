-- Players.Togglewidget0157.PlayerScripts.AFKController
-- Decompiled with Potassium's decompiler.

local Players = game:GetService("Players");
local AFKReport = game:GetService("ReplicatedStorage"):WaitForChild("Remotes"):WaitForChild("AFKReport");
Players.LocalPlayer.Idled:Connect(function(p1: number) -- Line: 19
    -- upvalues: AFKReport (copy)
    local Attribute = script:GetAttribute("AFKMinutes");

    if p1 < (type(Attribute) ~= "number" and 19 or Attribute) * 60 - 10 then
        return;
    end;

    AFKReport:FireServer(p1);
end);