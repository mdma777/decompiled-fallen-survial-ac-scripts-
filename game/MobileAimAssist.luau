-- ReplicatedStorage.Modules.MobileAimAssist
-- Decompiled with Potassium's decompiler.

local Players = game:GetService("Players");
local RunService = game:GetService("RunService");
local ReplicatedStorage = game:GetService("ReplicatedStorage");
local UserInputService = game:GetService("UserInputService");
local LocalPlayer = Players.LocalPlayer;
local Modules = ReplicatedStorage:WaitForChild("Modules");
local MobileModule = require(Modules:WaitForChild("MobileModule"));
local RaycastUtil = require(Modules:WaitForChild("RaycastUtil"));
local SettingsModule = require(Modules:WaitForChild("SettingsModule"));
local MilitaryState = require(Modules:WaitForChild("MilitaryState"));
local AnimalState = require(Modules:WaitForChild("AnimalState"));
local AnimalInfo = require(Modules:WaitForChild("AnimalInfo"));
local Animals = workspace:WaitForChild("Animals");
local u1 = {
    workspace:WaitForChild("VFX"),
    workspace:WaitForChild("Drops"),
    workspace:WaitForChild("Plants"),
    Animals
};
local u2 = RaycastUtil:FilterFunction("View");
local u3 = {
    Friction = 1,
    Pull = Vector2.zero
};
local u4 = nil;
local u5 = 0;
local u6 = (-1 / 0);
local u7 = nil;
local u8 = {};
local u9 = {};
local u10 = {};
local u11 = nil;
local u12 = (-1 / 0);
local u13 = {
    Touch = {
        HipCone = 5,
        AdsCone = 6,
        HipFriction = 0.65,
        AdsFriction = 0.6,
        HipPullRate = 2.5,
        AdsPullRate = 3,
        HipPullMax = 10,
        AdsPullMax = 12,
        MaxRange = 300
    },
    Gamepad = {
        HipCone = 4,
        AdsCone = 5,
        HipFriction = 0.8,
        AdsFriction = 0.75,
        HipPullRate = 1.5,
        AdsPullRate = 1.8,
        HipPullMax = 5,
        AdsPullMax = 6,
        MaxRange = 300
    }
};
local u14 = nil;

local function _(p15: string) -- Line: 68
    -- upvalues: u14 (ref), u13 (copy)
    local v16;

    if u14 == "Gamepad" then
        v16 = "Pad" .. p15;
    else
        v16 = p15;
    end;

    local Attribute = script:GetAttribute(v16);

    if type(Attribute) == "number" then
        return Attribute;
    end;

    return u13[u14 or "Touch"][p15];
end;

local function _() -- Line: 76
    -- upvalues: MobileModule (copy)
    local v17 = MobileModule.InputClass();

    return v17 == "Touch" and MobileModule.IsTouchOnly() and "Touch" or (v17 == "Gamepad" and "Gamepad" or nil);
end;

local function u22(p18, p19: vector) -- Line: 84
    local v20 = p18:PointToObjectSpace(p19);
    local math_sqrt_ret = math.sqrt(v20.X * v20.X + v20.Z * v20.Z);
    local math_atan2_ret = math.atan2(v20.X, -v20.Z);
    local math_atan2_ret2 = math.atan2(v20.Y, math_sqrt_ret);
    local v21 = p18.LookVector:Dot((p19 - p18.Position).Unit);
    local math_clamp_ret = math.clamp(v21, -1, 1);

    return math.acos(math_clamp_ret), math_atan2_ret, math_atan2_ret2;
end;

local function _(p23: userdata?) -- Line: 93
    local v24;

    if p23 == nil or p23.Health <= 0 then
        v24 = false;
    else
        v24 = not p23:GetAttribute("Downed");
    end;

    return v24;
end;

local function _(p25: any, p26: userdata, p27: any) -- Line: 99
    local v28;

    if p27.Entries[p25.Id] == p25 then
        v28 = p25.Visual == p26;
    else
        v28 = false;
    end;

    return v28;
end;

