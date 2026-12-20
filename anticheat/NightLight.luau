-- Players.Togglewidget0157.PlayerScripts.NightLight
-- Decompiled with Potassium's decompiler.

local Players = game:GetService("Players");
local Lighting = game:GetService("Lighting");
local RunService = game:GetService("RunService");
local Color3_fromRGB_ret = Color3.fromRGB(60, 90, 170);
local u1 = {
    [Enum.Material.Snow] = true,
    [Enum.Material.Glacier] = true,
    [Enum.Material.Ice] = true
};
local LocalPlayer = Players.LocalPlayer;
local u2 = nil;
local u3 = nil;

local function build(p4: userdata) -- Line: 52
    -- upvalues: u2 (ref), u3 (ref), Color3_fromRGB_ret (copy)
    u2 = Instance.new("Attachment");
    u2.Name = "NightLight";
    u2.Position = Vector3.new(0, 1.6, 0);
    u2.Archivable = false;
    u3 = Instance.new("PointLight");
    u3.Name = "Glow";
    u3.Range = 21.25;
    u3.Color = Color3_fromRGB_ret;
    u3.Shadows = false;
    u3.Brightness = 0;
    u3.Enabled = false;
    u3.Parent = u2;
    u2.Parent = p4;
end;

local function darkness() -- Line: 69
    -- upvalues: Lighting (copy)
    local v5 = select(3, Lighting.Ambient:ToHSV());
    local v6 = select(3, Lighting.OutdoorAmbient:ToHSV());
    local v7 = (0.12 - math.max(v5, v6)) / 0.09;

    return math.clamp(v7, 0, 1);
end;

local u8 = { Vector3.new(0, 0, 0), Vector3.new(8, 0, 0), Vector3.new(-8, 0, 0), Vector3.new(0, 0, 8), Vector3.new(0, 0, -8) };
local RaycastParams_new_ret = RaycastParams.new();
RaycastParams_new_ret.FilterType = Enum.RaycastFilterType.Exclude;
RaycastParams_new_ret.RespectCanCollide = true;

local function snowShare(p9: userdata, p10: userdata) -- Line: 87
    -- upvalues: RaycastParams_new_ret (copy), u8 (copy), u1 (copy)
    RaycastParams_new_ret.FilterDescendantsInstances = { p9 };
    local v11 = 0;
    local v12 = 0;

    for _, v in u8 do
        local v13 = workspace:Raycast(p10.Position + v + Vector3.new(0, 4, 0), Vector3.new(0, -20, 0), RaycastParams_new_ret);

        if v13 then
            v11 = v11 + 1;

            if u1[v13.Material] then
                v12 = v12 + 1;
            end;
        end;
    end;

    if v11 > 0 then
        return v12 / v11;
    end;

    return nil;
end;

local u14 = 0;
local u15 = 0;
local u16 = 0;
RunService.RenderStepped:Connect(function(u17) -- Line: 105
    -- upvalues: LocalPlayer (copy), u2 (ref), u3 (ref), Color3_fromRGB_ret (copy), Lighting (copy), u16 (ref), u14 (ref), snowShare (copy), u15 (ref)
    pcall(function() -- Line: 106
        -- upvalues: LocalPlayer (ref), u2 (ref), u3 (ref), Color3_fromRGB_ret (ref), Lighting (ref), u16 (ref), u14 (ref), snowShare (ref), u15 (ref), u17 (copy)
        local Character = LocalPlayer.Character;
        local v18;

        if Character then
            v18 = Character:FindFirstChild("HumanoidRootPart");
        else
            v18 = Character;
        end;

        local v19;

        if Character then
            v19 = Character:FindFirstChildOfClass("Humanoid");
        else
            v19 = Character;
        end;

        if not (v18 and v19) then
            return;
        end;

        if not (u2 and (u2.Parent == v18 and u3.Parent == u2)) then
            if u2 then
                pcall(function() -- Line: 113
                    -- upvalues: u2 (ref)
                    u2:Destroy();
                end);
            end;

            u2 = Instance.new("Attachment");
            u2.Name = "NightLight";
            u2.Position = Vector3.new(0, 1.6, 0);
            u2.Archivable = false;
            u3 = Instance.new("PointLight");
            u3.Name = "Glow";
            u3.Range = 21.25;
            u3.Color = Color3_fromRGB_ret;
            u3.Shadows = false;
            u3.Brightness = 0;
            u3.Enabled = false;
            u3.Parent = u2;
            u2.Parent = v18;
        end;

        local v20 = select(3, Lighting.Ambient:ToHSV());
        local v21 = select(3, Lighting.OutdoorAmbient:ToHSV());
        local v22 = (0.12 - math.max(v20, v21)) / 0.09;
        local math_clamp_ret = math.clamp(v22, 0, 1);

        if v19.Health <= 0 or math_clamp_ret <= 0 then
            if u3.Enabled then
                u3.Enabled = false;
            end;

            return;
        end;

        local os_clock_ret = os.clock();

        if u16 <= os_clock_ret then
            u16 = os_clock_ret + 0.2;
            u14 = snowShare(Character, v18) or u14;
        end;

        u15 = u15 + (u14 - u15) * math.min(u17 * 3, 1);

        if math.abs(u14 - u15) < 0.005 then
            u15 = u14;
        end;

        local v23 = math_clamp_ret * 0.6 * (1 - u15 * 0.55);

        if u3.Brightness ~= v23 then
            u3.Brightness = v23;
        end;

        if not u3.Enabled then
            u3.Enabled = true;
        end;
    end);
end);