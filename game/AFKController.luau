-- Players.Togglewidget0157.PlayerScripts.AFKController
-- Decompiled with Potassium's decompiler.

local Players = game:GetService("Players");
local ReplicatedStorage = game:GetService("ReplicatedStorage");
local LocalPlayer = Players.LocalPlayer;
local Modules = ReplicatedStorage:WaitForChild("Modules");
local u1 = require(Modules:WaitForChild("AssetContainer"))();
LocalPlayer.Idled:Connect(function(p2: number) -- Line: 32
    -- upvalues: u1 (copy)
    local Attribute = script:GetAttribute("AFKMinutes");

    if p2 < (type(Attribute) ~= "number" and 19 or Attribute) * 60 - 10 then
        return;
    end;

    u1("Fire", ")\143\1\179j\192\223\223\228\146H\225\1363\130\134s*\1400", "\230enD,\223`qSZ\246,\227\207\224\1,r\200\174", p2);
end);