local function u33(p29: userdata?, p30: userdata?) -- Line: 107
    -- upvalues: MobileModule (copy), u14 (ref), SettingsModule (copy)
    if not (p29 and p30) then
        return false;
    end;

    local v31 = MobileModule.InputClass();

    if (v31 == "Touch" and MobileModule.IsTouchOnly() and "Touch" or (v31 == "Gamepad" and "Gamepad" or nil)) ~= u14 then
        return false;
    end;

    if u14 == "Touch" and SettingsModule.GetSetting("Mobile", "Mobile Aim Assist") ~= true then
        return false;
    end;

    if u14 == "Gamepad" and SettingsModule.GetSetting("Gamepad", "Controller Aim Assist") ~= true then
        return false;
    end;

    if SettingsModule.MainMenuOpen() then
        return false;
    end;

    local Humanoid = p29:FindFirstChild("Humanoid");
    local v32;

    if Humanoid == nil or Humanoid.Health <= 0 then
        v32 = false;
    else
        v32 = not Humanoid:GetAttribute("Downed");
    end;

    if not v32 then
        return false;
    end;

    if p30:GetAttribute("EquippedType") ~= "Gun" then
        return false;
    end;

    local InventoryController = p29:FindFirstChild("InventoryController");
    local WheelController = p29:FindFirstChild("WheelController");
    local TeamNavigationController = p29:FindFirstChild("TeamNavigationController");

    return not (InventoryController and InventoryController:GetAttribute("Open") or (WheelController and WheelController:GetAttribute("Open") or TeamNavigationController and TeamNavigationController:GetAttribute("MapOpen")));
end;

local function u39(p34: userdata) -- Line: 126
    -- upvalues: u11 (ref), u12 (ref), u10 (ref)
    local TeamNavigationController = p34:FindFirstChild("TeamNavigationController");
    local os_clock_ret = os.clock();

    if TeamNavigationController == u11 and os_clock_ret - u12 < 2 then
        return u10;
    end;

    u11 = TeamNavigationController;
    u12 = os_clock_ret;
    local v35 = {};

    if TeamNavigationController then
        TeamNavigationController = TeamNavigationController:FindFirstChild("FetchTeam");
    end;

    local v36, v37;

    if TeamNavigationController then
        v36, v37 = pcall(TeamNavigationController.Invoke, TeamNavigationController);
    else
        v36 = false;
        v37 = nil;
    end;

    if not v36 then
        v37 = nil;
    end;

    for _, v in type(v37) == "table" and v37 and v37 or {} do
        local v38 = tonumber(v);

        if v38 then
            v35[v38] = true;
        end;
    end;

    u10 = v35;

    return v35;
end;

local function _(p40: userdata) -- Line: 148
    -- upvalues: LocalPlayer (copy)
    if p40.Team == nil or p40.Team ~= LocalPlayer.Team then
        return not (p40:GetAttribute("SafeZone") or p40:GetAttribute("DamageDisabled"));
    end;

    return false;
end;

local function _(p41) -- Line: 154
    -- upvalues: LocalPlayer (copy)
    if p41.NPC then
        local NPC = p41.NPC;
        local Model = p41.Model;
        local v42;

        if p41.State.Entries[NPC.Id] == NPC then
            v42 = NPC.Visual == Model;
        else
            v42 = false;
        end;

        return v42;
    end;

    local Humanoid = p41.Humanoid;
    local v43;

    if Humanoid == nil or Humanoid.Health <= 0 then
        v43 = false;
    else
        v43 = not Humanoid:GetAttribute("Downed");
    end;

    if v43 then
        if p41.Player == nil then
            v43 = true;
        else
            local Player = p41.Player;

            if Player.Team ~= nil and Player.Team == LocalPlayer.Team then
                return false;
            end;

            local v44 = Player:GetAttribute("SafeZone") or Player:GetAttribute("DamageDisabled");
            v43 = not v44;
        end;
    end;

    return v43;
end;

local function _(u45: userdata?) -- Line: 159
    return function() -- Line: 160
        -- upvalues: u45 (copy)
        return u45 and (u45.Parent and u45.Position) or nil;
    end;
end;

local function _(u46) -- Line: 168
    -- upvalues: AnimalInfo (copy)
    local v47 = AnimalInfo.HitTest.Species[u46.Name];

    if v47 then
        v47 = v47.Boxes[1];
    end;

    local u48 = v47 and v47.Center or Vector3.new(0, 0, 0);

    return function() -- Line: 172
        -- upvalues: u46 (copy), u48 (copy)
        if u46.CF then
            return u46.CF * u48;
        end;

        return nil;
    end;
