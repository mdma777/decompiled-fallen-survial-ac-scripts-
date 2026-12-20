-- Players.Togglewidget0157.PlayerScripts.LightingController
-- Decompiled with Potassium's decompiler.

local Lighting = game:GetService("Lighting");
local ReplicatedStorage = game:GetService("ReplicatedStorage");
local Players = game:GetService("Players");
local Client = ReplicatedStorage:WaitForChild("Modules"):WaitForChild("Client");
local SceneController = Players.LocalPlayer:WaitForChild("PlayerScripts"):WaitForChild("SceneController");
local SceneLightingModule = Client:WaitForChild("SceneLightingModule");
local SceneLightingModule2 = require(Client:WaitForChild("SceneLightingModule"));

function AssignLightingIndex(p1: number)
    -- upvalues: SceneLightingModule (copy), Lighting (copy), SceneLightingModule2 (copy)
    if not p1 then
        return;
    end;

    local v2 = SceneLightingModule[p1];

    if not v2 then
        return;
    end;

    for _, child in Lighting:GetChildren() do
        child:Destroy();
    end;

    for _, child in v2:GetChildren() do
        child:Clone().Parent = Lighting;
    end;

    for i, v in SceneLightingModule2[p1] do
        Lighting[i] = v;
    end;
end;

shared.AssignLightingIndex = AssignLightingIndex;
AssignLightingIndex(SceneController:GetAttribute("SceneNumber"));
SceneController:GetAttributeChangedSignal("SceneNumber"):Connect(function() -- Line: 46
    -- upvalues: SceneController (copy)
    local Attribute = SceneController:GetAttribute("SceneNumber");
    AssignLightingIndex(Attribute);
end);