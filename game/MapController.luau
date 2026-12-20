-- Players.Togglewidget0157.PlayerScripts.MapController
-- Decompiled with Potassium's decompiler.

local Players = game:GetService("Players");
local MapRender = game:GetService("ReplicatedStorage"):WaitForChild("MapRender");
local MapRenderClient = require(MapRender:WaitForChild("MapRenderClient"));
local MapTools = require(MapRender:WaitForChild("MapTools"));
local MapLook = require(MapRender:WaitForChild("MapLook"));
local SeedLab = require(MapRender:WaitForChild("SeedLab"));
local PlayerGui = Players.LocalPlayer:WaitForChild("PlayerGui");

local function u3(p1: userdata) -- Line: 37
    -- upvalues: MapLook (copy), MapRenderClient (copy), MapTools (copy), SeedLab (copy)
    if p1.Name ~= "Main" or not p1:IsA("ScreenGui") then
        return;
    end;

    local Map = p1:WaitForChild("Map", 10);
    local v2;

    if Map then
        v2 = Map:WaitForChild("Frame", 10);
    else
        v2 = Map;
    end;

    if v2 then
        v2 = v2:WaitForChild("Map", 10);
    end;

    if not v2 then
        return;
    end;

    local Render = v2:WaitForChild("Render", 10);
    local MonumentLabels = v2:WaitForChild("MonumentLabels", 10);

    if not (Render and MonumentLabels) then
        return;
    end;

    MapLook.Attach(Map);
    MapRenderClient.Attach(Render, {
        PageTemplate = Render:WaitForChild("PageTemplate"),
        Labels = MonumentLabels,
        LabelTemplate = MonumentLabels:WaitForChild("MonumentNameTemplate")
    });
    MapTools.Attach(Map);
    SeedLab.Attach(Map);

    if Map.Visible then
        MapRenderClient.Want();
    end;

    Map:GetPropertyChangedSignal("Visible"):Connect(function() -- Line: 58
        -- upvalues: Map (copy), MapRenderClient (ref)
        if Map.Visible then
            MapRenderClient.Want();
        end;
    end);
end;

MapRenderClient.Start();
PlayerGui.ChildAdded:Connect(function(p4) -- Line: 67
    -- upvalues: u3 (copy)
    task.spawn(u3, p4);
end);

for _, child in PlayerGui:GetChildren() do
    task.spawn(u3, child);
end;