end;

local function u62(p49: userdata) -- Line: 178
    -- upvalues: u39 (copy), Players (copy), LocalPlayer (copy), MilitaryState (copy), AnimalState (copy), AnimalInfo (copy)
    local v50 = u39(p49);
    local v51 = {};
    local v52 = {};

    for _, v in Players:GetPlayers() do
        if v ~= LocalPlayer and not v50[v.UserId] then
            local v53;

            if v.Team == nil or v.Team ~= LocalPlayer.Team then
                local v54 = v:GetAttribute("SafeZone") or v:GetAttribute("DamageDisabled");
                v53 = not v54;
            else
                v53 = false;
            end;

            if v53 then
                local Character = v.Character;
                local v55;

                if Character then
                    v55 = Character:FindFirstChild("Humanoid");
                else
                    v55 = Character;
                end;

                local u56;

                if Character then
                    u56 = Character:FindFirstChild("UpperTorso");
                else
                    u56 = Character;
                end;

                local v57;

                if v55 == nil or v55.Health <= 0 then
                    v57 = false;
                else
                    v57 = not v55:GetAttribute("Downed");
                end;

                if v57 and u56 then
                    table.insert(v51, {
                        Model = Character,
                        Humanoid = v55,
                        Player = v,

                        Point = function() -- Line: 160
                            -- upvalues: u56 (copy)
                            return u56 and (u56.Parent and u56.Position) or nil;
                        end
                    });
                end;
            end;
        end;
    end;

    for _, v in MilitaryState.Entries do
        local Visual = v.Visual;
        local u58;

        if Visual then
            u58 = Visual:FindFirstChild("UpperTorso");
        else
            u58 = Visual;
        end;

        if u58 then
            table.insert(v52, {
                Model = Visual,
                NPC = v,
                State = MilitaryState,

                Point = function() -- Line: 160
                    -- upvalues: u58 (copy)
                    return u58 and (u58.Parent and u58.Position) or nil;
                end
            });
        end;
    end;

    for _, v in AnimalState.Entries do
        local Visual = v.Visual;

        if Visual then
            local v59 = {
                Model = Visual,
                NPC = v,
                State = AnimalState
            };
            local v60 = AnimalInfo.HitTest.Species[v.Name];

            if v60 then
                v60 = v60.Boxes[1];
            end;

            local u61 = v60 and v60.Center or Vector3.new(0, 0, 0);

            function v59.Point() -- Line: 172
                -- upvalues: v (copy), u61 (copy)
                if v.CF then
                    return v.CF * u61;
                end;

                return nil;
            end;

            table.insert(v52, v59);
        end;
    end;

    return v51, v52;
end;

local function u68(p63: userdata, p64, p65: any, p66: vector) -- Line: 204
    -- upvalues: u1 (copy), RaycastUtil (copy), u2 (copy)
    local v67 = { p63, p65.Model };

    for _, v in u1 do
        table.insert(v67, v);
    end;

    return RaycastUtil:Raycast(p64.Position, p66 - p64.Position, "Blacklist", v67, false, u2, true) == nil;
end;

