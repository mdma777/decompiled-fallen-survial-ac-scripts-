-- Players.Togglewidget0157.PlayerScripts.FlashlightController
-- Decompiled with Potassium's decompiler.

local Players = game:GetService("Players");
local CollectionService = game:GetService("CollectionService");
local RunService = game:GetService("RunService");
local Modules = game:GetService("ReplicatedStorage"):WaitForChild("Modules");
local FlashlightFX = require(Modules:WaitForChild("FlashlightFX"));
local SettingsModule = require(Modules:WaitForChild("SettingsModule"));
local VFX = workspace:WaitForChild("VFX");
local VMs = VFX:WaitForChild("VMs");
local LocalPlayer = Players.LocalPlayer;
local workspace_CurrentCamera = workspace.CurrentCamera;
local Folder = Instance.new("Folder");
Folder.Name = "FlashlightFX";
Folder.Parent = VFX;
local u1 = {};
local u2 = 0;
local u3 = 0;
local u4 = false;

local function FlashlightBase(p5: userdata) -- Line: 51
    local Attachments = p5:FindFirstChild("Attachments");

    if Attachments then
        Attachments = Attachments:FindFirstChild("Weapon Flashlight");
    end;

    if Attachments then
        Attachments = Attachments:FindFirstChild("Base");
    end;

    if not (Attachments and (Attachments:IsA("BasePart") and Attachments)) then
        Attachments = nil;
    end;

    return Attachments;
end;

local function Silence(p6: userdata, p7: boolean) -- Line: 59
    local Light = p6:FindFirstChild("Light");

    if Light and Light.Brightness ~= 0 then
        Light.Brightness = 0;
    end;

    if p7 then
        return;
    end;

    if Light and Light.Enabled then
        Light.Enabled = false;
    end;

    local Glare = p6:FindFirstChild("Glare");

    if Glare then
        Glare = Glare:FindFirstChildWhichIsA("ImageLabel");
    end;

    if Glare and Glare.ImageTransparency ~= 1 then
        Glare.ImageTransparency = 1;
    end;
end;

local function Untrack(p8: userdata) -- Line: 75
    -- upvalues: u1 (copy)
    local v9 = u1[p8];

    if v9 then
        v9.FX:Destroy();
        u1[p8] = nil;
    end;
end;

local function Track(p10: userdata, p11: userdata, p12: boolean) -- Line: 83
    -- upvalues: u1 (copy), VFX (copy), FlashlightFX (copy), Folder (copy)
    if u1[p10] then
        return;
    end;

    local RaycastParams_new_ret = RaycastParams.new();
    RaycastParams_new_ret.FilterType = Enum.RaycastFilterType.Exclude;
    RaycastParams_new_ret.FilterDescendantsInstances = { VFX, p11 };
    u1[p10] = {
        FX = FlashlightFX.new(Folder, p12),
        Light = p10:FindFirstChild("Light"),
        Glare = p10:FindFirstChild("Glare"),
        Own = p12,
        Params = RaycastParams_new_ret
    };
end;

local u13 = {};
local u14 = {};