local function u82(p69: userdata, p70, p71: table, p72: number, p73: number) -- Line: 212
    -- upvalues: LocalPlayer (copy), u22 (copy), u68 (copy)
    local v74 = {};

    for _, v in p71 do
        local v75;

        if v.NPC then
            local NPC = v.NPC;
            local Model = v.Model;

            if v.State.Entries[NPC.Id] == NPC then
                v75 = NPC.Visual == Model;
            else
                v75 = false;
            end;
        else
            local Humanoid = v.Humanoid;

            if Humanoid == nil or Humanoid.Health <= 0 then
                v75 = false;
            else
                v75 = not Humanoid:GetAttribute("Downed");
            end;

            if v75 then
                if v.Player == nil then
                    v75 = true;
                else
                    local Player = v.Player;

                    if Player.Team == nil or Player.Team ~= LocalPlayer.Team then
                        local v76 = Player:GetAttribute("SafeZone") or Player:GetAttribute("DamageDisabled");
                        v75 = not v76;
                    else
                        v75 = false;
                    end;
                end;
            end;
        end;

        if v75 then
            local v77 = v.Point();

            if v77 and p73 >= (v77 - p70.Position).Magnitude then
                local v78 = u22(p70, v77);

                if p72 >= v78 then
                    v.Angle = v78;
                    table.insert(v74, v);
                end;
            end;
        end;
    end;

    table.sort(v74, function(p79, p80) -- Line: 223
        return p79.Angle < p80.Angle;
    end);

    for i = 1, math.min(#v74, 4) do
        local v81 = v74[i];

        if u68(p69, p70, v81, v81.Point()) then
            return v81;
        end;

        local _ = i;
    end;

    return nil;
end;

local function _() -- Line: 231
    -- upvalues: u4 (ref), u3 (copy)
    u4 = nil;
    u3.Friction = 1;
    u3.Pull = Vector2.zero;
end;

local function u97(p83: number) -- Line: 237
    -- upvalues: LocalPlayer (copy), u33 (copy), u4 (ref), u3 (copy), u14 (ref), u13 (copy), u5 (ref), u6 (ref), u7 (ref), u8 (ref), u9 (ref), u62 (copy), u82 (copy), u22 (copy)
    local Character = LocalPlayer.Character;
    local v84;

    if Character then
        v84 = Character:FindFirstChild("ViewmodelController");
    else
        v84 = Character;
    end;

    if not u33(Character, v84) then
        if u4 then
            u4 = nil;
            u3.Friction = 1;
            u3.Pull = Vector2.zero;
        end;

        return;
    end;

    local CFrame = workspace.CurrentCamera.CFrame;
    local v85 = v84:GetAttribute("Aiming") == true;
    local v86;

    if v85 then
        v86 = script:GetAttribute(u14 == "Gamepad" and "PadAdsCone" or "AdsCone");

        if type(v86) ~= "number" then
            v86 = u13[u14 or "Touch"].AdsCone;
        end;

        if not v86 then
            v86 = script:GetAttribute(u14 == "Gamepad" and "PadHipCone" or "HipCone");

            if type(v86) ~= "number" then
                v86 = u13[u14 or "Touch"].HipCone;
            end;
        end;
    else
        v86 = script:GetAttribute(u14 == "Gamepad" and "PadHipCone" or "HipCone");

        if type(v86) ~= "number" then
            v86 = u13[u14 or "Touch"].HipCone;
        end;
    end;

    local math_rad_ret = math.rad(v86);
    local Attribute = script:GetAttribute(u14 == "Gamepad" and "PadMaxRange" or "MaxRange");

    if type(Attribute) ~= "number" then
        Attribute = u13[u14 or "Touch"].MaxRange;
    end;

    local os_clock_ret = os.clock();

    if os_clock_ret - u5 >= 0.1 then
        u5 = os_clock_ret;

        if os_clock_ret - u6 >= 0.2 or Character ~= u7 then
            u6 = os_clock_ret;
            u7 = Character;
            local v87, v88 = u62(Character);
            u8 = v87;
            u9 = v88;
        end;

        u4 = u82(Character, CFrame, u8, math_rad_ret, Attribute) or u82(Character, CFrame, u9, math_rad_ret, Attribute);
    end;

    local v89 = u4;

    if v89 then
        if u4.NPC then
            local NPC = u4.NPC;
            local Model = u4.Model;

            if u4.State.Entries[NPC.Id] == NPC then
                v89 = NPC.Visual == Model;
            else
                v89 = false;
            end;
        else
            local Humanoid = u4.Humanoid;

            if Humanoid == nil or Humanoid.Health <= 0 then
                v89 = false;
            else
                v89 = not Humanoid:GetAttribute("Downed");
            end;
        end;

        if v89 then
            v89 = u4.Point();
        end;
    end;

    if not v89 then
        u4 = nil;
        u3.Friction = 1;
        u3.Pull = Vector2.zero;

        return;
    end;

    local v90, v91, v92 = u22(CFrame, v89);

    if math_rad_ret * 1.5 < v90 then
        u4 = nil;
        u3.Friction = 1;
        u3.Pull = Vector2.zero;

        return;
    end;

    local v93;

    if v85 then
        v93 = script:GetAttribute(u14 == "Gamepad" and "PadAdsFriction" or "AdsFriction");

        if type(v93) ~= "number" then
            v93 = u13[u14 or "Touch"].AdsFriction;
        end;

        if not v93 then
            v93 = script:GetAttribute(u14 == "Gamepad" and "PadHipFriction" or "HipFriction");

            if type(v93) ~= "number" then
                v93 = u13[u14 or "Touch"].HipFriction;
            end;
        end;
    else
        v93 = script:GetAttribute(u14 == "Gamepad" and "PadHipFriction" or "HipFriction");

        if type(v93) ~= "number" then
            v93 = u13[u14 or "Touch"].HipFriction;
        end;
    end;

    u3.Friction = v93;
    local v94;

    if v85 then
        v94 = script:GetAttribute(u14 == "Gamepad" and "PadAdsPullRate" or "AdsPullRate");

        if type(v94) ~= "number" then
            v94 = u13[u14 or "Touch"].AdsPullRate;
        end;

        if not v94 then
            v94 = script:GetAttribute(u14 == "Gamepad" and "PadHipPullRate" or "HipPullRate");

            if type(v94) ~= "number" then
                v94 = u13[u14 or "Touch"].HipPullRate;
            end;
        end;
    else
        v94 = script:GetAttribute(u14 == "Gamepad" and "PadHipPullRate" or "HipPullRate");

        if type(v94) ~= "number" then
            v94 = u13[u14 or "Touch"].HipPullRate;
        end;
    end;

    local v95;

    if v85 then
        v95 = script:GetAttribute(u14 == "Gamepad" and "PadAdsPullMax" or "AdsPullMax");

        if type(v95) ~= "number" then
            v95 = u13[u14 or "Touch"].AdsPullMax;
        end;

        if not v95 then
            v95 = script:GetAttribute(u14 == "Gamepad" and "PadHipPullMax" or "HipPullMax");

            if type(v95) ~= "number" then
                v95 = u13[u14 or "Touch"].HipPullMax;
            end;
        end;
    else
        v95 = script:GetAttribute(u14 == "Gamepad" and "PadHipPullMax" or "HipPullMax");

        if type(v95) ~= "number" then
            v95 = u13[u14 or "Touch"].HipPullMax;
        end;
    end;

    local v96 = math.rad(v95) * p83;
    local math_min_ret = math.min(v94 * p83, 1);
    u3.Pull = Vector2.new(math.clamp(v91 * math_min_ret, -v96, v96), (math.clamp(-v92 * math_min_ret, -v96, v96)));
end;

local u98 = false;

local function u102() -- Line: 284
    -- upvalues: MobileModule (copy), u14 (ref), u4 (ref), u3 (copy), u98 (ref), RunService (copy), u97 (copy), u8 (ref), u9 (ref), u7 (ref)
    local v99 = MobileModule.InputClass();
    local v100 = v99 == "Touch" and MobileModule.IsTouchOnly() and "Touch" or (v99 == "Gamepad" and "Gamepad" or nil);

    if v100 ~= u14 then
        u14 = v100;
        u4 = nil;
        u3.Friction = 1;
        u3.Pull = Vector2.zero;
    end;

    local v101 = u14 ~= nil;

    if v101 == u98 then
        return;
    end;

    u98 = v101;
    RunService:UnbindFromRenderStep("MobileAimAssist");

    if v101 then
        RunService:BindToRenderStep("MobileAimAssist", Enum.RenderPriority.Camera.Value - 1, u97);

        return;
    end;

    u4 = nil;
    u3.Friction = 1;
    u3.Pull = Vector2.zero;
    u8 = {};
    u9 = {};
    u7 = nil;
end;

UserInputService:GetPropertyChangedSignal("PreferredInput"):Connect(u102);
task.spawn(function() -- Line: 302
    -- upvalues: LocalPlayer (copy), u102 (copy)
    LocalPlayer:WaitForChild("PlayerScripts"):WaitForChild("PreferredInputController"):GetAttributeChangedSignal("PreferredInput"):Connect(u102);
    u102();
end);
u102();

return u3;