local function Scan(u15: vector) -- Line: 94
    -- upvalues: u13 (copy), u14 (copy), VMs (copy), LocalPlayer (copy), Silence (copy), Players (copy), CollectionService (copy), u1 (copy), Track (copy), u4 (ref)
    table.clear(u13);
    table.clear(u14);

    for _, child in VMs:GetChildren() do
        local Weapon = child:FindFirstChild("Weapon");

        if Weapon then
            Weapon = Weapon:FindFirstChild("Attachments");

            if Weapon then
                Weapon = Weapon:FindFirstChild("Weapon Flashlight");
            end;

            if Weapon then
                Weapon = Weapon:FindFirstChild("Base");
            end;

            if not (Weapon and (Weapon:IsA("BasePart") and Weapon)) then
                Weapon = nil;
            end;
        end;

        if Weapon then
            local Light = Weapon:FindFirstChild("Light");

            if Light and Light.Brightness ~= 0 then
                Light.Brightness = 0;
            end;

            local Light2 = Weapon:FindFirstChild("Light");

            if Light2 and Light2.Enabled then
                u13[Weapon] = LocalPlayer.Character or child;
            end;
        end;
    end;

    local function Holder(p16: userdata) -- Line: 110
        -- upvalues: Silence (ref), u15 (copy), u14 (ref)
        for _, child in p16:GetChildren() do
            if child:IsA("Model") then
                local Attachments = child:FindFirstChild("Attachments");

                if Attachments then
                    Attachments = Attachments:FindFirstChild("Weapon Flashlight");
                end;

                if Attachments then
                    Attachments = Attachments:FindFirstChild("Base");
                end;

                if not (Attachments and (Attachments:IsA("BasePart") and Attachments)) then
                    Attachments = nil;
                end;

                if Attachments then
                    Silence(Attachments, false);
                    local Glare = Attachments:FindFirstChild("Glare");

                    if Glare and Glare.Enabled then
                        local Magnitude = (Attachments.Position - u15).Magnitude;

                        if Magnitude <= 300 then
                            table.insert(u14, { Attachments, p16, Magnitude });
                        end;
                    end;
                end;
            end;
        end;
    end;

    for _, v in Players:GetPlayers() do
        if v ~= LocalPlayer and v.Character then
            Holder(v.Character);
        end;
    end;

    for _, v in CollectionService:GetTagged("FlashlightHolder") do
        Holder(v);
    end;

    table.sort(u14, function(p17, p18) -- Line: 132
        return p17[3] < p18[3];
    end);

    for i = 1, math.min(#u14, 12) do
        u13[u14[i][1]] = u14[i][2];
        local _ = i;
    end;

    for i in u1 do
        if not (u13[i] and i.Parent) then
            local v19 = u1[i];

            if v19 then
                v19.FX:Destroy();
                u1[i] = nil;
            end;
        end;
    end;

    for i, v in u13 do
        Track(i, v, v == LocalPlayer.Character and true or i:IsDescendantOf(VMs));
    end;

    local v20 = 0;

    for _, v in u14 do
        local v21 = u1[v[1]];

        if v21 then
            local v22 = u4;

            if v22 then
                if v[3] <= 80 then
                    v22 = v20 < 2;
                else
                    v22 = false;
                end;
            end;

            if v22 then
                v20 = v20 + 1;
            end;

            v21.FX:SetShadows(v22);
        end;
    end;

    for _, v in u1 do
        if v.Own then
            v.FX:SetShadows(u4);
        end;
    end;
end;

local function Step() -- Line: 161
    -- upvalues: workspace_CurrentCamera (copy), u3 (ref), u4 (ref), SettingsModule (copy), u2 (ref), Scan (copy), u1 (copy)
    local os_clock_ret = os.clock();
    local Position = workspace_CurrentCamera.CFrame.Position;

    if u3 <= os_clock_ret then
        u3 = os_clock_ret + 1;
        u4 = SettingsModule.GetSetting("Graphics", "Dynamic Lights") == "Shadows";
    end;

    if u2 <= os_clock_ret then
        u2 = os_clock_ret + 0.25;
        Scan(Position);
    end;

    for i, v in u1 do
        local v23 = true;
        local v24;

        if i.Parent then
            if v.Own then
                if v.Light == nil then
                    v24 = false;
                else
                    v24 = v.Light.Enabled;
                end;
            else
                if v.Glare == nil then
                    v24 = false;
                else
                    v24 = v.Glare.Enabled;
                end;

                if v.Light and v.Light.Enabled then
                    v.Light.Enabled = false;
                end;

                if (i.Position - Position).Magnitude <= 80 then
                    v23 = true;
                else
                    v23 = false;
                end;
            end;
        else
            v24 = false;
        end;

        v.FX:Update(i.CFrame, v.Params, workspace_CurrentCamera, v24, v23);
    end;
end;

RunService.RenderStepped:Connect(function() -- Line: 189
    -- upvalues: Step (copy)
    local success, result = pcall(Step);

    if not success then
        warn("[FlashlightController]", result);
    end;
end);