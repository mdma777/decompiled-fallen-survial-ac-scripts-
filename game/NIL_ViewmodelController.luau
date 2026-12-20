-- NIL.ViewmodelController
-- Decompiled with Potassium's decompiler.

Run = game:GetService("RunService");
Replicated = game:GetService("ReplicatedStorage");
InputService = game:GetService("UserInputService");
Players = game:GetService("Players");
Sound = game:GetService("SoundService");
Debris = game:GetService("Debris");
Lighting = game:GetService("Lighting");
VFX_PARTS = workspace:WaitForChild("VFX");
VM_PARTS = VFX_PARTS:WaitForChild("VMs");
Drops = workspace:WaitForChild("Drops");
Nodes = workspace:WaitForChild("Nodes");
Plants = workspace:WaitForChild("Plants");
VMs = Replicated:WaitForChild("VMs");
Modules = Replicated:WaitForChild("Modules");
Values = Replicated:WaitForChild("Values");
VFX_STORAGE = Replicated:WaitForChild("VFX");
Sleeves = Replicated:WaitForChild("Sleeves");
Player = Players.LocalPlayer;
PlayerGui = Player:WaitForChild("PlayerGui");
local script_Parent = script.Parent;
local Humanoid = script_Parent:WaitForChild("Humanoid");
Camera = workspace.CurrentCamera;
local Mouse = Player:GetMouse();
StateController = script_Parent:WaitForChild("StateController");
InventoryController = script_Parent:WaitForChild("InventoryController");
WheelController = script_Parent:WaitForChild("WheelController");
CameraController = script_Parent:WaitForChild("CameraController");
WaterController = script_Parent:WaitForChild("WaterController");
InteractController = script_Parent:WaitForChild("InteractController");
TeamNavigationController = script_Parent:WaitForChild("TeamNavigationController");
local PreferredInputController = Player:WaitForChild("PlayerScripts"):WaitForChild("PreferredInputController");
local ChatController = Player:WaitForChild("PlayerScripts"):WaitForChild("ChatController");

local function _() -- Line: 58
    -- upvalues: PreferredInputController (copy)
    local v1 = PreferredInputController and PreferredInputController:GetAttribute("PreferredInput") == "Gamepad";

    return v1;
end;

local function _() -- Line: 61
    -- upvalues: PreferredInputController (copy)
    local v2 = PreferredInputController and PreferredInputController:GetAttribute("PreferredInput") == "Touch";

    return v2;
end;

function isCrosshairAlwaysOn()
    local v3;

    if vmGraphics == nil then
        v3 = false;
    else
        v3 = vmGraphics.AlwaysVisible == true;
    end;

    return v3;
end;

function recoilInputMult()
    local v4 = require(Modules:WaitForChild("MobileModule")).InputClass();

    return v4 == "Touch" and 0.55 or (v4 == "Gamepad" and 0.65 or 1);
end;

local ToolInfo = require(Modules:WaitForChild("ToolInfo"));
local NumberUtil = require(Modules:WaitForChild("NumberUtil"));
local TableUtil = require(Modules:WaitForChild("TableUtil"));
local Spring = require(Modules:WaitForChild("Spring"));
local Items = require(Modules:WaitForChild("Items"));
local VFXModule = require(Modules:WaitForChild("VFXModule"));
local WeldModule = require(Modules:WaitForChild("WeldModule"));
local ReloadLoop = require(Modules:WaitForChild("ReloadLoop"));
local ItemClass = require(Modules:WaitForChild("ItemClass"));
local SoundModule = require(Modules:WaitForChild("SoundModule"));
local RaycastUtil = require(Modules:WaitForChild("RaycastUtil"));
local TweenUtil = require(Modules:WaitForChild("TweenUtil"));
local SettingsModule = require(Modules:WaitForChild("SettingsModule"));
local u5 = require(Modules:WaitForChild("AssetContainer"))();
EquipVM = script:WaitForChild("EquipVM");
UpdateVM = script:WaitForChild("UpdateVM");
PlayVMAnimation = script:WaitForChild("PlayVMAnimation");
local Main = PlayerGui:WaitForChild("Main");
local Crosshair = Main:WaitForChild("Crosshair");
local HitMarker = Main:WaitForChild("HitMarker");
local Scope = Main:WaitForChild("Scope");
local Codelock = Main:WaitForChild("Codelock");
local RenameBed = Main:WaitForChild("RenameBed");
local GiveBed = Main:WaitForChild("GiveBed");
local Toolbar = Main:WaitForChild("Toolbar");
local Stats = Main:WaitForChild("Stats");
local GamepadControls = Main:WaitForChild("GamepadControls");
local Highlight = VFX_STORAGE:WaitForChild("Highlight");
local CameraRoot = Replicated:WaitForChild("CameraRoot");
local u6 = RaycastUtil:FilterFunction("View");
local u7 = RaycastUtil:FilterFunction("HitIgnore");
local u8 = RaycastUtil:FilterFunction("HitMelee");
local u9 = RaycastUtil:FilterFunction("HitMeleeIgnore");
local u10 = nil;
local u11 = nil;
local u12 = nil;
local u13 = nil;
local u14 = nil;
local u15 = nil;
local u16 = nil;
local u17 = nil;
local u18 = nil;
local u19 = nil;
local u20 = nil;
local u21 = nil;
local u22 = nil;
local u23 = nil;
local u24 = {
    Local = {},
    Global = {},
    Camera = {}
};
local u25 = 0;
local u26 = 0;
local u27 = 0.0135;
local u28 = 0.0025;
local u29 = 0.015;
local u30 = 0.006;
local CFrame_new_ret = CFrame.new();
local CFrame_new_ret2 = CFrame.new();
local u31 = nil;
local CFrame_new_ret3 = CFrame.new();
local u32 = false;
local u33 = false;
mobileADSToggled = false;
mobileAimFire = {
    Hold = 0,
    Raised = false,
    Firing = false,
    Tap = false
};
CameraInputModule = require(Player:WaitForChild("PlayerScripts"):WaitForChild("PlayerModule"):WaitForChild("CameraModule"):WaitForChild("CameraInput"));
local u34 = tick();
local u35 = tick();
local CFrame_new_ret4 = CFrame.new();
local u36 = 0;
local u37 = 0;
local u38 = 1;
local u39 = 1;
local u40 = 7;
local u41 = false;
local u42 = 1;
local u43 = {};
local u44 = nil;
local u45 = nil;
local u46 = nil;
local u47 = "None";
local u48 = "None";
local u49 = false;
local u50 = false;
local u51 = false;
local u52 = 0;
local u53 = 0;
local u54 = 0;
local u55 = 0;
local u56 = 0;
local u57 = nil;
local u58 = 0;
local u59 = 0;
local u60 = 0;
local u61 = 0;
local u62 = 0;
local u63 = 0;
local u64 = 1;
local u65 = 0;
local u66 = tick();
local u67 = tick();
local u68 = 0;
local u69 = nil;
local u70 = tick();
local u71 = 0;
local u72 = 0;
local CFrame_new_ret5 = CFrame.new();
local u73 = 1;
local u74 = 1;
npcMarker = {
    Count = 0,
    At = (-1 / 0),
    ConfirmAt = (-1 / 0)
};
vmGraphics = {
    Fov = 70,
    Shift = Vector3.new(0, 0, 0),
    Blend = 1,
    Depth = 1.5,
    HitMarker = true,
    HitMarkerTrans = 0,
    SkinEffects = true,
    LocalTracers = true,
    CrosshairTrans = 0,
    CrosshairThickness = 2,
    CrosshairGap = 0,
    MovePenalty = 1,
    ShootPenalty = 1,
    Static = false,
    AlwaysVisible = false,
    HitColor = Color3.new(1, 1, 1),
    HeadColor = Color3.new(1, 0, 0)
};

function ReadGraphicsSettings()
    -- upvalues: SettingsModule (copy), Crosshair (copy), Main (copy), HitMarker (copy)
    local function get(p75) -- Line: 232
        -- upvalues: SettingsModule (ref)
        return SettingsModule.GetSetting("Graphics", p75);
    end;

    local l_vmGraphics = vmGraphics;
    local v76 = tonumber(get("Viewmodel FOV")) or 70;
    l_vmGraphics.Fov = math.clamp(v76, 60, 80);
    vmGraphics.LocalTracers = SettingsModule.GetSetting("Graphics", "Local Tracers") ~= false;
    local l_vmGraphics2 = vmGraphics;
    local v77 = tonumber(get("Crosshair Transparency")) or 0;
    l_vmGraphics2.CrosshairTrans = math.clamp(v77, 0, 1);
    local l_vmGraphics3 = vmGraphics;
    local v78 = tonumber(get("Crosshair Gap")) or 12;
    l_vmGraphics3.CrosshairGap = math.clamp(v78, 0, 60);
    vmGraphics.AlwaysVisible = SettingsModule.GetSetting("Graphics", "Always Visible") == true;
    vmGraphics.Static = SettingsModule.GetSetting("Graphics", "Static Crosshair") == true;
    local l_vmGraphics4 = vmGraphics;
    local v79;

    if SettingsModule.GetSetting("Graphics", "Moving Penalty") == false then
        v79 = 0;
    else
        local v80 = tonumber(get("Moving Penalty Multiplier")) or 1;
        v79 = math.clamp(v80, 0, 2);
    end;

    l_vmGraphics4.MovePenalty = v79;
    local l_vmGraphics5 = vmGraphics;
    local v81;

    if SettingsModule.GetSetting("Graphics", "Shooting Penalty") == false then
        v81 = 0;
    else
        local v82 = tonumber(get("Shooting Penalty Multiplier")) or 1;
        v81 = math.clamp(v82, 0, 2);
    end;

    l_vmGraphics5.ShootPenalty = v81;
    local v83 = tonumber(get("Crosshair Thickness")) or 2;
    local math_clamp_ret = math.clamp(v83, 1, 6);
    local v84 = tonumber(get("Crosshair Length")) or 8;
    local math_clamp_ret2 = math.clamp(v84, 2, 24);
    vmGraphics.CrosshairThickness = math_clamp_ret;
    Crosshair.Size = UDim2.fromOffset(math_clamp_ret, math_clamp_ret);
    Crosshair.BackgroundTransparency = 1;
    local AbsoluteSize = Main.AbsoluteSize;
    Crosshair.AnchorPoint = Vector2.zero;
    Crosshair.Position = UDim2.fromOffset(math.round((AbsoluteSize.X - math_clamp_ret) / 2), (math.round((AbsoluteSize.Y - math_clamp_ret) / 2)));
    local Up = Crosshair.Up;
    local Down = Crosshair.Down;
    local UDim2_fromOffset_ret = UDim2.fromOffset(math_clamp_ret, math_clamp_ret2);
    local UDim2_fromOffset_ret2 = UDim2.fromOffset(math_clamp_ret, math_clamp_ret2);
    Up.Size = UDim2_fromOffset_ret;
    Down.Size = UDim2_fromOffset_ret2;
    local Left = Crosshair.Left;
    local Right = Crosshair.Right;
    local UDim2_fromOffset_ret3 = UDim2.fromOffset(math_clamp_ret2, math_clamp_ret);
    local UDim2_fromOffset_ret4 = UDim2.fromOffset(math_clamp_ret2, math_clamp_ret);
    Left.Size = UDim2_fromOffset_ret3;
    Right.Size = UDim2_fromOffset_ret4;
    local v85 = Crosshair:FindFirstChild("Dot") or Instance.new("Frame");
    local v86 = tonumber(get("Center Dot Size")) or 2;
    local math_clamp_ret3 = math.clamp(v86, 1, 8);
    v85.Name = "Dot";
    v85.AnchorPoint = Vector2.zero;
    v85.Position = UDim2.fromOffset(math.floor((math_clamp_ret - math_clamp_ret3) / 2), (math.floor((math_clamp_ret - math_clamp_ret3) / 2)));
    v85.Size = UDim2.fromOffset(math_clamp_ret3, math_clamp_ret3);
    v85.BorderSizePixel = 0;
    v85.ZIndex = 10;
    v85.Visible = SettingsModule.GetSetting("Graphics", "Center Dot") ~= false;
    v85.Parent = Crosshair;
    local v87 = SettingsModule.ColorFromValue(get("Crosshair Color"));

    for _, child in Crosshair:GetChildren() do
        if child:IsA("GuiObject") then
            child.BackgroundColor3 = v87;
        end;
    end;

    local v88 = Crosshair:FindFirstChildOfClass("UIScale");

    if v88 then
        v88:Destroy();
    end;

    vmGraphics.HitColor = SettingsModule.ColorFromValue(get("Hit Marker Color"));
    vmGraphics.HeadColor = SettingsModule.ColorFromValue(get("Headshot Color"));
    vmGraphics.HitMarker = SettingsModule.GetSetting("Graphics", "Toggle Hit Marker") ~= false;
    local l_vmGraphics6 = vmGraphics;
    local v89 = tonumber(SettingsModule.GetSetting("Graphics", "Hit Marker Transparency")) or 0;
    l_vmGraphics6.HitMarkerTrans = math.clamp(v89, 0, 1);
    vmGraphics.SkinEffects = SettingsModule.GetSetting("Graphics", "Local Skin Effects") ~= false;
    local v90 = HitMarker:FindFirstChildOfClass("UIScale") or Instance.new("UIScale");
    local v91 = tonumber(SettingsModule.GetSetting("Graphics", "Hit Marker Size")) or 1;
    v90.Scale = math.clamp(v91, 0.5, 2);
    v90.Parent = HitMarker;
end;

ReadGraphicsSettings();
Replicated:GetAttributeChangedSignal("Settings"):Connect(ReadGraphicsSettings);
Main:GetPropertyChangedSignal("AbsoluteSize"):Connect(ReadGraphicsSettings);
local u92 = tick();
local u93 = 0;
local u94 = 0;
local u95 = 1;
local u96 = 0;
local u97 = 0;
local u98 = 0;
local CFrame_new_ret6 = CFrame.new();
local u99 = 0;
local u100 = 0;
local u101 = {
    Code = nil,
    Pos = Vector3.new(),
    Rot = Vector3.new()
};
local u102 = tick();
local CFrame_new_ret7 = CFrame.new();
local u103 = 1;
local u104 = false;
local u105 = false;
local u106 = 0;
local u107 = 1;
local u108 = true;
local Size = Scope.Size;
scopeState = {
    Parts = nil,
    LastTrans = nil,
    Min = nil,
    Max = nil,
    Target = nil,
    Zoom = nil,
    T = 0,
    Drift = CFrame.identity
};
task.spawn(function() -- Line: 314
    -- upvalues: Scope (copy)
    local success, result = pcall(function() -- Line: 316
        return game:GetService("AssetService"):CreateEditableImage({
            Size = Vector2.new(512, 512)
        });
    end);

    if not (success and result) then
        return;
    end;

    local buffer_create_ret = buffer.create(1048576);

    local function ss(p109, p110, p111) -- Line: 321
        local math_clamp_ret = math.clamp((p111 - p109) / (p110 - p109), 0, 1);

        return math_clamp_ret * math_clamp_ret * (3 - math_clamp_ret * 2);
    end;

    local Random_new_ret = Random.new(7);

    for i = 0, 511 do
        local v112 = (i + 0.5) / 512 * 2 - 1;
        local v113 = i;

        for i2 = 0, 511 do
            local v114 = (i2 + 0.5) / 512 * 2 - 1;
            local math_sqrt_ret = math.sqrt(v114 * v114 + v112 * v112);
            local v115 = math_sqrt_ret < 1.012 and 1 or 0;

            if math_sqrt_ret < 1 then
                local math_atan2_ret = math.atan2(v112, v114);
                local v116 = 0.79 + (math.noise(math.cos(math_atan2_ret) * 1.6, math.sin(math_atan2_ret) * 1.6, 3.3) + math.noise(math.cos(math_atan2_ret) * 3.4, math.sin(math_atan2_ret) * 3.4, 9.1) * 0.5) * 0.025;
                local math_clamp_ret = math.clamp((math_sqrt_ret - v116) / (1 - v116), 0, 1);
                local math_clamp_ret2 = math.clamp((math_sqrt_ret - 0.5) / 0.47, 0, 1);
                local math_max_ret = math.max((math_clamp_ret * math_clamp_ret * (3 - math_clamp_ret * 2)) ^ 1.5, 0.08 * (math_clamp_ret2 * math_clamp_ret2 * (3 - math_clamp_ret2 * 2)));
                local v117 = math.noise(v114 * 2.2, v112 * 2.2, 7.7) + math.noise(v114 * 5.1, v112 * 5.1, 1.9) * 0.4;
                local v118 = math.max(0, v117 - 0.1) * 0.22;
                local math_clamp_ret3 = math.clamp((math_sqrt_ret - 0.4) / 0.52, 0, 1);
                v115 = 1 - (1 - math_max_ret) * (1 - v118 * (math_clamp_ret3 * math_clamp_ret3 * (3 - math_clamp_ret3 * 2)));
            end;

            local v119 = v115 * 255 + Random_new_ret:NextNumber() - 0.5;
            local math_round_ret = math.round(v119);
            local math_clamp_ret = math.clamp(math_round_ret, 0, 255);
            buffer.writeu8(buffer_create_ret, (v113 * 512 + i2) * 4 + 3, math_clamp_ret);
            local _ = i2;
        end;

        if v113 % 64 == 63 then
            task.wait();
        end;
    end;

    result:WritePixelsBuffer(Vector2.zero, Vector2.new(512, 512), buffer_create_ret);
    local Edge = Scope:FindFirstChild("Edge");

    if Edge then
        Edge.ImageContent = Content.fromObject(result);
    end;
end);
local u120 = 0;
local u121 = nil;
local CFrame_new_ret8 = CFrame.new();
local CFrame_new_ret9 = CFrame.new();
local CFrame_new_ret10 = CFrame.new();
local CFrame_new_ret11 = CFrame.new();
local CFrame_new_ret12 = CFrame.new();
local u122 = false;
local u123 = nil;
local u124 = false;
local u125 = Spring.new((Vector3.new()));
u125.Damper = 0.48;
u125.Speed = 25;
local u126 = Spring.new((Vector3.new()));
u126.Damper = 0.55;
u126.Speed = 25;
local u127 = Spring.new((Vector3.new()));
u127.Damper = 0.6;
u127.Speed = 20;
local u128 = nil;
local u129 = Spring.new((Vector3.new()));
u129.Damper = 0.6;
u129.Speed = 20;
local u130 = 0;
local u131 = 0;
local u132 = 1;
local CFrame_new_ret13 = CFrame.new();
local Vector3_new_ret = Vector3.new();
local u133 = Spring.new((Vector3.new()));
u133.Damper = 0.36;
u133.Speed = 25;
local u134 = nil;
local u135 = Spring.new((Vector3.new()));
u135.Damper = 0.2;
u135.Speed = 40;
local u136 = nil;

local function _(p137) -- Line: 400
    local v138 = InventoryController.Fetch:Invoke("Toolbar");

    if v138 then
        local v139 = v138[p137 or script:GetAttribute("Equipped")];

        if v139 == nil then
            v139 = false;
        elseif v139 == 0 then
            v139 = false;
        end;

        return v139;
    end;
end;

local u151 = (function(u140) -- Line: 409
    -- upvalues: SettingsModule (copy), u11 (ref), Humanoid (copy), u108 (ref), u22 (ref), TableUtil (copy)
    return function(p141) -- Line: 410
        -- upvalues: SettingsModule (ref), u11 (ref), Humanoid (ref), u108 (ref), u22 (ref), u140 (copy), TableUtil (ref)
        local v142 = SettingsModule.GetSetting("Graphics", "Bullet Casings") and VFX_STORAGE[p141.Type];

        if not (v142 and (u11 and (Humanoid and (Humanoid.Parent and u108)))) then
            return;
        end;

        if not u22 then
            warn("CasingRelease not found in VM.");

            return;
        end;

        local Attribute = StateController:GetAttribute("Direction");
        local v143 = p141.ExtraMoveVelocities or { 0, 0 };
        local v144 = (Attribute:find("Left") and v143[1] or (Attribute:find("Right") and v143[2] or 0)) * (Humanoid.WalkSpeed / 10);
        local u145 = #u140 >= 20 and table.remove(u140, 1) or nil;

        if not (u145 and (u145.Type == p141.Type and os.clock() - u145.Made < 25)) then
            if u145 then
                u145.Model:Destroy();
            end;

            u145 = {
                Type = p141.Type,
                Made = os.clock(),
                Model = v142:Clone()
            };
            u145.Model.PrimaryPart.Touched:Connect(function(p146) -- Line: 427
                -- upvalues: u145 (ref)
                if u145.Landed == u145.Id or not (p146 and (p146.Parent and (p146.CanCollide and u145.Model.PrimaryPart))) then
                    return;
                end;

                u145.Landed = u145.Id;
                u145.Model.PrimaryPart.Velocity = Vector3.new();
                u145.Model.PrimaryPart.RotVelocity = Vector3.new();
            end);
            Debris:AddItem(u145.Model, 30);
        end;

        local PrimaryPart = u145.Model.PrimaryPart;
        local RotationVariance = p141.RotationVariance;
        u145.Model:PivotTo(u22.CFrame * p141.Offset);
        PrimaryPart.Velocity = PrimaryPart.CFrame.RightVector * (TableUtil:TableRandom(p141.Velocity) + v144);
        local v147 = math.random(-RotationVariance * 10, RotationVariance * 10) / 10;
        local v148 = math.random(-RotationVariance * 10, RotationVariance * 10) / 10;
        local v149 = math.random(-RotationVariance * 10, RotationVariance * 10) / 10;
        PrimaryPart.RotVelocity = Vector3.new(v147, v148, v149);
        u145.Model.Parent = VFX_PARTS;
        table.insert(u140, u145);
        u145.Id = task.delay(2, u140.Park, u145);
    end;
end)({
    Park = function(p150) -- Line: 445, Name: Park
        if p150.Id == coroutine.running() and p150.Model.Parent then
            p150.Model.Parent = nil;
        end;
    end
});

local function u168(p152, p153, p154) -- Line: 452
    -- upvalues: u24 (copy), u12 (ref), u10 (ref), script_Parent (copy), Items (copy), ToolInfo (copy), u151 (copy), u14 (ref), SoundModule (copy)
    for i, _ in pairs(u24) do
        local v155 = i;

        for _, v in u24[i] do
            if typeof(v) == "Instance" then
                v:Stop(0);
                v:Destroy();
            end;
        end;

        local v156 = {};
        local v157 = v155 == "Local";
        local v158 = p152[v155 .. "Anims"];

        if p154 and v155 ~= "Camera" then
            v158 = p152:FindFirstChild((`{v155}Anims{p154}`)) or v158;
        end;

        for _, child in pairs(v158:GetChildren()) do
            local v159 = (v155 == "Camera" and u12.AnimationController or (v157 and u10 or script_Parent).Humanoid):LoadAnimation(child);
            v156[child.Name] = v159;

            if v157 then
                v159.KeyframeReached:Connect(function(p160) -- Line: 476
                    -- upvalues: Items (ref), script_Parent (ref), ToolInfo (ref), u151 (ref), u14 (ref), SoundModule (ref)
                    local v161 = p160 == "Bolt Back" and "BoltBack" or p160;
                    local v162 = InventoryController.Fetch:Invoke("Toolbar");
                    local v163;

                    if v162 then
                        v163 = v162[script:GetAttribute("Equipped")];

                        if v163 == nil then
                            v163 = false;
                        elseif v163 == 0 then
                            v163 = false;
                        end;
                    else
                        v163 = nil;
                    end;

                    if not v163 then
                        return;
                    end;

                    local v164 = Items[v163.ID];

                    if not (v164 and (script_Parent and script_Parent.PrimaryPart)) then
                        return;
                    end;

                    local Name = v164.Name;
                    local Casing = ToolInfo[Name].Casing;

                    if v161 == "EjectCasing" and Casing then
                        u151(Casing);

                        return;
                    end;

                    if v161 == "ShowLoader" then
                        u14.Python_Loader.Transparency = 0;

                        return;
                    end;

                    if v161 == "HideLoader" then
                        u14.Python_Loader.Transparency = 1;

                        return;
                    end;

                    local v165 = v161 == "Pin" and u14:FindFirstChild("Pin");

                    if v165 then
                        v165.Transparency = 1;
                    end;

                    if u14 then
                        for _, descendant in u14:GetDescendants() do
                            if descendant:IsA("ParticleEmitter") and descendant:GetAttribute("EmitOn") == v161 then
                                descendant:Emit(descendant:GetAttribute("EmitCount") or 10);
                            end;
                        end;
                    end;

                    local v166 = v161:find("Transparency%d") and u14:FindFirstChild((v161:gsub("Transparency", "")));

                    if v166 then
                        v166.Transparency = 0;
                    end;

                    local v167 = script_Parent.PrimaryPart:FindFirstChild(Name .. v161);

                    if not v167 then
                        return;
                    end;

                    SoundModule:PlaySound(v167, nil, nil, v163.Skin);
                end);
            end;
        end;

        u24[v155] = v156;
    end;
end;

local function u172(p169) -- Line: 524
    -- upvalues: u31 (ref), u24 (copy)
    if u31 and (u31.Kind == p169 and not u31.Cancelled) then
        return true;
    end;

    if not u24.Local[p169] then
        local _ = u24.Global[p169];
    end;

    for _, v in pairs({ "Local", "Global" }) do
        local v170 = u24[v];

        if v170 then
            local v171 = v170[p169];

            if v171 == nil and v170[p169 .. "1"] then
                for i = 1, 100 do
                    v171 = v170[p169 .. i];

                    if not v171 then
                        break;
                    end;

                    if v171.IsPlaying then
                        return true;
                    end;

                    local _ = i;
                end;
            end;

            if v171 then
                return v171.IsPlaying;
            end;
        end;
    end;

    return false;
end;

local function u182(p173, p174, p175, p176) -- Line: 548
    -- upvalues: u172 (copy), u24 (copy)
    local v177 = u172(p173);
    local v178 = nil;

    for i, v in pairs(u24) do
        local v179 = v[p173];
        local v180;

        if v179 == nil and v[p173 .. "1"] then
            v180 = i;
            local v181 = v;

            for i2 = 1, 100 do
                if not v181[p173 .. i2] then
                    v179 = v181[p173 .. math.random(1, i2 - 1)];
                    break;
                end;

                local _ = i2;
            end;
        else
            v180 = i;
        end;

        if v179 ~= nil then
            if not v177 then
                v179:Play(p175 or 0.1, p176 or 1, p174 or 1);
            end;

            if v180 == "Local" then
                if v177 or not (Run:IsStudio() and p173:find("Reload")) then
                    v178 = v179;
                else
                    print(p173, v179.Length / (p174 or 1));
                    v178 = v179;
                end;
            end;
        end;
    end;

    return v178;
end;

local function u188(p183, p184) -- Line: 572
    -- upvalues: u31 (ref), u24 (copy)
    if u31 and u31.Kind == p183 then
        u31.Cancelled = true;
    end;

    for _, v in pairs(u24) do
        local v185 = v[p183];

        if v185 == nil then
            if v[p183 .. "1"] then
                local v186 = v;

                for i = 1, 100 do
                    local v187 = v186[p183 .. i];

                    if not v187 then
                        break;
                    end;

                    v187:Stop();
                    local _ = i;
                end;
            end;
        else
            v185:Stop(p184);
        end;
    end;
end;

local function u190(p189) -- Line: 590
    -- upvalues: u24 (copy)
    for i, v in pairs(u24) do
        if i ~= "Local" or not p189 then
            for _, v2 in pairs(v) do
                v2:Stop();
            end;
        end;
    end;
end;

local u191 = nil;
local u192 = nil;

local function u194() -- Line: 600
    -- upvalues: u10 (ref), u11 (ref), u36 (ref), u37 (ref), u192 (ref), u73 (ref), u97 (ref), Scope (copy), Toolbar (copy), u41 (ref), u190 (copy), u24 (copy), u105 (ref), script_Parent (copy)
    if u10 then
        u10:Destroy();
    end;

    u10 = nil;
    local v193;

    if u11 then
        v193 = u11.Name;
        u11:Destroy();
    else
        v193 = nil;
    end;

    u11 = nil;
    script:SetAttribute("Equipped", 0);
    script:SetAttribute("Using", false);
    script:SetAttribute("CanUse", nil);
    script:SetAttribute("SReduction", nil);
    script:SetAttribute("LocalAmmo", 0);
    script:SetAttribute("HasPrimaryAction", false);
    script:SetAttribute("IsBow", false);
    script:SetAttribute("CanReload", false);
    script:SetAttribute("EquippedType", nil);
    script:SetAttribute("CanInspect", false);
    script:SetAttribute("CanThrow", false);
    script:SetAttribute("EquippedName", nil);
    script:SetAttribute("ThermalSightIn", 0);
    u36 = 0;
    u37 = 0;

    if mobileADSToggled then
        mobileADSToggled = false;
        u192();
    end;

    local l_mobileAimFire = mobileAimFire;
    l_mobileAimFire.Hold = l_mobileAimFire.Hold + 1;
    mobileAimFire.Tap = false;

    if mobileAimFire.Raised then
        mobileAimFire.Raised = false;
        u192();
    end;

    if not isCrosshairAlwaysOn() then
        u73 = 1;
    end;

    u97 = 0;
    Scope.Visible = false;

    if CameraController:GetAttribute("UI") then
        Toolbar.Visible = true;
    end;

    u41 = false;
    u190(true);
    u24.Local = {};

    for _, v in u24.Global do
        v:Destroy();
    end;

    u24.Global = {};

    for _, v in u24.Camera do
        v:Destroy();
    end;

    u24.Camera = {};
    WheelController.Close:Invoke("Reload");
    u105 = false;
    local PrimaryPart = script_Parent.PrimaryPart;

    if PrimaryPart and v193 then
        for _, child in pairs(PrimaryPart:GetChildren()) do
            if child.Name:sub(1, v193:len()) == v193 and v193:sub(v193:len() - 4) ~= "Shoot" then
                child:Stop();
            end;
        end;
    end;
end;

local function _(p195) -- Line: 673
    -- upvalues: u43 (ref), ItemClass (copy)
    if type(p195) ~= "table" then
        return;
    end;

    u43 = ItemClass.AttachmentStats(p195, script:GetAttribute("Aiming"));
end;

local function u204(p196) -- Line: 678
    -- upvalues: u43 (ref), u44 (ref), u45 (ref), u46 (ref), u10 (ref), u24 (copy), u188 (copy), u172 (copy), u182 (copy), WeldModule (copy), u14 (ref), u11 (ref), ItemClass (copy), Items (copy), u20 (ref), VFXModule (copy)
    u43 = {};
    u44 = nil;
    u45 = nil;
    u46 = nil;

    if not u10 then
        return;
    end;

    local v197 = type(p196) == "table";

    if v197 and u24.Local.Loaded then
        local Ammo = p196.Ammo;

        if Ammo and Ammo.Amount > 0 then
            u188("Unloaded", 0);

            if not u172("Loaded") then
                u182("Loaded", 1, 0);
            end;
        else
            u188("Loaded", 0);

            if not u172("Unloaded") then
                u182("Unloaded", 1, 0);
            end;
        end;
    end;

    local v198, v199, v200 = WeldModule:WeldAttachments(u14, p196, nil, nil, nil, u11:GetScale());
    u44 = v198;
    u45 = v199;
    u46 = v200;

    if type(p196) == "table" then
        u43 = ItemClass.AttachmentStats(p196, script:GetAttribute("Aiming"));
    end;

    local v201 = false;

    for _, v in pairs(v197 and p196.Attachments or {}) do
        local v202 = Items[v.ID];

        if v202 and v202.AttachmentType == "Sight" then
            v201 = true;
        else
            local AttachmentStats = v202.AttachmentStats;

            if u20 and (AttachmentStats and AttachmentStats.Toggle) then
                local v203 = u20:FindFirstChild(v202.Name);

                if v203 then
                    if v202.Name == "Weapon Flashlight" then
                        v203.Base.Light.Enabled = v.On;
                    elseif v202.Name:find(" Lasersight") then
                        local Laser = v203.Laser;
                        Laser.Laser.Enabled = v.On;

                        if v.On then
                            VFXModule:InitializeLaser(Laser);
                        end;
                    end;
                end;
            end;
        end;
    end;

    if u24.Local.SightFix then
        if v201 and not u172("SightFix") then
            u182("SightFix");

            return;
        end;

        if not v201 and u172("SightFix") then
            u188("SightFix");
        end;
    end;
end;

local function u214() -- Line: 729
    -- upvalues: u11 (ref), u15 (ref), WeldModule (copy)
    if not (u11 and (u15 and u15.Parent)) then
        return;
    end;

    local v205 = Player:GetAttribute("ArmorSleeves") or "";
    local string_split_ret = string.split(v205, "^");
    local Scale = u11:GetScale();

    for _, child in pairs(u15:GetChildren()) do
        local Name = child.Name;

        if Name:sub(1, 5) == "Armor" and child:IsA("Model") then
            local v206 = Name:sub(6);
            local v207 = child;
            local v208 = false;

            for _, v in pairs(string_split_ret) do
                if v == v206 then
                    v208 = true;
                    break;
                end;
            end;

            if not v208 then
                v207:Destroy();
            end;
        end;
    end;

    for _, v in pairs(string_split_ret) do
        if v and v ~= "" then
            local v209, v210 = unpack(string.split(v, "/"));
            local v211 = Sleeves[v209][v210]:Clone();

            if Scale ~= 1 then
                v211:ScaleTo(Scale);
            end;

            local v212 = WeldModule:FullyWeldModels(v211, u15, true);
            local v213 = v;

            for _, v2 in pairs(v212) do
                v2.Name = "Armor:" .. v213;
            end;
        end;
    end;
end;

local function v215() -- Line: 761
    -- upvalues: u124 (ref)
    u124 = true;
end;

local function u224(p216, p217) -- Line: 767
    -- upvalues: ToolInfo (copy)
    if type(p216) ~= "table" then
        p216 = nil;
    end;

    local v218;

    if p217 then
        v218 = ToolInfo[p217];
    else
        v218 = p217;
    end;

    if v218 then
        v218 = v218.Weapon;
    end;

    local l_script = script;
    local v219;

    if type(v218) == "table" and (v218.CustomUse ~= true and p216 ~= nil) then
        v219 = p216.Type ~= "Bench";
    else
        v219 = false;
    end;

    l_script:SetAttribute("HasPrimaryAction", v219);
    local v220;

    if type(v218) == "table" then
        v220 = v218.IsBow == true;
    else
        v220 = false;
    end;

    script:SetAttribute("IsBow", v220);
    local v221;

    if p216 == nil or p216.AmmoType == nil then
        v221 = false;
    else
        v221 = not v220;
    end;

    script:SetAttribute("CanReload", v221);
    local v222;

    if p216 == nil then
        v222 = nil;
    else
        v222 = p216.Type or nil;
    end;

    script:SetAttribute("EquippedType", v222);
    local l_script2 = script;
    local v223;

    if p216 == nil or (type(v218) ~= "table" or type(v218.ThrowInfo) ~= "table") then
        v223 = false;
    else
        v223 = v218.ThrowInfo.Logic == "Normal";
    end;

    l_script2:SetAttribute("CanThrow", v223);

    if p216 == nil or not p217 then
        p217 = nil;
    end;

    script:SetAttribute("EquippedName", p217);
end;

local function u242(p225, p226, p227) -- Line: 789
    -- upvalues: Items (copy), u24 (copy), u10 (ref), u194 (copy), u224 (copy), Humanoid (copy), ToolInfo (copy), u11 (ref), u13 (ref), u14 (ref), u15 (ref), u16 (ref), u20 (ref), u18 (ref), u19 (ref), u22 (ref), u21 (ref), u17 (ref), CFrame_new_ret3 (ref), u23 (ref), WeldModule (copy), script_Parent (copy), u168 (copy), u204 (copy), VFXModule (copy), u124 (ref), SettingsModule (copy), Highlight (copy), CFrame_new_ret4 (ref), SoundModule (copy), u108 (ref), u47 (ref), u48 (ref), u51 (ref), u182 (copy)
    local v228 = InventoryController.Fetch:Invoke("Toolbar");
    local v229;

    if v228 then
        v229 = v228[p225 or script:GetAttribute("Equipped")];

        if v229 == nil then
            v229 = false;
        elseif v229 == 0 then
            v229 = false;
        end;
    else
        v229 = nil;
    end;

    local v230;

    if v229 then
        v230 = Items[v229.ID];
    else
        v230 = v229;
    end;

    local v231;

    if v230 then
        v231 = v230.Type == "Bench" and "Blueprint" or v230.Name;
    else
        v231 = v230;
    end;

    local Attribute = script:GetAttribute("Equipped");

    if Attribute > 0 and (u24.Local.Idle == nil and u24.Global.Idle or u10 and (Attribute ~= p225 or v230 and u10.Name ~= v230.Name)) then
        u194();
    end;

    u224(v230, v231);

    if not (v229 and (Humanoid.Parent and Humanoid.Health > 0)) then
        return;
    end;

    local v232 = ToolInfo[v231];
    local v233 = VMs:FindFirstChild(v231);

    if not (v233 and v232) then
        return;
    end;

    local Weapon = v232.Weapon;
    local Offsets = v232.Offsets;
    local Skin = v229.Skin;
    local v234 = v233:FindFirstChild(Skin) or v233:FindFirstChild("Default");
    local v235 = nil;

    if v234 then
        v234 = v234:Clone();
        v234.Name = v231;
        v234:SetAttribute("_", true);

        if u11 and u11 ~= u10 then
            u11:Destroy();
        end;

        if u10 then
            u10:Destroy();
        end;

        u10 = nil;
        u11 = nil;
        u13 = v234:WaitForChild("HumanoidRootPart");
        u14 = v234:WaitForChild("Weapon");
        u15 = v234:WaitForChild("Arms");
        u16 = u15:WaitForChild("RightArm");
        u20 = u14:FindFirstChild("Attachments");
        u18 = u14:FindFirstChild("AimFront");
        u19 = u14:FindFirstChild("AimBack");
        u22 = u14:FindFirstChild("CasingRelease");
        u21 = u14:FindFirstChild("FlashPart");
        u17 = u14:FindFirstChild("Handle") or u14.Main;
        require(Modules:WaitForChild("HandFit"))(u14.Parent);

        if u14:FindFirstChild("ReloadMissile") and v229.Ammo then
            u14.ReloadMissile:SetAttribute("Ammo", v229.Ammo.ID);
        end;

        CFrame_new_ret3 = Offsets[`Local{Skin}`] or Offsets.Local;
        u23 = Offsets.RootPartBased;

        if u19 then
            u19.CFrame = CFrame.new(u19.Position, u18.Position) * (Offsets.SightBack or CFrame.new());
            WeldModule:WeldParts(u19, u17);
        end;

        u11 = v234;
        u10 = v234;

        for _, v in pairs(u15 and u15:GetChildren() or {}) do
            if v:IsA("BasePart") then
                local v236 = script_Parent:FindFirstChild(v.Name:find("Left") and "LeftUpperArm" or "RightUpperArm");

                if v236 then
                    v.Color = v236.Color;
                end;
            end;
        end;

        u11 = v234;
        u10 = v234;
        v234.Parent = Camera;
        u168(v233, p226, Skin);
        u204(v229);
        ReadGraphicsSettings();

        if Skin ~= "Default" and not vmGraphics.SkinEffects then
            VFXModule:StripSkinEffects(u14, v233:FindFirstChild("Default"));
        end;

        u124 = true;
        local Setting = SettingsModule.GetSetting("Graphics", "Outline Transparency");

        if SettingsModule.GetSetting("Graphics", "Toggle Outline") == true and Setting < 1 then
            v235 = Highlight:Clone();
            v235.OutlineTransparency = Setting;
            v235.Parent = u11;
            v235.Enabled = true;
        end;

        CFrame_new_ret4 = u19 and u13.CFrame:ToObjectSpace(u19.CFrame):inverse() or Offsets.Aim;

        if script_Parent.PrimaryPart then
            local Equip = script_Parent.PrimaryPart:FindFirstChild("Equip");

            if Equip then
                SoundModule:PlaySound(Equip);
            end;
        end;
    else
        u168(v233, p226, Skin);
    end;

    local v237;

    if u10 == nil then
        v237 = false;
    else
        v237 = (u24.Local.Inspect or u24.Local.Inspect1) ~= nil;
    end;

    script:SetAttribute("CanInspect", v237);
    local l_script = script;
    local v238;

    if type(Weapon) == "table" then
        v238 = Weapon.CanSprintWhileAttacking;
    else
        v238 = false;
    end;

    l_script:SetAttribute("CanUse", v238);
    local l_script2 = script;
    local v239;

    if type(Weapon) == "table" then
        v239 = Weapon.SReduction;
    else
        v239 = false;
    end;

    l_script2:SetAttribute("SReduction", v239);
    script:SetAttribute("Equipped", p225);
    local Ammo = v229.Ammo;
    script:SetAttribute("LocalAmmo", Ammo and Ammo.Amount or 0);

    for _, child in pairs(VM_PARTS:GetChildren()) do
        if child ~= v234 then
            child:Destroy();
        end;
    end;

    u108 = true;
    u47 = "None";
    u48 = "None";
    u51 = false;
    u182("Idle");
    local v240;

    if Weapon then
        local v241;

        if type(Weapon.EquipAnimSpeed) == "table" then
            v241 = Weapon.EquipAnimSpeed[v229.Skin or "Default"] or Weapon.EquipAnimSpeed.Default;
        else
            v241 = Weapon.EquipAnimSpeed;
        end;

        v240 = v241 or 1;
    else
        v240 = 1;
    end;

    u182("Equip", v240 * (p227 or 1));
    task.wait(0.1);

    if v234 and v234.Parent then
        v234.Parent = VM_PARTS;

        if v235 and v235.Parent then
            v235.Adornee = u11;
        end;
    end;
end;

local function u246(p243) -- Line: 922
    -- upvalues: u108 (ref), u11 (ref), u15 (ref), u14 (ref), u20 (ref)
    if p243 == u108 or not u11 then
        return;
    end;

    local v244 = {};

    for _, child in pairs(u15:GetChildren()) do
        if child:IsA("Model") then
            table.insert(v244, child);
        end;
    end;

    for _, v in pairs({
        u15,
        u14,
        u20 and u20:GetChildren() or {},
        unpack(v244)
    }) do
        for _, v2 in pairs(type(v) == "table" and v and v or { v }) do
            local v245 = v2;

            for _, descendant in pairs(v2:GetDescendants()) do
                if descendant:IsA("BasePart") then
                    local Attribute = descendant:GetAttribute("OrigTrans");

                    if Attribute then
                        if descendant.Name == "RailExtender" or descendant.Parent ~= v245 then
                            descendant.LocalTransparencyModifier = p243 and 0 or 1;
                        else
                            descendant.Transparency = p243 and Attribute and Attribute or 1;
                        end;

                        if descendant.Name == "Bolt" then
                            for i, child in pairs(descendant:GetChildren()) do
                                if child:IsA("Beam") then
                                    child.Enabled = p243;
                                end;
                            end;
                        end;
                    elseif descendant.Transparency ~= 1 then
                        Attribute = descendant.Transparency;
                        descendant:SetAttribute("OrigTrans", Attribute);

                        if descendant.Name == "RailExtender" or descendant.Parent ~= v245 then
                            descendant.LocalTransparencyModifier = p243 and 0 or 1;
                        else
                            descendant.Transparency = p243 and Attribute and Attribute or 1;
                        end;

                        if descendant.Name == "Bolt" then
                            for i, child in pairs(descendant:GetChildren()) do
                                if child:IsA("Beam") then
                                    child.Enabled = p243;
                                end;
                            end;
                        end;
                    end;
                end;
            end;
        end;
    end;

    u108 = p243;

    return true;
end;

local function u250(p247, p248, p249) -- Line: 956
    -- upvalues: u101 (copy)
    u101.Code = math.random(1, 100000000);
    u101.X = 0;
    u101.Increment = 1.5 / p249;
    u101.PrevPos = typeof(u101.Pos) ~= "Vector3" and Vector3.new(0, 0, 0) or u101.Pos;
    u101.PrevRot = typeof(u101.Rot) ~= "Vector3" and Vector3.new(0, 0, 0) or u101.Rot;
    u101.NewPos = p247;
    u101.NewRot = p248;
end;

local function u261(p251, p252) -- Line: 966
    -- upvalues: u130 (ref), u131 (ref), u132 (ref), u129 (copy), Vector3_new_ret (ref)
    if not p251 then
        return;
    end;

    local v253 = (p251.Strength or Vector3.new(1, 1, 1)) * (p252 or 1);
    local v254 = p251.Speed or 1;
    local v255 = p251.Angles or { -75, 75 };
    local _ = p251.SnapBack;
    local v256 = p251.DelayTime or 0;

    if v253 == 0 or v254 <= 0 then
        return;
    end;

    if v256 > 0 then
        task.wait(v256);
    end;

    u130 = 0;
    u131 = 0;
    u132 = 0.15 * v254;
    local math_random_ret = math.random(v255[1], v255[2]);
    local math_rad_ret = math.rad(math_random_ret);
    local v257 = math.sin(math_rad_ret) / 300 * v253.X;
    local v258 = math.cos(math_rad_ret) / 225 * v253.Y;
    local math_random_ret2 = math.random(-15, 15);
    local v259 = math.rad(math_random_ret2) / 15 * v253.Z;
    local v260 = -0.005235987755982988 * v253.Y;
    u129.Damper = 0.6;
    u129.Speed = 20;
    Vector3_new_ret = Vector3.new(v257, v258, v259);
    task.wait(0.15 * v254);
    u129.Damper = 0.4;

    if p251.SnapBack then
        u129.Speed = 30;
        Vector3_new_ret = Vector3.new(-v257, -v258 + v260, -v259);
        task.wait(0.15 * v254);
        u129.Speed = 20;
        Vector3_new_ret = Vector3.new(0, -v260, 0);
        task.wait(0.175 * v254);
    end;

    Vector3_new_ret = Vector3.new();
end;

local function u265(p262) -- Line: 1001
    -- upvalues: u74 (ref), HitMarker (copy), TweenUtil (copy)
    Sound:PlayLocalSound(Sound[p262]);
    u74 = 0;
    HitMarker.Rotation = math.random(430, 470) / 10;
    local v263 = p262 == "HitHead" and true or p262 == "HitRotor";

    for _, child in pairs(HitMarker:GetChildren()) do
        if child:IsA("GuiObject") then
            if not HitMarker.Visible then
                child.BackgroundColor3 = vmGraphics.HitColor;
            end;

            local v264;

            if v263 then
                v264 = vmGraphics.HeadColor;
            else
                v264 = vmGraphics.HitColor;
            end;

            TweenUtil:Tween(child, "BackgroundColor3", v264, 0.09, "Quart", "In");
        end;
    end;
end;

local function _(p266) -- Line: 1024
    return p266.X ^ 2 + p266.Y ^ 2 + p266.Z ^ 2;
end;

local function u272(p267, p268, p269) -- Line: 1028
    -- upvalues: u10 (ref), u11 (ref), u272 (ref)
    if not (u10 and u11) then
        return;
    end;

    local HumanoidRootPart = u10.HumanoidRootPart;
    local HumanoidRootPart2 = u11.HumanoidRootPart;

    for _, child in pairs(p267:GetChildren()) do
        local v270 = p268:FindFirstChild(child.Name);

        if v270 then
            if child.Name ~= "HumanoidRootPart" and (child:IsA("BasePart") and v270:IsA("BasePart")) then
                local v271 = HumanoidRootPart.CFrame:ToObjectSpace(child.CFrame);
                v270.CFrame = HumanoidRootPart2.CFrame * v271;
            end;

            u272(child, v270, p269);
        end;
    end;
end;

local function u293(p273, p274, p275, p276) -- Line: 1066
    -- upvalues: u5 (copy), u265 (copy), VFXModule (copy)
    local v277 = p273[1];
    local v278 = p273[2];
    local v279 = p273[3];
    local v280 = p273[4];
    local v281 = p273[5];
    local v282 = p273[6];
    local v283 = p273[7] or {};
    local v284 = v277 and v277.Parent;

    if v284 then
        if v278 then
            v278 = v277.CFrame:PointToObjectSpace(v278);
        end;
    else
        v278 = v284;
    end;

    if v280 then
        v280 = v280.Name;
    end;

    if v278 and (v279 and v278 == v279) then
        return;
    end;

    local v285 = {
        v282,
        v281,
        v280,
        v279,
        v278 or "nil",
        v277
    };

    if p273[8] or p273[9] then
        v285[7] = p273[8];
        v285[8] = p273[9];
    end;

    u5("Fire", "k@\218v4\1\236\153i\187\169v\148\191\230\193\216\130\176g", "\147?%\162K\200\129\236e\1-\228\211\151\188\184\168\148\29D", unpack(v285));

    if not (v277 and v277.Parent) then
        return;
    end;

    local v286 = v277.Parent:FindFirstChild("Humanoid") or v277.Parent.Parent:FindFirstChild("Humanoid");
    local v287;

    if v277.Parent.Name == "MilitaryHitbox" or (v277.Parent.Name == "ZombieHitbox" or v277.Parent.Name == "AnimalHitbox") then
        v287 = v277.Parent;
    else
        v287 = false;
    end;

    local v288;

    if v286 or not (v277.Parent:GetAttribute("Health") and (v277.Parent.Name == "AttackHeli" or v277.Parent.Name == "BTR")) then
        v288 = v277.Parent.Parent and v277.Parent.Parent:GetAttribute("Health") and (v277.Parent.Parent.Name == "AttackHeli" and true or v277.Parent.Parent.Name == "BTR");
    else
        v288 = true;
    end;

    local v289;

    if p275 == true then
        v289 = true;
    elseif p275 then
        v289 = p275 ~= "Stick";
    else
        v289 = p275;
    end;

    if not (v286 or (v288 or v287)) then
        if not v289 then
            if p274 and (p274[1] and p274[1].Parent) then
                p273 = p274 or p273;
            end;

            task.defer(VFXModule.CreateHole, VFXModule, p273[1], p273[2], p273[3], p273[4], nil, p275 == "Stick");
        end;

        return;
    end;

    local v290 = v286 or (v288 or v287);
    local v291 = v283[v290];
    local v292;

    if v286 or v287 then
        v292 = v277.Name == "Head" and "HitHead" or "Hit";
    else
        v292 = (v277:GetAttribute("RotorBonus") or 0) > 0 and "HitRotor" or "Hit";
    end;

    if not v291 then
        v291 = {};
        v283[v290] = v291;
    end;

    if not v291[v292] then
        v291[v292] = true;

        if not p276 then
            u265(v292);

            if v287 then
                npcMarker.Count = (os.clock() - npcMarker.At < 1 and npcMarker.Count or 0) + 1;
                npcMarker.At = os.clock();
            end;
        end;
    end;

    if v289 then
        return;
    end;

    if not v288 then
        task.defer(VFXModule.CreateBlood, VFXModule, unpack(p273));

        return;
    end;

    if p274 and (p274[1] and p274[1].Parent) then
        p273 = p274 or p273;
    end;

    task.defer(VFXModule.CreateHole, VFXModule, p273[1], p273[2], p273[3], p273[4], nil, p275 == "Stick");
end;

local function u302(p294, p295, p296, p297) -- Line: 1137
    -- upvalues: u11 (ref), u194 (copy), u242 (copy)
    local v298 = p297 or tick();
    local v299;

    if p295.Amount == 1 then
        v299 = true;
    else
        v299 = false;
    end;

    while tick() - v298 < p294 and u11 == u11 do
        task.wait();
    end;

    local v300 = InventoryController.Fetch:Invoke("Toolbar");
    local v301;

    if v300 then
        v301 = v300[script:GetAttribute("Equipped")];

        if v301 == nil then
            v301 = false;
        elseif v301 == 0 then
            v301 = false;
        end;
    else
        v301 = nil;
    end;

    if v301 then
        if v301.ID == p295.ID then
            if v299 and v301.Amount == 1 then
                u194();

                return;
            end;

            local Attribute = script:GetAttribute("Equipped");
            u194();
            u242(Attribute, nil, p296);
        end;
    else
        u194();
    end;
end;

function ChooseRandom(p303)
    local math_random_ret = math.random(1, 100);
    local v304 = 0;

    for i, v in p303 do
        v304 = v304 + v[1];

        if v304 >= math_random_ret then
            return math.random(v[2] * 100, v[3] * 100) / 100, i;
        end;
    end;
end;

local function u506(u305) -- Line: 1171
    -- upvalues: u32 (ref), u35 (ref), u123 (ref), Items (copy), u172 (copy), u105 (ref), ToolInfo (copy), script_Parent (copy), SoundModule (copy), SettingsModule (copy), Humanoid (copy), u48 (ref), u66 (ref), u33 (ref), u47 (ref), u191 (ref), u49 (ref), u192 (ref), u50 (ref), u14 (ref), u182 (copy), u11 (ref), u43 (ref), u188 (copy), u151 (copy), u46 (ref), u21 (ref), VFXModule (copy), u92 (ref), u96 (ref), u93 (ref), RaycastUtil (copy), u7 (copy), u293 (copy), u5 (copy), u250 (copy), TableUtil (copy), u101 (copy), u99 (ref), u100 (ref), u102 (ref), CFrame_new_ret6 (ref), u261 (copy), u51 (ref), u24 (copy), u17 (ref), u6 (copy), u302 (copy), u8 (copy), u9 (copy), u135 (copy)
    if WheelController:GetAttribute("Open") then
        return;
    end;

    u32 = true;

    if script:GetAttribute("Using") then
        u35 = tick();

        return;
    end;

    if u123 then
        task.cancel(u123);
    end;

    u123 = task.spawn(function() -- Line: 1181
        -- upvalues: u32 (ref), Items (ref), u172 (ref), u105 (ref), ToolInfo (ref), script_Parent (ref), SoundModule (ref), SettingsModule (ref), Humanoid (ref), u48 (ref), u66 (ref), u33 (ref), u47 (ref), u191 (ref), u49 (ref), u192 (ref), u50 (ref), u14 (ref), u182 (ref), u11 (ref), u43 (ref), u188 (ref), u151 (ref), u46 (ref), u21 (ref), VFXModule (ref), u92 (ref), u96 (ref), u93 (ref), RaycastUtil (ref), u7 (ref), u293 (ref), u5 (ref), u250 (ref), TableUtil (ref), u101 (ref), u99 (ref), u100 (ref), u102 (ref), CFrame_new_ret6 (ref), u261 (ref), u51 (ref), u24 (ref), u17 (ref), u305 (copy), u6 (ref), u302 (ref), u8 (ref), u9 (ref), u135 (ref), u35 (ref)
        local v306 = false;
        local v307 = false;
        local v308 = false;

        while true do
            local u309, v310, v311, u312, v313, v314, v315, v316, v317, v318, v319, v320, v321, v322, v323, v324, u325, v326, v327, v328, v329, v330, u331, v332, v333, v334, v335, v336, v337, v338, u339, v340, v341, v342, v343, v344, v345, v346, v347, u348, v349, v350, v351, v352, v353, v354, v355, v356, v357, v358, u359, u360, v361, v362, v363, v364, u365, u366, v367, v368, v369, v370, u371, v372, v373, v374, v375, v376, v377, v378, v379, v380, v381, v382, v383, v384, v385, v386, v387, v388, u389, v390, v391, u392, v393, v394, v395, v396, v397, v398, v399, u400, v401, u402, u403, v404, v405, v406, v407, u408, u409, v410, v411, v412, u413, v414, u415, v416, v417, v418, v419, v420, v421, u422, v423, v424, v425, u426, v427, u428, v429, v430, v431, v432, v433, u434, v435, v436, v437, v438, v439, v440, v441, u442, v443, v444, v445, v446, u447, u448, v449, u450, v451, v452, v453, v454, v455, v456, v457, v458, u459, v460, v461, v462, v463, u464, v465, v466, v467, v468, v469, v470, u471, v472, v473, v474, v475, v476, v477, v478, v479, v480, v481, v482, v483;
            local u32, v308, u309, v310, v311, u312, v313, v306, v314, u47, v315, v316, v317, u48, v318, v319, v320, v321, v322, v323, v324, u325, v326, v327, v328, v329, v330, u331, v332, v333, v334, v335, v336, v337, v338, u339, v340, v341, v342, v343, v344, v345, v346, v347, u348, v349, v350, v351, v352, v353, v354, v355, v356, v357, v358, u359, u360, v361, v362, v363, v364, u365, u366, v367, v368, v369, v370, u371, v372, v373, v374, v375, v376, v377, v378, v379, v380, v381, v382, v383, v384, v385, v386, v387, v388, u389, v390, v391, u392, v393, v394, v395, v396, v397, v398, v399, u400, u96, v401, u402, u403, v404, v405, v406, v407, u408, u409, v410, v411, v412, u413, v414, u415, v416, v417, v418, v419, v420, v421, u422, v423, v424, v425, u426, v427, u428, v429, v430, v431, v432, v433, u434, v435, v436, v437, v438, v439, v440, v441, u442, v443, v444, v445, v446, u447, u448, v449, u450, v451, v452, v453, v454, v455, v456, v457, v458, u459, v460, v461, v462, v463, u100, u464, v465, v466, v467, v468, v469, v470, u471, v472, v473, v474, v475, v476, v477, u92, u51, v478, v479, v480, u102, u99, v481, v482, v483;
            local v484 = 0;

            while true do
                if v484 == 0 then
                    v484 = -1;

                    if not (u32 or v308) then
                        script:SetAttribute("Using", false);

                        return;
                    end;

                    local v485 = InventoryController.Fetch:Invoke("Toolbar");

                    if v485 then
                        u309 = v485[script:GetAttribute("Equipped")];

                        if u309 == nil then
                            u309 = false;
                        elseif u309 == 0 then
                            u309 = false;
                        end;
                    else
                        u309 = nil;
                    end;

                    u312 = nil;

                    if u309 then
                        v310 = u309.Ammo;
                        v311 = Items[u309.ID];
                    else
                        v310 = nil;
                        v311 = nil;
                    end;

                    if v310 then
                        u312 = Items[v310.ID].AmmoStats;
                    end;

                    v313 = script:GetAttribute("LocalAmmo");

                    if v311 and (v311.Type ~= "Bench" and not (u172("Equip") or (u105 or (InventoryController:GetAttribute("Open") or not (u309 and (not v311.MaxDurability or u309.Durability > 0)))))) then
                        v484 = 1;
                        continue;
                    end;

                    Run.Heartbeat:Wait();
                    v306 = false;
                    v484 = 15;
                    continue;
                elseif v484 == 1 then
                    v484 = -1;
                    v319 = v311.Type;
                    v315 = v311.Name;
                    v316 = ToolInfo[v315];

                    if not v316 then
                        return;
                    end;

                    v317 = v316.Weapon;

                    if v317 and v317.CustomUse then
                        return;
                    end;

                    if v317 == nil then
                        v314 = false;
                    else
                        v314 = v317.ThrowInfo;
                    end;

                    if v317 == nil then
                        v320 = false;
                    else
                        v320 = v317.IsBow;
                    end;

                    v318 = v316.Melee;
                    v321 = v316.Shake;

                    if v319 == "Gun" and (script_Parent.PrimaryPart and (v307 == false and (v317 and (v317.IgnoreEmptyClick ~= true and (v310 == nil or v313 <= 0))))) then
                        local v486 = script_Parent.PrimaryPart:FindFirstChild(v311.Name .. "DryFire") or script_Parent.PrimaryPart:FindFirstChild("GunEmpty");

                        if v486 then
                            SoundModule:PlaySound(v486);
                            v307 = true;
                        end;
                    end;

                    if v319 == "Gun" and not (v320 or v310 ~= nil and v313 > 0) and (v317 and (v317.IgnoreEmptyClick ~= true and (SettingsModule.GetSetting("General", "Auto Reload Weapon") == true and (os.clock() - (script:GetAttribute("AutoReloadAt") or 0) > 1 and HasReserveAmmo())))) then
                        script:SetAttribute("AutoReloadAt", os.clock());
                        script:SetAttribute("Using", false);
                        task.spawn(function() -- Line: 1227
                            script.MobileReload:Fire(true);
                            Run.Heartbeat:Wait();
                            Run.Heartbeat:Wait();
                            Run.Heartbeat:Wait();
                            script.MobileReload:Fire(false);
                        end);
                    end;

                    if not ((v319 == "Gun" and (v310 ~= nil and v313 > 0) or v319 == "Tool" and (v317 and v317.Cooldown)) and ((Humanoid.SeatPart == nil or Humanoid.SeatPart.Name ~= "VehicleSeat") and not ((not (v320 and (u48 == "Holding" or u48 == "NoneJump")) or WaterController:GetAttribute("IsSwim")) and (v320 or v315 == "Lighter" and WaterController:GetAttribute("IsSwim") or not (v318 and v318.MeleeChecks) and tick() - u66 < 0.1)))) then
                        Run.Heartbeat:Wait();
                        v306 = false;
                        v484 = 9;
                        continue;
                    end;

                    local v487;

                    if v317.AimDownSpeed == nil or not (v314 and (u33 ~= false and u47 ~= "Holding")) then
                        v487 = v319 ~= "Gun" and true or not CameraController:GetAttribute("ViewmodelCFrame");
                    else
                        v487 = false;
                    end;

                    if v317.RequiresLock and not script:GetAttribute("HomingLocked") then
                        v487 = false;
                        local v488 = not v307 and script_Parent.PrimaryPart and script_Parent.PrimaryPart:FindFirstChild(v311.Name .. "DryFire");

                        if v488 then
                            SoundModule:PlaySound(v488);
                            v307 = true;
                        end;
                    end;

                    script:SetAttribute("Using", v487);

                    if v319 == "Gun" then
                        CameraController:SetAttribute("FreeLooking", false);
                    end;

                    if not v487 then
                        Run.Heartbeat:Wait();
                        v306 = false;
                        v484 = 9;
                        continue;
                    end;

                    if v317.RequiresAim then
                        v484 = 14;
                        continue;
                    end;

                    v484 = 2;
                    continue;
                elseif v484 == 2 then
                    v484 = -1;

                    if v315 == "Salvaged Shotgun" then
                        v484 = 3;
                        continue;
                    end;

                    if v319 == "Gun" then
                        v460 = v316.Spread;
                        v367 = v316.Bullet;
                        v423 = v316.Casing;
                        v410 = v316.Recoil;
                        u413 = v410.VM;
                        u426 = v410.Camera;
                        v443 = 1 - (u43.FireRateMult or 0);
                        v404 = 60 / v317.RPM * v443;
                        v349 = 60 / v317.BurstRPM * v443;

                        for v453 = 1, v317.Burst do
                            u188("Inspect", 0);
                            u188("Shoot", 0);
                            u182("Shoot", 1, 0);

                            if v423 and not v423.IgnoreShoot then
                                u151(v423);
                            end;

                            v452 = script:GetAttribute("Aiming");
                            v335 = u46 or u21;

                            if not (u43.Scope and v452) then
                                VFXModule:FlashPart(v335);
                            end;

                            v469 = script_Parent.PrimaryPart:FindFirstChild(v311.Name .. "Shoot");

                            if v469 then
                                SoundModule:PlayDuplicateSound(v469, nil, nil, true, u309.Skin);
                            end;

                            u92 = tick();
                            v385 = u309.Skin == "Hot Rod" and 0.75 or 1;
                            v336 = 1 + (v452 and u43.GunRecoilAimMult or 0);
                            v334 = v460[v452 and "Aiming" or "Hip"].ShootingExtra * (1 + (u43[(v452 and "Aim" or "Hip") .. "SpreadMult"] or 0)) * (u96 < 0.001 and 0 or u96) * (u312[(v452 and "Aim" or "Hip") .. "SpreadMult"] or 1);
                            u96 = math.min(u96 + 1 / v460.Shooting.BulletsForMax, 1);
                            v451 = u93 < 0.001 and 0 or math.floor(u93 * 100) / 100;
                            v372 = v334 < 0.001 and 0 or math.floor(v334 * 100) / 100;
                            v461 = v451 + v372;
                            v454 = CFrame.Angles(v367.Offset or 0, 0, 0);
                            v455 = Camera.CFrame;
                            v467 = workspace:GetServerTimeNow();
                            v326 = math.round(v467 * 10000);
                            v411 = Random.new(v326);
                            u447 = v411.NextInteger(v411, 1, 1000000000);
                            v358 = Random.new(v326);
                            v476 = v453;
                            v373 = {};

                            for v436 = 1, u312.Bullets or 1 do
                                v347 = {
                                    Radius = v358:NextNumber(0, math.floor(v461 * 100) / 100) / 500,
                                    Degree = v358:NextNumber(0, 6.283185307179586)
                                };
                                v384 = math.floor(v461 * 100) / 100;
                                v435 = math.max(1, v384) * 1000000000;
                                v347.ID = v358:NextInteger(1, (math.ceil(v435)));
                                table.insert(v373, v347);
                                v479 = v436;
                            end;

                            v445 = v335.Position - vmGraphics.Shift;
                            v463 = script_Parent.PrimaryPart.CFrame * CFrame.new(0, 1.5, 0);
                            u448 = {};
                            v395, v477 = RaycastUtil:MouseRaycast(u7, VFXModule.WithSeatedVehicles({ script_Parent, VFX_PARTS }));

                            if u43.HideTracer or not vmGraphics.LocalTracers and VFXModule.IsBulletTracer(u312.TracerName) then
                                v327 = "";
                            elseif table.find(VFXModule.TracerSkins, u309.Skin) then
                                v327 = u309.Skin .. "Bullet";
                            else
                                v327 = u312.TracerName;
                            end;

                            for v480, v444 in pairs(u312.Homing and {} or v373) do
                                v462 = v454 * CFrame.Angles(math.sin(v444.Degree) * v444.Radius, math.cos(v444.Degree) * v444.Radius, 0);
                                u359 = v444.ID;
                                v412 = VFXModule.CreateProjectile;
                                v456 = VFXModule;
                                v468 = {
                                    FilterType = "Blacklist",
                                    Position = v445,
                                    Direction = (CFrame.new(v445, v395) * v462).LookVector,
                                    PositionFirst = v463.p
                                };
                                v446 = RaycastParams.new();
                                v446.FilterType = Enum.RaycastFilterType.Include;
                                v446.FilterDescendantsInstances = { workspace.Terrain };
                                v446.IgnoreWater = true;

                                if workspace:Raycast(v463.p, v445 - v463.p, v446) then
                                    v374 = (v445 - v463.p).Unit;
                                else
                                    v374 = (v455 * v462).LookVector;
                                end;

                                v468.DirectionFirst = v374;
                                v468.Filters = {
                                    script_Parent,
                                    VFX_PARTS,
                                    Drops,
                                    Plants
                                };
                                v468.FilterFunction = u312.FilterType or "Hit";
                                v468.VisualizeRay = script:GetAttribute("DebugShowRays");
                                v468.Speed = v367.Speed * (1 + (u43.SpeedMult or 0)) * (u312.SpeedMult or 1);
                                v468.Gravity = v367.Gravity * (u312.GravityMult or 1);
                                v468.MaxRange = v367.MaxRange * (1 + (u43.RangeMult or 0)) * (u312.RangeMult or 1);
                                v468.Size = u312.BulletSize;
                                v468.TracerName = v327;

                                function v468.HitFunction(...) -- Line: 1405
                                    -- upvalues: u293 (ref), u447 (copy), u359 (copy), u448 (copy), u312 (ref)
                                    local v489 = { ... };
                                    u293({
                                        v489[1],
                                        v489[2],
                                        v489[3],
                                        v489[4],
                                        u447,
                                        u359,
                                        u448
                                    }, nil, u312.Impact);
                                end;

                                function v468.MissFunction() -- Line: 1409
                                    -- upvalues: u5 (ref), u359 (copy), u447 (copy)
                                    u5("Fire", "k@\218v4\1\236\153i\187\169v\148\191\230\193\216\130\176g", "\147?%\162K\200\129\236e\1-\228\211\151\188\184\168\148\29D", u359, u447);
                                end;

                                v457, v401 = pcall(v412, v456, v468);

                                if not v457 then
                                    warn(v401, " - BULLET CALCULATION ERROR");
                                end;
                            end;

                            v313 = v313 - 1;
                            script:SetAttribute("LocalAmmo", v313);
                            u5("Fire", "k@\218v4\1\236\153i\187\169v\148\191\230\193\216\130\176g", "\195\142 F\238#\146\194\31\20IO\145\130\1Q\140NP\134", v467, v311.Name, v455, v463:PointToObjectSpace(v445), v463, v451, v372, v395);
                            v369 = u250;
                            v437 = TableUtil:TableRandom(u413.Pos.X);
                            v375 = TableUtil:TableRandom(u413.Pos.Y);
                            v458 = Vector3.new(v437, v375, TableUtil:TableRandom(u413.Pos.Z)) * v385;
                            v424 = TableUtil:TableRandom(u413.Rot.Y);
                            v425 = math.rad(v424);
                            v328 = TableUtil:TableRandom(u413.Rot.X);
                            v386 = math.rad(v328) * v336;
                            v368 = TableUtil:TableRandom(u413.Rot.Z);
                            v329 = math.rad(v368) * v336;
                            v369(v458, Vector3.new(v425, v386, v329) * v385, u413.StartTime);
                            u360 = u101.Code;
                            u99 = 0;
                            u100 = u100 + 1;
                            u102 = tick();
                            v414, v427 = u426.RecoilStart(u100);
                            v330, v338 = u426.RecoilFinish(u100);
                            v387 = v414 + TableUtil:TableRandom(u426.Shake.Y);
                            v394 = v427 + TableUtil:TableRandom(u426.Shake.X);
                            v337 = -math.rad(v394);
                            u389 = math.rad(v387);
                            u415 = v337;
                            v388 = -math.rad(v338);
                            u331 = math.rad(v330);
                            u428 = v388;
                            u348 = tick();
                            u464 = 0;
                            u339 = 0;
                            u402 = 0;
                            u403 = u426.Duration - u426.FinishStart;
                            task.spawn(function() -- Line: 1455
                                -- upvalues: u43 (ref), u464 (ref), u426 (copy), u389 (ref), u415 (ref), CFrame_new_ret6 (ref), u402 (ref), u339 (ref), u403 (copy), u331 (ref), u428 (ref), u348 (copy), u413 (copy), u101 (ref), u360 (copy), u250 (ref)
                                local v490 = true;
                                local v491 = false;

                                while v490 or not v491 do
                                    local Attribute = script:GetAttribute("DebugFrameworkSpeed");
                                    local v492 = Run.Heartbeat:Wait() * Attribute;

                                    if v490 then
                                        local v493 = (script:GetAttribute("Aiming") and 0.7 or 1.2) * (StateController:GetAttribute("IsCrouch") and 0.75 or 1) * (1 + (u43.RecoilMult or 0)) * recoilInputMult();
                                        local v494 = u464;
                                        u464 = math.min(u464 + v492, u426.FinishStart);
                                        local v495 = (u464 - v494) / u426.FinishStart * v493;
                                        local CFrame_Angles_ret = CFrame.Angles(u389 * v495, u415 * v495, 0);
                                        CFrame_new_ret6 = CFrame_new_ret6 * CFrame_Angles_ret;
                                        Camera.CFrame = Camera.CFrame * CFrame_Angles_ret;
                                        local v496 = u402;
                                        u339 = math.min(u339 + v492, u426.Duration);
                                        u402 = math.clamp(u339 - u426.FinishStart, 0, u403);
                                        local v497 = (u402 - v496) / u403 * v493;
                                        local CFrame_Angles_ret2 = CFrame.Angles(u331 * v497, u428 * v497, 0);
                                        CFrame_new_ret6 = CFrame_new_ret6 * CFrame_Angles_ret2;
                                        Camera.CFrame = Camera.CFrame * CFrame_Angles_ret2;

                                        if tick() - u348 >= u426.Duration / Attribute then
                                            v490 = false;
                                        end;
                                    end;

                                    if tick() - u348 >= u413.StartTime / Attribute and not v491 then
                                        v491 = true;

                                        if u101.Code == u360 or not u101.Code then
                                            u250(Vector3.new(), Vector3.new(), u413.EndTime);
                                        end;
                                    end;
                                end;
                            end);
                            task.defer(u261, v321, v452 and 0.4 or 1);

                            if v317.BurstRPM > 0 then
                                task.wait(v349);

                                if v313 <= 0 or (u172("Equip") or (InventoryController:GetAttribute("Open") or (CameraController:GetAttribute("ViewmodelCFrame") or tick() - u66 < 0.1))) then
                                    script:SetAttribute("Using", false);

                                    if not u309 then
                                        return;
                                    end;

                                    break;
                                else
                                    v416 = InventoryController.Fetch:Invoke("Toolbar");

                                    if v416 then
                                        v361 = v416[script:GetAttribute("Equipped")];

                                        if v361 == nil or v361 == 0 then
                                            v361 = false;
                                        end;
                                    else
                                        v361 = nil;
                                    end;

                                    if v361 and (u309.Durability ~= nil and u309.Durability > 0) then
                                        continue;
                                    else
                                        break;
                                    end;
                                end;
                            end;
                        end;

                        if v320 then
                            u188("AimStart");
                            u188("AimHold");
                            u48 = "None";
                            u51 = false;

                            for v474, v350 in pairs(u14:GetChildren()) do
                                if v350:IsA("BasePart") and v350.Name:find("Arrow") then
                                    v350.Transparency = 1;
                                end;
                            end;
                        end;

                        task.wait(v404);
                        v470 = v317.BoltAnimSpeed or 1;

                        if not u24.Local.Bolt then
                            v484 = 8;
                            continue;
                        end;

                        v340 = u11;
                        v438 = u182("Bolt", v470);

                        if v438 then
                            script:SetAttribute("CanUse", true);
                            task.wait(v438.Length);
                            script:SetAttribute("CanUse", nil);

                            if v340 and v340.Parent then
                                u188("Bolt");

                                if script:GetAttribute("Using") and (not v317.Auto and tick() - u35 > 0.2) then
                                    script:SetAttribute("Using", false);

                                    return;
                                end;

                                v308 = false;

                                if u24.Local.WindupLoop and u24.Local.WindupLoop.IsPlaying then
                                    u188("WindupLoop", 0.15);
                                end;
                            end;
                        end;
                    else
                        u188("Inspect", 0);
                        u188("Hit", 0.1);
                        u188("Miss", 0.1);
                        u92 = tick();
                        v429, v432 = pcall(function() -- Line: 1539
                            return workspace:GetServerTimeNow();
                        end);

                        if v429 then
                            if v314 then
                                v430 = v314.Logic;
                            else
                                v430 = v314;
                            end;

                            if v314 and (v430 ~= "Normal" or u47 == "Holding") then
                                u188("ThrowHold");
                                u188("Aim");
                                v417 = u11;

                                if u24.Local.Light then
                                    v431 = u182("Light");

                                    if not v431 then
                                        script:SetAttribute("Using", false);

                                        return;
                                    end;

                                    u471 = u17:FindFirstChild("Effect");

                                    if u471 then
                                        task.delay(0.5, function() -- Line: 1557
                                            -- upvalues: u471 (copy), u17 (ref)
                                            if not (u471 and u471.Parent) then
                                                return;
                                            end;

                                            for _, child in pairs(u471:GetChildren()) do
                                                child.Enabled = true;
                                            end;

                                            u17.Fuse:Play();
                                        end);
                                    end;

                                    task.wait(v431.Length);

                                    if not (v417 and v417.Parent) then
                                        script:SetAttribute("Using", false);

                                        return;
                                    end;

                                    u188("Light");
                                end;

                                v439 = (v430 == "Grenade" or v430 == "PlaceableGrenade") and ({ "ThrowStart", u305 and "UnderHandThrow" or "OverHandThrow" } or { "Throw" }) or { "Throw" };
                                v341 = nil;
                                v356 = nil;

                                for v352, v351 in pairs(v439) do
                                    v376 = v314.AnimSpeed or 1;
                                    v341 = u182(v351, v376);

                                    if not v341 then
                                        script:SetAttribute("Using", false);

                                        return;
                                    end;

                                    if v352 == #v439 then
                                        if v430 ~= "Normal" then
                                            v356 = tick();
                                            task.wait(0.3);

                                            if not (v417 and v417.Parent) then
                                                break;
                                            end;

                                            for v475, v362 in pairs(u14:GetChildren()) do
                                                v362.Transparency = 1;
                                                v353 = v362:FindFirstChild("Effect");

                                                if v353 then
                                                    v353:ClearAllChildren();
                                                    v390 = v362:FindFirstChild("Fuse");

                                                    if v390 then
                                                        v390:Stop();
                                                    end;
                                                end;
                                            end;
                                        end;
                                    else
                                        task.wait(v341.Length / v376);
                                        u188(v351);
                                    end;
                                end;

                                v396 = { v432, v315, (CameraController:GetAttribute("ViewmodelCFrame") or Camera.CFrame) * CFrame.new(0.5, 0, 0) * CFrame.Angles(v314.Offset or 0, 0, 0) };

                                if v430 == "PlaceableGrenade" and u305 then
                                    v355, v354 = RaycastUtil:MouseRaycast(u6, {
                                        VFX_PARTS,
                                        script_Parent,
                                        Drops,
                                        Plants
                                    }, 4);

                                    if v354 then
                                        v396[4] = v354.CFrame:PointToObjectSpace(v355);
                                        v396[5] = v354;
                                    else
                                        v396[4] = 0;
                                    end;
                                elseif v430 == "Grenade" and u305 then
                                    v396[4] = 0;
                                end;

                                u5("Fire", "k@\218v4\1\236\153i\187\169v\148\191\230\193\216\130\176g", "\195\142 F\238#\146\194\31\20IO\145\130\1Q\140NP\134", unpack(v396));
                                task.spawn(u261, {
                                    Strength = Vector3.new(4, 4, 4),
                                    Speed = 0.25,
                                    SnapBack = true,
                                    Angles = { -179, 180 }
                                });

                                if v430 == "Normal" then
                                    v356 = tick();

                                    while tick() - v356 < v341.Length and (v341.IsPlaying and u11 == v417) do
                                        task.wait();
                                    end;
                                end;

                                u47 = "None";

                                if v430 == "Normal" then
                                    script:SetAttribute("Using", false);
                                    u32 = false;

                                    return;
                                end;

                                u302(math.max(v341.Length, 0.46), u309, 3, v356);
                            end;

                            u5("Fire", "k@\218v4\1\236\153i\187\169v\148\191\230\193\216\130\176g", "\195\142 F\238#\146\194\31\20IO\145\130\1Q\140NP\134", v432, v311.Name);
                            task.spawn(u261, v321);
                            v397 = v317.Cooldown;

                            if v317.KeycardColor then
                                u188("Use");
                                u182("Use", 1);
                                task.wait(v397);
                            elseif v315 == "Lighter" then
                                v332 = u11;
                                u188("Use");
                                u182("Use", 1);
                                task.wait(0.5);

                                if not (v332 and v332.Parent) then
                                    script:SetAttribute("Using", false);

                                    return;
                                end;

                                for v473, v418 in u14.LightPart:GetChildren() do
                                    v418.Enabled = not v418.Enabled;
                                end;

                                task.wait((math.max(v397 - 0.5, 0)));
                            else
                                if v317.HealthItem then
                                    v342 = v317.AnimationTimeScale;
                                    u188("Use");
                                    u182("Use", v342);
                                    u302(v397, u309, 1);
                                end;

                                v472 = v317.SwingAnimSpeed or 1;
                                u188("Swing", 0);
                                u182("Swing", v472);
                                v449 = u24.Local.WindupLoop ~= nil;
                                v440 = u182(v449 and "WindupLoop" or "Windup", v472, v449 and 0.15 or 0);

                                if v440 then
                                    v465 = v449 and v397 and v397 or v440.Length / v472;
                                    v419 = tick();
                                    v399 = v318.MeleeChecks;
                                    v398 = u11;
                                    v357 = 0;
                                    v370 = 0;
                                    v382 = (1 / 0);
                                    u392 = nil;
                                    u366 = nil;
                                    u371 = nil;
                                    v346 = nil;
                                    u442 = 0;
                                    u459 = nil;
                                    u450 = nil;
                                    v323 = nil;

                                    while Run.Heartbeat:Wait() do
                                        if u11 ~= v398 then
                                            script:SetAttribute("Using", false);
                                            break;
                                        end;

                                        v377 = (tick() - v419) / v465;
                                        v378 = math.clamp(v377, 0, 1);
                                        v322 = 0;

                                        for v344, v343 in pairs(v399) do
                                            v322 = v343[1] <= v378 and v344 or v322;
                                        end;

                                        if v357 ~= v322 then
                                            v405 = CameraController:GetAttribute("ViewmodelCFrame") or Camera.CFrame;

                                            for v478, v433 in pairs(v399[v322][2]) do
                                                v420 = (v405 * v433.Offset).Position;
                                                v406 = v405.LookVector * v433.Range;
                                                v380, v381, v391, v383, v379 = RaycastUtil:Raycast(v420, v406, "Blacklist", {
                                                    script_Parent,
                                                    VFX_PARTS,
                                                    Drops,
                                                    Plants
                                                }, script:GetAttribute("DebugShowRays"), u8, true);

                                                if v379 then
                                                    Debris:AddItem(v379, 3);
                                                end;

                                                if v380 and v380.Parent then
                                                    v364 = v380.Name;
                                                    v363 = v380.Parent;

                                                    if v363:FindFirstChild("Humanoid") or v363.Parent:FindFirstChild("Humanoid") then
                                                        v407 = v364 == "Head" and 7 or (v364:find("Torso") and 6 or (v364:find("Arm") and 5 or 4));
                                                    else
                                                        v407 = (v363.Name == "NodeSpark" or v363.Name == "TreeX") and 3 or (v380:IsA("Terrain") and 1 or 2);
                                                    end;

                                                    v345 = (v381 - v420).Magnitude;
                                                else
                                                    v407 = 0;
                                                    v345 = (1 / 0);
                                                end;

                                                if v370 < v407 or v407 == v370 and v345 < v382 then
                                                    u366 = v380.CFrame:PointToObjectSpace(v381);
                                                    v323 = v406;
                                                    u450 = v383;
                                                    u459 = v381;
                                                    u442 = v322;
                                                    v346 = v405;
                                                    u371 = v391;
                                                    u392 = v380;
                                                    v382 = v345;
                                                    v370 = v407;
                                                end;
                                            end;
                                        end;

                                        if v378 >= 1 then
                                            break;
                                        end;

                                        v357 = v322;
                                    end;

                                    if script:GetAttribute("Using") then
                                        if not v449 then
                                            u188("Windup", 0);
                                        end;

                                        v441 = script_Parent.PrimaryPart:FindFirstChild(v311.Name .. "Swing");

                                        if v441 then
                                            if v449 then
                                                v441:Play();
                                            else
                                                SoundModule:PlayDuplicateSound(v441, nil, nil, true, u309.Skin);
                                            end;
                                        end;

                                        v421 = math.round(v432 * 10000);
                                        u408 = Random.new(v421):NextInteger(1, 1000000000);
                                        u400 = Random.new(v421):NextInteger(1, 10000000000);
                                        u365 = v346 or (CameraController:GetAttribute("ViewmodelCFrame") or Camera.CFrame);

                                        if v323 then
                                            u434, u422, u325, u409 = RaycastUtil:Raycast(u365.Position, v323 * 1.5, "Blacklist", {
                                                script_Parent,
                                                VFX_PARTS,
                                                Drops,
                                                Plants
                                            }, script:GetAttribute("DebugShowRays"), u9, true);
                                        else
                                            u422 = nil;
                                            u409 = nil;
                                            u434 = nil;
                                            u325 = nil;
                                        end;

                                        if u392 and u392.Parent then
                                            v333 = u135;
                                            v324 = math.random(-15, 15) / 100;
                                            v466 = math.random(-15, 15) / 100;
                                            v333.Target = Vector3.new(v324, v466, 0.5) * (v318.BounceMult or 1);
                                        end;

                                        task.spawn(function() -- Line: 1754
                                            -- upvalues: u293 (ref), u392 (ref), u366 (ref), u459 (ref), u371 (ref), u450 (ref), u408 (copy), u400 (copy), u365 (ref), u442 (ref), u434 (ref), u422 (ref), u325 (ref), u409 (ref), u309 (copy)
                                            local v498 = {};
                                            local v499;

                                            if u366 and (u392 and u392.Parent) then
                                                v499 = u392.CFrame * u366;
                                            else
                                                v499 = u459;
                                            end;

                                            v498[1], v498[2], v498[3], v498[4], v498[5], v498[6], v498[7], v498[8], v498[9] = u392, v499, u371, u450, u408, u400, nil, u365, u442;
                                            u293(v498, {
                                                u434,
                                                u422,
                                                u325,
                                                u409
                                            }, true, u309.ID == 31);
                                        end);
                                        v393 = u392 and "Hit" or "Miss";
                                        u182(v393, v472, v393 == "Hit" and 0.1 or 0.4, 10);

                                        if not v449 then
                                            task.wait(v397 - v465);
                                        end;
                                    end;
                                else
                                    Run.Heartbeat:Wait();
                                end;
                            end;

                            v484 = 8;
                            continue;
                        end;

                        warn("MELEE SYNCHRONIZATION INTERNAL ERROR: ", v432);
                    end;

                    v484 = 13;
                    continue;
                elseif v484 == 3 then
                    v484 = -1;
                    v481 = u14:FindFirstChild("Fuse");

                    if v481 and u182("Light") then
                        v484 = 4;
                        continue;
                    end;

                    v484 = 13;
                    continue;
                elseif v484 == 4 then
                    v484 = -1;
                    v482 = u11;
                    task.wait(0.5);

                    if u11 == v482 and (u11 and (u11.Parent and v481.Parent)) then
                        v484 = 5;
                        continue;
                    end;

                    v484 = 13;
                    continue;
                elseif v484 == 5 then
                    v484 = -1;

                    for _, child in v481.Effect:GetChildren() do
                        child.Enabled = true;
                    end;

                    local v500 = ChooseRandom({ { 15, 0.25, 0.5 }, { 20, 0.5, 1 }, { 35, 1, 1.5 }, { 15, 2, 2 }, { 15, 2.5, 3 } });
                    v483 = ChooseRandom({ { 45, 0, 0 }, { 25, 0, 0.5 }, { 20, 0.5, 1 }, { 10, 1.5, 2 } });
                    local v501 = 0;

                    while v501 < v500 do
                        v501 = v501 + task.wait(0.03333333333333333);

                        if u11 ~= v482 or not (u11 and (u11.Parent and v481.Parent)) then
                            v501 = false;
                            break;
                        end;

                        local math_clamp_ret = math.clamp(v501 / v500, 0, 1);
                        local math_floor_ret = math.floor(math_clamp_ret / 0.2);
                        local v502 = v481[tostring(math_floor_ret + 1)];
                        local v503 = math.ceil(math_clamp_ret / 0.2) + 1;
                        local v504 = v481[tostring(v503)];
                        v481.Effect.CFrame = v502.CFrame:Lerp(v504.CFrame, (math_clamp_ret - math_floor_ret * 0.2) / 0.2);
                    end;

                    if v501 then
                        v484 = 6;
                        continue;
                    end;

                    v484 = 13;
                    continue;
                elseif v484 == 6 then
                    v484 = -1;
                    local v505 = script_Parent.PrimaryPart:FindFirstChild(v311.Name .. "Fuse");

                    if v505 then
                        SoundModule:StopSound(v505);
                    end;

                    for _, child in v481.Effect:GetChildren() do
                        child.Enabled = false;
                    end;

                    if v483 > 0 then
                        v484 = 12;
                        continue;
                    end;

                    if v319 == "Gun" then
                        v484 = 7;
                        continue;
                    end;

                    u188("Inspect", 0);
                    u188("Hit", 0.1);
                    u188("Miss", 0.1);
                    u92 = tick();
                    v429, v432 = pcall(function() -- Line: 1539
                        return workspace:GetServerTimeNow();
                    end);

                    if v429 then
                        if v314 then
                            v430 = v314.Logic;
                        else
                            v430 = v314;
                        end;

                        if v314 and (v430 ~= "Normal" or u47 == "Holding") then
                            u188("ThrowHold");
                            u188("Aim");
                            v417 = u11;

                            if u24.Local.Light then
                                v431 = u182("Light");

                                if not v431 then
                                    script:SetAttribute("Using", false);

                                    return;
                                end;

                                u471 = u17:FindFirstChild("Effect");

                                if u471 then
                                    task.delay(0.5, function() -- Line: 1557
                                        -- upvalues: u471 (copy), u17 (ref)
                                        if not (u471 and u471.Parent) then
                                            return;
                                        end;

                                        for _, child in pairs(u471:GetChildren()) do
                                            child.Enabled = true;
                                        end;

                                        u17.Fuse:Play();
                                    end);
                                end;

                                task.wait(v431.Length);

                                if not (v417 and v417.Parent) then
                                    script:SetAttribute("Using", false);

                                    return;
                                end;

                                u188("Light");
                            end;

                            v439 = (v430 == "Grenade" or v430 == "PlaceableGrenade") and ({ "ThrowStart", u305 and "UnderHandThrow" or "OverHandThrow" } or { "Throw" }) or { "Throw" };
                            v341 = nil;
                            v356 = nil;

                            for v352, v351 in pairs(v439) do
                                v376 = v314.AnimSpeed or 1;
                                v341 = u182(v351, v376);

                                if not v341 then
                                    script:SetAttribute("Using", false);

                                    return;
                                end;

                                if v352 == #v439 then
                                    if v430 ~= "Normal" then
                                        v356 = tick();
                                        task.wait(0.3);

                                        if not (v417 and v417.Parent) then
                                            break;
                                        end;

                                        for v475, v362 in pairs(u14:GetChildren()) do
                                            v362.Transparency = 1;
                                            v353 = v362:FindFirstChild("Effect");

                                            if v353 then
                                                v353:ClearAllChildren();
                                                v390 = v362:FindFirstChild("Fuse");

                                                if v390 then
                                                    v390:Stop();
                                                end;
                                            end;
                                        end;
                                    end;
                                else
                                    task.wait(v341.Length / v376);
                                    u188(v351);
                                end;
                            end;

                            v396 = { v432, v315, (CameraController:GetAttribute("ViewmodelCFrame") or Camera.CFrame) * CFrame.new(0.5, 0, 0) * CFrame.Angles(v314.Offset or 0, 0, 0) };

                            if v430 == "PlaceableGrenade" and u305 then
                                v355, v354 = RaycastUtil:MouseRaycast(u6, {
                                    VFX_PARTS,
                                    script_Parent,
                                    Drops,
                                    Plants
                                }, 4);

                                if v354 then
                                    v396[4] = v354.CFrame:PointToObjectSpace(v355);
                                    v396[5] = v354;
                                else
                                    v396[4] = 0;
                                end;
                            elseif v430 == "Grenade" and u305 then
                                v396[4] = 0;
                            end;

                            u5("Fire", "k@\218v4\1\236\153i\187\169v\148\191\230\193\216\130\176g", "\195\142 F\238#\146\194\31\20IO\145\130\1Q\140NP\134", unpack(v396));
                            task.spawn(u261, {
                                Strength = Vector3.new(4, 4, 4),
                                Speed = 0.25,
                                SnapBack = true,
                                Angles = { -179, 180 }
                            });

                            if v430 == "Normal" then
                                v356 = tick();

                                while tick() - v356 < v341.Length and (v341.IsPlaying and u11 == v417) do
                                    task.wait();
                                end;
                            end;

                            u47 = "None";

                            if v430 == "Normal" then
                                script:SetAttribute("Using", false);
                                u32 = false;

                                return;
                            end;

                            u302(math.max(v341.Length, 0.46), u309, 3, v356);
                        end;

                        u5("Fire", "k@\218v4\1\236\153i\187\169v\148\191\230\193\216\130\176g", "\195\142 F\238#\146\194\31\20IO\145\130\1Q\140NP\134", v432, v311.Name);
                        task.spawn(u261, v321);
                        v397 = v317.Cooldown;

                        if v317.KeycardColor then
                            u188("Use");
                            u182("Use", 1);
                            task.wait(v397);
                        elseif v315 == "Lighter" then
                            v332 = u11;
                            u188("Use");
                            u182("Use", 1);
                            task.wait(0.5);

                            if not (v332 and v332.Parent) then
                                script:SetAttribute("Using", false);

                                return;
                            end;

                            for v473, v418 in u14.LightPart:GetChildren() do
                                v418.Enabled = not v418.Enabled;
                            end;

                            task.wait((math.max(v397 - 0.5, 0)));
                        else
                            if v317.HealthItem then
                                v342 = v317.AnimationTimeScale;
                                u188("Use");
                                u182("Use", v342);
                                u302(v397, u309, 1);
                            end;

                            v472 = v317.SwingAnimSpeed or 1;
                            u188("Swing", 0);
                            u182("Swing", v472);
                            v449 = u24.Local.WindupLoop ~= nil;
                            v440 = u182(v449 and "WindupLoop" or "Windup", v472, v449 and 0.15 or 0);

                            if v440 then
                                v465 = v449 and v397 and v397 or v440.Length / v472;
                                v419 = tick();
                                v399 = v318.MeleeChecks;
                                v398 = u11;
                                v357 = 0;
                                v370 = 0;
                                v382 = (1 / 0);
                                u392 = nil;
                                u366 = nil;
                                u371 = nil;
                                v346 = nil;
                                u442 = 0;
                                u459 = nil;
                                u450 = nil;
                                v323 = nil;

                                while Run.Heartbeat:Wait() do
                                    if u11 ~= v398 then
                                        script:SetAttribute("Using", false);
                                        break;
                                    end;

                                    v377 = (tick() - v419) / v465;
                                    v378 = math.clamp(v377, 0, 1);
                                    v322 = 0;

                                    for v344, v343 in pairs(v399) do
                                        v322 = v343[1] <= v378 and v344 or v322;
                                    end;

                                    if v357 ~= v322 then
                                        v405 = CameraController:GetAttribute("ViewmodelCFrame") or Camera.CFrame;

                                        for v478, v433 in pairs(v399[v322][2]) do
                                            v420 = (v405 * v433.Offset).Position;
                                            v406 = v405.LookVector * v433.Range;
                                            v380, v381, v391, v383, v379 = RaycastUtil:Raycast(v420, v406, "Blacklist", {
                                                script_Parent,
                                                VFX_PARTS,
                                                Drops,
                                                Plants
                                            }, script:GetAttribute("DebugShowRays"), u8, true);

                                            if v379 then
                                                Debris:AddItem(v379, 3);
                                            end;

                                            if v380 and v380.Parent then
                                                v364 = v380.Name;
                                                v363 = v380.Parent;

                                                if v363:FindFirstChild("Humanoid") or v363.Parent:FindFirstChild("Humanoid") then
                                                    v407 = v364 == "Head" and 7 or (v364:find("Torso") and 6 or (v364:find("Arm") and 5 or 4));
                                                else
                                                    v407 = (v363.Name == "NodeSpark" or v363.Name == "TreeX") and 3 or (v380:IsA("Terrain") and 1 or 2);
                                                end;

                                                v345 = (v381 - v420).Magnitude;
                                            else
                                                v407 = 0;
                                                v345 = (1 / 0);
                                            end;

                                            if v370 < v407 or v407 == v370 and v345 < v382 then
                                                u366 = v380.CFrame:PointToObjectSpace(v381);
                                                v323 = v406;
                                                u450 = v383;
                                                u459 = v381;
                                                u442 = v322;
                                                v346 = v405;
                                                u371 = v391;
                                                u392 = v380;
                                                v382 = v345;
                                                v370 = v407;
                                            end;
                                        end;
                                    end;

                                    if v378 >= 1 then
                                        break;
                                    end;

                                    v357 = v322;
                                end;

                                if script:GetAttribute("Using") then
                                    if not v449 then
                                        u188("Windup", 0);
                                    end;

                                    v441 = script_Parent.PrimaryPart:FindFirstChild(v311.Name .. "Swing");

                                    if v441 then
                                        if v449 then
                                            v441:Play();
                                        else
                                            SoundModule:PlayDuplicateSound(v441, nil, nil, true, u309.Skin);
                                        end;
                                    end;

                                    v421 = math.round(v432 * 10000);
                                    u408 = Random.new(v421):NextInteger(1, 1000000000);
                                    u400 = Random.new(v421):NextInteger(1, 10000000000);
                                    u365 = v346 or (CameraController:GetAttribute("ViewmodelCFrame") or Camera.CFrame);

                                    if v323 then
                                        u434, u422, u325, u409 = RaycastUtil:Raycast(u365.Position, v323 * 1.5, "Blacklist", {
                                            script_Parent,
                                            VFX_PARTS,
                                            Drops,
                                            Plants
                                        }, script:GetAttribute("DebugShowRays"), u9, true);
                                    else
                                        u422 = nil;
                                        u409 = nil;
                                        u434 = nil;
                                        u325 = nil;
                                    end;

                                    if u392 and u392.Parent then
                                        v333 = u135;
                                        v324 = math.random(-15, 15) / 100;
                                        v466 = math.random(-15, 15) / 100;
                                        v333.Target = Vector3.new(v324, v466, 0.5) * (v318.BounceMult or 1);
                                    end;

                                    task.spawn(function() -- Line: 1754
                                        -- upvalues: u293 (ref), u392 (ref), u366 (ref), u459 (ref), u371 (ref), u450 (ref), u408 (copy), u400 (copy), u365 (ref), u442 (ref), u434 (ref), u422 (ref), u325 (ref), u409 (ref), u309 (copy)
                                        local v498 = {};
                                        local v499;

                                        if u366 and (u392 and u392.Parent) then
                                            v499 = u392.CFrame * u366;
                                        else
                                            v499 = u459;
                                        end;

                                        v498[1], v498[2], v498[3], v498[4], v498[5], v498[6], v498[7], v498[8], v498[9] = u392, v499, u371, u450, u408, u400, nil, u365, u442;
                                        u293(v498, {
                                            u434,
                                            u422,
                                            u325,
                                            u409
                                        }, true, u309.ID == 31);
                                    end);
                                    v393 = u392 and "Hit" or "Miss";
                                    u182(v393, v472, v393 == "Hit" and 0.1 or 0.4, 10);

                                    if not v449 then
                                        task.wait(v397 - v465);
                                    end;
                                end;
                            else
                                Run.Heartbeat:Wait();
                            end;
                        end;

                        v484 = 8;
                        continue;
                    end;

                    warn("MELEE SYNCHRONIZATION INTERNAL ERROR: ", v432);
                    v484 = 11;
                    continue;
                elseif v484 == 7 then
                    v484 = -1;
                    v460 = v316.Spread;
                    v367 = v316.Bullet;
                    v423 = v316.Casing;
                    v410 = v316.Recoil;
                    u413 = v410.VM;
                    u426 = v410.Camera;
                    v443 = 1 - (u43.FireRateMult or 0);
                    v404 = 60 / v317.RPM * v443;
                    v349 = 60 / v317.BurstRPM * v443;

                    for v453 = 1, v317.Burst do
                        u188("Inspect", 0);
                        u188("Shoot", 0);
                        u182("Shoot", 1, 0);

                        if v423 and not v423.IgnoreShoot then
                            u151(v423);
                        end;

                        v452 = script:GetAttribute("Aiming");
                        v335 = u46 or u21;

                        if not (u43.Scope and v452) then
                            VFXModule:FlashPart(v335);
                        end;

                        v469 = script_Parent.PrimaryPart:FindFirstChild(v311.Name .. "Shoot");

                        if v469 then
                            SoundModule:PlayDuplicateSound(v469, nil, nil, true, u309.Skin);
                        end;

                        u92 = tick();
                        v385 = u309.Skin == "Hot Rod" and 0.75 or 1;
                        v336 = 1 + (v452 and u43.GunRecoilAimMult or 0);
                        v334 = v460[v452 and "Aiming" or "Hip"].ShootingExtra * (1 + (u43[(v452 and "Aim" or "Hip") .. "SpreadMult"] or 0)) * (u96 < 0.001 and 0 or u96) * (u312[(v452 and "Aim" or "Hip") .. "SpreadMult"] or 1);
                        u96 = math.min(u96 + 1 / v460.Shooting.BulletsForMax, 1);
                        v451 = u93 < 0.001 and 0 or math.floor(u93 * 100) / 100;
                        v372 = v334 < 0.001 and 0 or math.floor(v334 * 100) / 100;
                        v461 = v451 + v372;
                        v454 = CFrame.Angles(v367.Offset or 0, 0, 0);
                        v455 = Camera.CFrame;
                        v467 = workspace:GetServerTimeNow();
                        v326 = math.round(v467 * 10000);
                        v411 = Random.new(v326);
                        u447 = v411.NextInteger(v411, 1, 1000000000);
                        v358 = Random.new(v326);
                        v476 = v453;
                        v373 = {};

                        for v436 = 1, u312.Bullets or 1 do
                            v347 = {
                                Radius = v358:NextNumber(0, math.floor(v461 * 100) / 100) / 500,
                                Degree = v358:NextNumber(0, 6.283185307179586)
                            };
                            v384 = math.floor(v461 * 100) / 100;
                            v435 = math.max(1, v384) * 1000000000;
                            v347.ID = v358:NextInteger(1, (math.ceil(v435)));
                            table.insert(v373, v347);
                            v479 = v436;
                        end;

                        v445 = v335.Position - vmGraphics.Shift;
                        v463 = script_Parent.PrimaryPart.CFrame * CFrame.new(0, 1.5, 0);
                        u448 = {};
                        v395, v477 = RaycastUtil:MouseRaycast(u7, VFXModule.WithSeatedVehicles({ script_Parent, VFX_PARTS }));

                        if u43.HideTracer or not vmGraphics.LocalTracers and VFXModule.IsBulletTracer(u312.TracerName) then
                            v327 = "";
                        elseif table.find(VFXModule.TracerSkins, u309.Skin) then
                            v327 = u309.Skin .. "Bullet";
                        else
                            v327 = u312.TracerName;
                        end;

                        for v480, v444 in pairs(u312.Homing and {} or v373) do
                            v462 = v454 * CFrame.Angles(math.sin(v444.Degree) * v444.Radius, math.cos(v444.Degree) * v444.Radius, 0);
                            u359 = v444.ID;
                            v412 = VFXModule.CreateProjectile;
                            v456 = VFXModule;
                            v468 = {
                                FilterType = "Blacklist",
                                Position = v445,
                                Direction = (CFrame.new(v445, v395) * v462).LookVector,
                                PositionFirst = v463.p
                            };
                            v446 = RaycastParams.new();
                            v446.FilterType = Enum.RaycastFilterType.Include;
                            v446.FilterDescendantsInstances = { workspace.Terrain };
                            v446.IgnoreWater = true;

                            if workspace:Raycast(v463.p, v445 - v463.p, v446) then
                                v374 = (v445 - v463.p).Unit;
                            else
                                v374 = (v455 * v462).LookVector;
                            end;

                            v468.DirectionFirst = v374;
                            v468.Filters = {
                                script_Parent,
                                VFX_PARTS,
                                Drops,
                                Plants
                            };
                            v468.FilterFunction = u312.FilterType or "Hit";
                            v468.VisualizeRay = script:GetAttribute("DebugShowRays");
                            v468.Speed = v367.Speed * (1 + (u43.SpeedMult or 0)) * (u312.SpeedMult or 1);
                            v468.Gravity = v367.Gravity * (u312.GravityMult or 1);
                            v468.MaxRange = v367.MaxRange * (1 + (u43.RangeMult or 0)) * (u312.RangeMult or 1);
                            v468.Size = u312.BulletSize;
                            v468.TracerName = v327;

                            function v468.HitFunction(...) -- Line: 1405
                                -- upvalues: u293 (ref), u447 (copy), u359 (copy), u448 (copy), u312 (ref)
                                local v489 = { ... };
                                u293({
                                    v489[1],
                                    v489[2],
                                    v489[3],
                                    v489[4],
                                    u447,
                                    u359,
                                    u448
                                }, nil, u312.Impact);
                            end;

                            function v468.MissFunction() -- Line: 1409
                                -- upvalues: u5 (ref), u359 (copy), u447 (copy)
                                u5("Fire", "k@\218v4\1\236\153i\187\169v\148\191\230\193\216\130\176g", "\147?%\162K\200\129\236e\1-\228\211\151\188\184\168\148\29D", u359, u447);
                            end;

                            v457, v401 = pcall(v412, v456, v468);

                            if not v457 then
                                warn(v401, " - BULLET CALCULATION ERROR");
                            end;
                        end;

                        v313 = v313 - 1;
                        script:SetAttribute("LocalAmmo", v313);
                        u5("Fire", "k@\218v4\1\236\153i\187\169v\148\191\230\193\216\130\176g", "\195\142 F\238#\146\194\31\20IO\145\130\1Q\140NP\134", v467, v311.Name, v455, v463:PointToObjectSpace(v445), v463, v451, v372, v395);
                        v369 = u250;
                        v437 = TableUtil:TableRandom(u413.Pos.X);
                        v375 = TableUtil:TableRandom(u413.Pos.Y);
                        v458 = Vector3.new(v437, v375, TableUtil:TableRandom(u413.Pos.Z)) * v385;
                        v424 = TableUtil:TableRandom(u413.Rot.Y);
                        v425 = math.rad(v424);
                        v328 = TableUtil:TableRandom(u413.Rot.X);
                        v386 = math.rad(v328) * v336;
                        v368 = TableUtil:TableRandom(u413.Rot.Z);
                        v329 = math.rad(v368) * v336;
                        v369(v458, Vector3.new(v425, v386, v329) * v385, u413.StartTime);
                        u360 = u101.Code;
                        u99 = 0;
                        u100 = u100 + 1;
                        u102 = tick();
                        v414, v427 = u426.RecoilStart(u100);
                        v330, v338 = u426.RecoilFinish(u100);
                        v387 = v414 + TableUtil:TableRandom(u426.Shake.Y);
                        v394 = v427 + TableUtil:TableRandom(u426.Shake.X);
                        v337 = -math.rad(v394);
                        u389 = math.rad(v387);
                        u415 = v337;
                        v388 = -math.rad(v338);
                        u331 = math.rad(v330);
                        u428 = v388;
                        u348 = tick();
                        u464 = 0;
                        u339 = 0;
                        u402 = 0;
                        u403 = u426.Duration - u426.FinishStart;
                        task.spawn(function() -- Line: 1455
                            -- upvalues: u43 (ref), u464 (ref), u426 (copy), u389 (ref), u415 (ref), CFrame_new_ret6 (ref), u402 (ref), u339 (ref), u403 (copy), u331 (ref), u428 (ref), u348 (copy), u413 (copy), u101 (ref), u360 (copy), u250 (ref)
                            local v490 = true;
                            local v491 = false;

                            while v490 or not v491 do
                                local Attribute = script:GetAttribute("DebugFrameworkSpeed");
                                local v492 = Run.Heartbeat:Wait() * Attribute;

                                if v490 then
                                    local v493 = (script:GetAttribute("Aiming") and 0.7 or 1.2) * (StateController:GetAttribute("IsCrouch") and 0.75 or 1) * (1 + (u43.RecoilMult or 0)) * recoilInputMult();
                                    local v494 = u464;
                                    u464 = math.min(u464 + v492, u426.FinishStart);
                                    local v495 = (u464 - v494) / u426.FinishStart * v493;
                                    local CFrame_Angles_ret = CFrame.Angles(u389 * v495, u415 * v495, 0);
                                    CFrame_new_ret6 = CFrame_new_ret6 * CFrame_Angles_ret;
                                    Camera.CFrame = Camera.CFrame * CFrame_Angles_ret;
                                    local v496 = u402;
                                    u339 = math.min(u339 + v492, u426.Duration);
                                    u402 = math.clamp(u339 - u426.FinishStart, 0, u403);
                                    local v497 = (u402 - v496) / u403 * v493;
                                    local CFrame_Angles_ret2 = CFrame.Angles(u331 * v497, u428 * v497, 0);
                                    CFrame_new_ret6 = CFrame_new_ret6 * CFrame_Angles_ret2;
                                    Camera.CFrame = Camera.CFrame * CFrame_Angles_ret2;

                                    if tick() - u348 >= u426.Duration / Attribute then
                                        v490 = false;
                                    end;
                                end;

                                if tick() - u348 >= u413.StartTime / Attribute and not v491 then
                                    v491 = true;

                                    if u101.Code == u360 or not u101.Code then
                                        u250(Vector3.new(), Vector3.new(), u413.EndTime);
                                    end;
                                end;
                            end;
                        end);
                        task.defer(u261, v321, v452 and 0.4 or 1);

                        if v317.BurstRPM > 0 then
                            task.wait(v349);

                            if v313 <= 0 or (u172("Equip") or (InventoryController:GetAttribute("Open") or (CameraController:GetAttribute("ViewmodelCFrame") or tick() - u66 < 0.1))) then
                                script:SetAttribute("Using", false);

                                if not u309 then
                                    return;
                                end;

                                break;
                            else
                                v416 = InventoryController.Fetch:Invoke("Toolbar");

                                if v416 then
                                    v361 = v416[script:GetAttribute("Equipped")];

                                    if v361 == nil or v361 == 0 then
                                        v361 = false;
                                    end;
                                else
                                    v361 = nil;
                                end;

                                if v361 and (u309.Durability ~= nil and u309.Durability > 0) then
                                    continue;
                                else
                                    break;
                                end;
                            end;
                        end;
                    end;

                    if v320 then
                        u188("AimStart");
                        u188("AimHold");
                        u48 = "None";
                        u51 = false;

                        for v474, v350 in pairs(u14:GetChildren()) do
                            if v350:IsA("BasePart") and v350.Name:find("Arrow") then
                                v350.Transparency = 1;
                            end;
                        end;
                    end;

                    task.wait(v404);
                    v470 = v317.BoltAnimSpeed or 1;

                    if u24.Local.Bolt then
                        v484 = 10;
                        continue;
                    end;

                    v484 = 8;
                    continue;
                elseif v484 == 8 then
                    v484 = -1;

                    if script:GetAttribute("Using") and (not v317.Auto and tick() - u35 > 0.2) then
                        script:SetAttribute("Using", false);

                        return;
                    end;

                    v308 = false;
                    v484 = 9;
                    continue;
                elseif v484 == 9 then
                    v484 = -1;

                    if u24.Local.WindupLoop and u24.Local.WindupLoop.IsPlaying then
                        u188("WindupLoop", 0.15);
                    end;

                    v484 = 11;
                    continue;
                elseif v484 == 10 then
                    v484 = -1;
                    v340 = u11;
                    v438 = u182("Bolt", v470);

                    if v438 then
                        script:SetAttribute("CanUse", true);
                        task.wait(v438.Length);
                        script:SetAttribute("CanUse", nil);

                        if v340 and v340.Parent then
                            u188("Bolt");

                            if script:GetAttribute("Using") and (not v317.Auto and tick() - u35 > 0.2) then
                                script:SetAttribute("Using", false);

                                return;
                            end;

                            v308 = false;

                            if u24.Local.WindupLoop and u24.Local.WindupLoop.IsPlaying then
                                u188("WindupLoop", 0.15);
                            end;
                        end;
                    end;

                    v484 = 11;
                    continue;
                elseif v484 == 11 then
                    v484 = -1;
                    v484 = 13;
                    continue;
                elseif v484 == 12 then
                    v484 = -1;
                    task.wait(v483);

                    if u11 == v482 and (u11 and (u11.Parent and v481.Parent)) then
                        if v319 == "Gun" then
                            v460 = v316.Spread;
                            v367 = v316.Bullet;
                            v423 = v316.Casing;
                            v410 = v316.Recoil;
                            u413 = v410.VM;
                            u426 = v410.Camera;
                            v443 = 1 - (u43.FireRateMult or 0);
                            v404 = 60 / v317.RPM * v443;
                            v349 = 60 / v317.BurstRPM * v443;

                            for v453 = 1, v317.Burst do
                                u188("Inspect", 0);
                                u188("Shoot", 0);
                                u182("Shoot", 1, 0);

                                if v423 and not v423.IgnoreShoot then
                                    u151(v423);
                                end;

                                v452 = script:GetAttribute("Aiming");
                                v335 = u46 or u21;

                                if not (u43.Scope and v452) then
                                    VFXModule:FlashPart(v335);
                                end;

                                v469 = script_Parent.PrimaryPart:FindFirstChild(v311.Name .. "Shoot");

                                if v469 then
                                    SoundModule:PlayDuplicateSound(v469, nil, nil, true, u309.Skin);
                                end;

                                u92 = tick();
                                v385 = u309.Skin == "Hot Rod" and 0.75 or 1;
                                v336 = 1 + (v452 and u43.GunRecoilAimMult or 0);
                                v334 = v460[v452 and "Aiming" or "Hip"].ShootingExtra * (1 + (u43[(v452 and "Aim" or "Hip") .. "SpreadMult"] or 0)) * (u96 < 0.001 and 0 or u96) * (u312[(v452 and "Aim" or "Hip") .. "SpreadMult"] or 1);
                                u96 = math.min(u96 + 1 / v460.Shooting.BulletsForMax, 1);
                                v451 = u93 < 0.001 and 0 or math.floor(u93 * 100) / 100;
                                v372 = v334 < 0.001 and 0 or math.floor(v334 * 100) / 100;
                                v461 = v451 + v372;
                                v454 = CFrame.Angles(v367.Offset or 0, 0, 0);
                                v455 = Camera.CFrame;
                                v467 = workspace:GetServerTimeNow();
                                v326 = math.round(v467 * 10000);
                                v411 = Random.new(v326);
                                u447 = v411.NextInteger(v411, 1, 1000000000);
                                v358 = Random.new(v326);
                                v476 = v453;
                                v373 = {};

                                for v436 = 1, u312.Bullets or 1 do
                                    v347 = {
                                        Radius = v358:NextNumber(0, math.floor(v461 * 100) / 100) / 500,
                                        Degree = v358:NextNumber(0, 6.283185307179586)
                                    };
                                    v384 = math.floor(v461 * 100) / 100;
                                    v435 = math.max(1, v384) * 1000000000;
                                    v347.ID = v358:NextInteger(1, (math.ceil(v435)));
                                    table.insert(v373, v347);
                                    v479 = v436;
                                end;

                                v445 = v335.Position - vmGraphics.Shift;
                                v463 = script_Parent.PrimaryPart.CFrame * CFrame.new(0, 1.5, 0);
                                u448 = {};
                                v395, v477 = RaycastUtil:MouseRaycast(u7, VFXModule.WithSeatedVehicles({ script_Parent, VFX_PARTS }));

                                if u43.HideTracer or not vmGraphics.LocalTracers and VFXModule.IsBulletTracer(u312.TracerName) then
                                    v327 = "";
                                elseif table.find(VFXModule.TracerSkins, u309.Skin) then
                                    v327 = u309.Skin .. "Bullet";
                                else
                                    v327 = u312.TracerName;
                                end;

                                for v480, v444 in pairs(u312.Homing and {} or v373) do
                                    v462 = v454 * CFrame.Angles(math.sin(v444.Degree) * v444.Radius, math.cos(v444.Degree) * v444.Radius, 0);
                                    u359 = v444.ID;
                                    v412 = VFXModule.CreateProjectile;
                                    v456 = VFXModule;
                                    v468 = {
                                        FilterType = "Blacklist",
                                        Position = v445,
                                        Direction = (CFrame.new(v445, v395) * v462).LookVector,
                                        PositionFirst = v463.p
                                    };
                                    v446 = RaycastParams.new();
                                    v446.FilterType = Enum.RaycastFilterType.Include;
                                    v446.FilterDescendantsInstances = { workspace.Terrain };
                                    v446.IgnoreWater = true;

                                    if workspace:Raycast(v463.p, v445 - v463.p, v446) then
                                        v374 = (v445 - v463.p).Unit;
                                    else
                                        v374 = (v455 * v462).LookVector;
                                    end;

                                    v468.DirectionFirst = v374;
                                    v468.Filters = {
                                        script_Parent,
                                        VFX_PARTS,
                                        Drops,
                                        Plants
                                    };
                                    v468.FilterFunction = u312.FilterType or "Hit";
                                    v468.VisualizeRay = script:GetAttribute("DebugShowRays");
                                    v468.Speed = v367.Speed * (1 + (u43.SpeedMult or 0)) * (u312.SpeedMult or 1);
                                    v468.Gravity = v367.Gravity * (u312.GravityMult or 1);
                                    v468.MaxRange = v367.MaxRange * (1 + (u43.RangeMult or 0)) * (u312.RangeMult or 1);
                                    v468.Size = u312.BulletSize;
                                    v468.TracerName = v327;

                                    function v468.HitFunction(...) -- Line: 1405
                                        -- upvalues: u293 (ref), u447 (copy), u359 (copy), u448 (copy), u312 (ref)
                                        local v489 = { ... };
                                        u293({
                                            v489[1],
                                            v489[2],
                                            v489[3],
                                            v489[4],
                                            u447,
                                            u359,
                                            u448
                                        }, nil, u312.Impact);
                                    end;

                                    function v468.MissFunction() -- Line: 1409
                                        -- upvalues: u5 (ref), u359 (copy), u447 (copy)
                                        u5("Fire", "k@\218v4\1\236\153i\187\169v\148\191\230\193\216\130\176g", "\147?%\162K\200\129\236e\1-\228\211\151\188\184\168\148\29D", u359, u447);
                                    end;

                                    v457, v401 = pcall(v412, v456, v468);

                                    if not v457 then
                                        warn(v401, " - BULLET CALCULATION ERROR");
                                    end;
                                end;

                                v313 = v313 - 1;
                                script:SetAttribute("LocalAmmo", v313);
                                u5("Fire", "k@\218v4\1\236\153i\187\169v\148\191\230\193\216\130\176g", "\195\142 F\238#\146\194\31\20IO\145\130\1Q\140NP\134", v467, v311.Name, v455, v463:PointToObjectSpace(v445), v463, v451, v372, v395);
                                v369 = u250;
                                v437 = TableUtil:TableRandom(u413.Pos.X);
                                v375 = TableUtil:TableRandom(u413.Pos.Y);
                                v458 = Vector3.new(v437, v375, TableUtil:TableRandom(u413.Pos.Z)) * v385;
                                v424 = TableUtil:TableRandom(u413.Rot.Y);
                                v425 = math.rad(v424);
                                v328 = TableUtil:TableRandom(u413.Rot.X);
                                v386 = math.rad(v328) * v336;
                                v368 = TableUtil:TableRandom(u413.Rot.Z);
                                v329 = math.rad(v368) * v336;
                                v369(v458, Vector3.new(v425, v386, v329) * v385, u413.StartTime);
                                u360 = u101.Code;
                                u99 = 0;
                                u100 = u100 + 1;
                                u102 = tick();
                                v414, v427 = u426.RecoilStart(u100);
                                v330, v338 = u426.RecoilFinish(u100);
                                v387 = v414 + TableUtil:TableRandom(u426.Shake.Y);
                                v394 = v427 + TableUtil:TableRandom(u426.Shake.X);
                                v337 = -math.rad(v394);
                                u389 = math.rad(v387);
                                u415 = v337;
                                v388 = -math.rad(v338);
                                u331 = math.rad(v330);
                                u428 = v388;
                                u348 = tick();
                                u464 = 0;
                                u339 = 0;
                                u402 = 0;
                                u403 = u426.Duration - u426.FinishStart;
                                task.spawn(function() -- Line: 1455
                                    -- upvalues: u43 (ref), u464 (ref), u426 (copy), u389 (ref), u415 (ref), CFrame_new_ret6 (ref), u402 (ref), u339 (ref), u403 (copy), u331 (ref), u428 (ref), u348 (copy), u413 (copy), u101 (ref), u360 (copy), u250 (ref)
                                    local v490 = true;
                                    local v491 = false;

                                    while v490 or not v491 do
                                        local Attribute = script:GetAttribute("DebugFrameworkSpeed");
                                        local v492 = Run.Heartbeat:Wait() * Attribute;

                                        if v490 then
                                            local v493 = (script:GetAttribute("Aiming") and 0.7 or 1.2) * (StateController:GetAttribute("IsCrouch") and 0.75 or 1) * (1 + (u43.RecoilMult or 0)) * recoilInputMult();
                                            local v494 = u464;
                                            u464 = math.min(u464 + v492, u426.FinishStart);
                                            local v495 = (u464 - v494) / u426.FinishStart * v493;
                                            local CFrame_Angles_ret = CFrame.Angles(u389 * v495, u415 * v495, 0);
                                            CFrame_new_ret6 = CFrame_new_ret6 * CFrame_Angles_ret;
                                            Camera.CFrame = Camera.CFrame * CFrame_Angles_ret;
                                            local v496 = u402;
                                            u339 = math.min(u339 + v492, u426.Duration);
                                            u402 = math.clamp(u339 - u426.FinishStart, 0, u403);
                                            local v497 = (u402 - v496) / u403 * v493;
                                            local CFrame_Angles_ret2 = CFrame.Angles(u331 * v497, u428 * v497, 0);
                                            CFrame_new_ret6 = CFrame_new_ret6 * CFrame_Angles_ret2;
                                            Camera.CFrame = Camera.CFrame * CFrame_Angles_ret2;

                                            if tick() - u348 >= u426.Duration / Attribute then
                                                v490 = false;
                                            end;
                                        end;

                                        if tick() - u348 >= u413.StartTime / Attribute and not v491 then
                                            v491 = true;

                                            if u101.Code == u360 or not u101.Code then
                                                u250(Vector3.new(), Vector3.new(), u413.EndTime);
                                            end;
                                        end;
                                    end;
                                end);
                                task.defer(u261, v321, v452 and 0.4 or 1);

                                if v317.BurstRPM > 0 then
                                    task.wait(v349);

                                    if v313 <= 0 or (u172("Equip") or (InventoryController:GetAttribute("Open") or (CameraController:GetAttribute("ViewmodelCFrame") or tick() - u66 < 0.1))) then
                                        script:SetAttribute("Using", false);

                                        if not u309 then
                                            return;
                                        end;

                                        break;
                                    else
                                        v416 = InventoryController.Fetch:Invoke("Toolbar");

                                        if v416 then
                                            v361 = v416[script:GetAttribute("Equipped")];

                                            if v361 == nil or v361 == 0 then
                                                v361 = false;
                                            end;
                                        else
                                            v361 = nil;
                                        end;

                                        if v361 and (u309.Durability ~= nil and u309.Durability > 0) then
                                            continue;
                                        else
                                            break;
                                        end;
                                    end;
                                end;
                            end;

                            if v320 then
                                u188("AimStart");
                                u188("AimHold");
                                u48 = "None";
                                u51 = false;

                                for v474, v350 in pairs(u14:GetChildren()) do
                                    if v350:IsA("BasePart") and v350.Name:find("Arrow") then
                                        v350.Transparency = 1;
                                    end;
                                end;
                            end;

                            task.wait(v404);
                            v470 = v317.BoltAnimSpeed or 1;

                            if not u24.Local.Bolt then
                                v484 = 8;
                                continue;
                            end;

                            v340 = u11;
                            v438 = u182("Bolt", v470);

                            if v438 then
                                script:SetAttribute("CanUse", true);
                                task.wait(v438.Length);
                                script:SetAttribute("CanUse", nil);

                                if v340 and v340.Parent then
                                    u188("Bolt");

                                    if script:GetAttribute("Using") and (not v317.Auto and tick() - u35 > 0.2) then
                                        script:SetAttribute("Using", false);

                                        return;
                                    end;

                                    v308 = false;

                                    if u24.Local.WindupLoop and u24.Local.WindupLoop.IsPlaying then
                                        u188("WindupLoop", 0.15);
                                    end;
                                end;
                            end;
                        else
                            u188("Inspect", 0);
                            u188("Hit", 0.1);
                            u188("Miss", 0.1);
                            u92 = tick();
                            v429, v432 = pcall(function() -- Line: 1539
                                return workspace:GetServerTimeNow();
                            end);

                            if v429 then
                                if v314 then
                                    v430 = v314.Logic;
                                else
                                    v430 = v314;
                                end;

                                if v314 and (v430 ~= "Normal" or u47 == "Holding") then
                                    u188("ThrowHold");
                                    u188("Aim");
                                    v417 = u11;

                                    if u24.Local.Light then
                                        v431 = u182("Light");

                                        if not v431 then
                                            script:SetAttribute("Using", false);

                                            return;
                                        end;

                                        u471 = u17:FindFirstChild("Effect");

                                        if u471 then
                                            task.delay(0.5, function() -- Line: 1557
                                                -- upvalues: u471 (copy), u17 (ref)
                                                if not (u471 and u471.Parent) then
                                                    return;
                                                end;

                                                for _, child in pairs(u471:GetChildren()) do
                                                    child.Enabled = true;
                                                end;

                                                u17.Fuse:Play();
                                            end);
                                        end;

                                        task.wait(v431.Length);

                                        if not (v417 and v417.Parent) then
                                            script:SetAttribute("Using", false);

                                            return;
                                        end;

                                        u188("Light");
                                    end;

                                    v439 = (v430 == "Grenade" or v430 == "PlaceableGrenade") and ({ "ThrowStart", u305 and "UnderHandThrow" or "OverHandThrow" } or { "Throw" }) or { "Throw" };
                                    v341 = nil;
                                    v356 = nil;

                                    for v352, v351 in pairs(v439) do
                                        v376 = v314.AnimSpeed or 1;
                                        v341 = u182(v351, v376);

                                        if not v341 then
                                            script:SetAttribute("Using", false);

                                            return;
                                        end;

                                        if v352 == #v439 then
                                            if v430 ~= "Normal" then
                                                v356 = tick();
                                                task.wait(0.3);

                                                if not (v417 and v417.Parent) then
                                                    break;
                                                end;

                                                for v475, v362 in pairs(u14:GetChildren()) do
                                                    v362.Transparency = 1;
                                                    v353 = v362:FindFirstChild("Effect");

                                                    if v353 then
                                                        v353:ClearAllChildren();
                                                        v390 = v362:FindFirstChild("Fuse");

                                                        if v390 then
                                                            v390:Stop();
                                                        end;
                                                    end;
                                                end;
                                            end;
                                        else
                                            task.wait(v341.Length / v376);
                                            u188(v351);
                                        end;
                                    end;

                                    v396 = { v432, v315, (CameraController:GetAttribute("ViewmodelCFrame") or Camera.CFrame) * CFrame.new(0.5, 0, 0) * CFrame.Angles(v314.Offset or 0, 0, 0) };

                                    if v430 == "PlaceableGrenade" and u305 then
                                        v355, v354 = RaycastUtil:MouseRaycast(u6, {
                                            VFX_PARTS,
                                            script_Parent,
                                            Drops,
                                            Plants
                                        }, 4);

                                        if v354 then
                                            v396[4] = v354.CFrame:PointToObjectSpace(v355);
                                            v396[5] = v354;
                                        else
                                            v396[4] = 0;
                                        end;
                                    elseif v430 == "Grenade" and u305 then
                                        v396[4] = 0;
                                    end;

                                    u5("Fire", "k@\218v4\1\236\153i\187\169v\148\191\230\193\216\130\176g", "\195\142 F\238#\146\194\31\20IO\145\130\1Q\140NP\134", unpack(v396));
                                    task.spawn(u261, {
                                        Strength = Vector3.new(4, 4, 4),
                                        Speed = 0.25,
                                        SnapBack = true,
                                        Angles = { -179, 180 }
                                    });

                                    if v430 == "Normal" then
                                        v356 = tick();

                                        while tick() - v356 < v341.Length and (v341.IsPlaying and u11 == v417) do
                                            task.wait();
                                        end;
                                    end;

                                    u47 = "None";

                                    if v430 == "Normal" then
                                        script:SetAttribute("Using", false);
                                        u32 = false;

                                        return;
                                    end;

                                    u302(math.max(v341.Length, 0.46), u309, 3, v356);
                                end;

                                u5("Fire", "k@\218v4\1\236\153i\187\169v\148\191\230\193\216\130\176g", "\195\142 F\238#\146\194\31\20IO\145\130\1Q\140NP\134", v432, v311.Name);
                                task.spawn(u261, v321);
                                v397 = v317.Cooldown;

                                if v317.KeycardColor then
                                    u188("Use");
                                    u182("Use", 1);
                                    task.wait(v397);
                                elseif v315 == "Lighter" then
                                    v332 = u11;
                                    u188("Use");
                                    u182("Use", 1);
                                    task.wait(0.5);

                                    if not (v332 and v332.Parent) then
                                        script:SetAttribute("Using", false);

                                        return;
                                    end;

                                    for v473, v418 in u14.LightPart:GetChildren() do
                                        v418.Enabled = not v418.Enabled;
                                    end;

                                    task.wait((math.max(v397 - 0.5, 0)));
                                else
                                    if v317.HealthItem then
                                        v342 = v317.AnimationTimeScale;
                                        u188("Use");
                                        u182("Use", v342);
                                        u302(v397, u309, 1);
                                    end;

                                    v472 = v317.SwingAnimSpeed or 1;
                                    u188("Swing", 0);
                                    u182("Swing", v472);
                                    v449 = u24.Local.WindupLoop ~= nil;
                                    v440 = u182(v449 and "WindupLoop" or "Windup", v472, v449 and 0.15 or 0);

                                    if v440 then
                                        v465 = v449 and v397 and v397 or v440.Length / v472;
                                        v419 = tick();
                                        v399 = v318.MeleeChecks;
                                        v398 = u11;
                                        v357 = 0;
                                        v370 = 0;
                                        v382 = (1 / 0);
                                        u392 = nil;
                                        u366 = nil;
                                        u371 = nil;
                                        v346 = nil;
                                        u442 = 0;
                                        u459 = nil;
                                        u450 = nil;
                                        v323 = nil;

                                        while Run.Heartbeat:Wait() do
                                            if u11 ~= v398 then
                                                script:SetAttribute("Using", false);
                                                break;
                                            end;

                                            v377 = (tick() - v419) / v465;
                                            v378 = math.clamp(v377, 0, 1);
                                            v322 = 0;

                                            for v344, v343 in pairs(v399) do
                                                v322 = v343[1] <= v378 and v344 or v322;
                                            end;

                                            if v357 ~= v322 then
                                                v405 = CameraController:GetAttribute("ViewmodelCFrame") or Camera.CFrame;

                                                for v478, v433 in pairs(v399[v322][2]) do
                                                    v420 = (v405 * v433.Offset).Position;
                                                    v406 = v405.LookVector * v433.Range;
                                                    v380, v381, v391, v383, v379 = RaycastUtil:Raycast(v420, v406, "Blacklist", {
                                                        script_Parent,
                                                        VFX_PARTS,
                                                        Drops,
                                                        Plants
                                                    }, script:GetAttribute("DebugShowRays"), u8, true);

                                                    if v379 then
                                                        Debris:AddItem(v379, 3);
                                                    end;

                                                    if v380 and v380.Parent then
                                                        v364 = v380.Name;
                                                        v363 = v380.Parent;

                                                        if v363:FindFirstChild("Humanoid") or v363.Parent:FindFirstChild("Humanoid") then
                                                            v407 = v364 == "Head" and 7 or (v364:find("Torso") and 6 or (v364:find("Arm") and 5 or 4));
                                                        else
                                                            v407 = (v363.Name == "NodeSpark" or v363.Name == "TreeX") and 3 or (v380:IsA("Terrain") and 1 or 2);
                                                        end;

                                                        v345 = (v381 - v420).Magnitude;
                                                    else
                                                        v407 = 0;
                                                        v345 = (1 / 0);
                                                    end;

                                                    if v370 < v407 or v407 == v370 and v345 < v382 then
                                                        u366 = v380.CFrame:PointToObjectSpace(v381);
                                                        v323 = v406;
                                                        u450 = v383;
                                                        u459 = v381;
                                                        u442 = v322;
                                                        v346 = v405;
                                                        u371 = v391;
                                                        u392 = v380;
                                                        v382 = v345;
                                                        v370 = v407;
                                                    end;
                                                end;
                                            end;

                                            if v378 >= 1 then
                                                break;
                                            end;

                                            v357 = v322;
                                        end;

                                        if script:GetAttribute("Using") then
                                            if not v449 then
                                                u188("Windup", 0);
                                            end;

                                            v441 = script_Parent.PrimaryPart:FindFirstChild(v311.Name .. "Swing");

                                            if v441 then
                                                if v449 then
                                                    v441:Play();
                                                else
                                                    SoundModule:PlayDuplicateSound(v441, nil, nil, true, u309.Skin);
                                                end;
                                            end;

                                            v421 = math.round(v432 * 10000);
                                            u408 = Random.new(v421):NextInteger(1, 1000000000);
                                            u400 = Random.new(v421):NextInteger(1, 10000000000);
                                            u365 = v346 or (CameraController:GetAttribute("ViewmodelCFrame") or Camera.CFrame);

                                            if v323 then
                                                u434, u422, u325, u409 = RaycastUtil:Raycast(u365.Position, v323 * 1.5, "Blacklist", {
                                                    script_Parent,
                                                    VFX_PARTS,
                                                    Drops,
                                                    Plants
                                                }, script:GetAttribute("DebugShowRays"), u9, true);
                                            else
                                                u422 = nil;
                                                u409 = nil;
                                                u434 = nil;
                                                u325 = nil;
                                            end;

                                            if u392 and u392.Parent then
                                                v333 = u135;
                                                v324 = math.random(-15, 15) / 100;
                                                v466 = math.random(-15, 15) / 100;
                                                v333.Target = Vector3.new(v324, v466, 0.5) * (v318.BounceMult or 1);
                                            end;

                                            task.spawn(function() -- Line: 1754
                                                -- upvalues: u293 (ref), u392 (ref), u366 (ref), u459 (ref), u371 (ref), u450 (ref), u408 (copy), u400 (copy), u365 (ref), u442 (ref), u434 (ref), u422 (ref), u325 (ref), u409 (ref), u309 (copy)
                                                local v498 = {};
                                                local v499;

                                                if u366 and (u392 and u392.Parent) then
                                                    v499 = u392.CFrame * u366;
                                                else
                                                    v499 = u459;
                                                end;

                                                v498[1], v498[2], v498[3], v498[4], v498[5], v498[6], v498[7], v498[8], v498[9] = u392, v499, u371, u450, u408, u400, nil, u365, u442;
                                                u293(v498, {
                                                    u434,
                                                    u422,
                                                    u325,
                                                    u409
                                                }, true, u309.ID == 31);
                                            end);
                                            v393 = u392 and "Hit" or "Miss";
                                            u182(v393, v472, v393 == "Hit" and 0.1 or 0.4, 10);

                                            if not v449 then
                                                task.wait(v397 - v465);
                                            end;
                                        end;
                                    else
                                        Run.Heartbeat:Wait();
                                    end;
                                end;

                                v484 = 8;
                                continue;
                            end;

                            warn("MELEE SYNCHRONIZATION INTERNAL ERROR: ", v432);
                        end;
                    end;

                    v484 = 13;
                    continue;
                elseif v484 == 13 then
                    v484 = -1;
                    v484 = 15;
                    continue;
                elseif v484 == 14 then
                    v484 = -1;
                    v308 = true;

                    if not v306 then
                        v306 = true;

                        if not u33 then
                            task.spawn(u191, "Auto");
                        end;
                    end;

                    if u49 then
                        if u33 == "Auto" then
                            u192();
                        elseif not v317.KeepAimAfterShot then
                            u50 = true;
                            task.delay(0.7, function() -- Line: 1269
                                -- upvalues: u50 (ref)
                                u50 = false;
                            end);
                        end;

                        v484 = 2;
                        continue;
                    end;

                    Run.Heartbeat:Wait();
                    v484 = 15;
                    continue;
                elseif v484 == 15 then
                    v484 = -1;
                    v484 = 0;
                    continue;
                elseif v484 == 16 then
                    v484 = -1;
                    v460 = v316.Spread;
                    v367 = v316.Bullet;
                    v423 = v316.Casing;
                    v410 = v316.Recoil;
                    u413 = v410.VM;
                    u426 = v410.Camera;
                    v443 = 1 - (u43.FireRateMult or 0);
                    v404 = 60 / v317.RPM * v443;
                    v349 = 60 / v317.BurstRPM * v443;

                    for v453 = 1, v317.Burst do
                        u188("Inspect", 0);
                        u188("Shoot", 0);
                        u182("Shoot", 1, 0);

                        if v423 and not v423.IgnoreShoot then
                            u151(v423);
                        end;

                        v452 = script:GetAttribute("Aiming");
                        v335 = u46 or u21;

                        if not (u43.Scope and v452) then
                            VFXModule:FlashPart(v335);
                        end;

                        v469 = script_Parent.PrimaryPart:FindFirstChild(v311.Name .. "Shoot");

                        if v469 then
                            SoundModule:PlayDuplicateSound(v469, nil, nil, true, u309.Skin);
                        end;

                        u92 = tick();
                        v385 = u309.Skin == "Hot Rod" and 0.75 or 1;
                        v336 = 1 + (v452 and u43.GunRecoilAimMult or 0);
                        v334 = v460[v452 and "Aiming" or "Hip"].ShootingExtra * (1 + (u43[(v452 and "Aim" or "Hip") .. "SpreadMult"] or 0)) * (u96 < 0.001 and 0 or u96) * (u312[(v452 and "Aim" or "Hip") .. "SpreadMult"] or 1);
                        u96 = math.min(u96 + 1 / v460.Shooting.BulletsForMax, 1);
                        v451 = u93 < 0.001 and 0 or math.floor(u93 * 100) / 100;
                        v372 = v334 < 0.001 and 0 or math.floor(v334 * 100) / 100;
                        v461 = v451 + v372;
                        v454 = CFrame.Angles(v367.Offset or 0, 0, 0);
                        v455 = Camera.CFrame;
                        v467 = workspace:GetServerTimeNow();
                        v326 = math.round(v467 * 10000);
                        v411 = Random.new(v326);
                        u447 = v411.NextInteger(v411, 1, 1000000000);
                        v358 = Random.new(v326);
                        v476 = v453;
                        v373 = {};

                        for v436 = 1, u312.Bullets or 1 do
                            v347 = {
                                Radius = v358:NextNumber(0, math.floor(v461 * 100) / 100) / 500,
                                Degree = v358:NextNumber(0, 6.283185307179586)
                            };
                            v384 = math.floor(v461 * 100) / 100;
                            v435 = math.max(1, v384) * 1000000000;
                            v347.ID = v358:NextInteger(1, (math.ceil(v435)));
                            table.insert(v373, v347);
                            v479 = v436;
                        end;

                        v445 = v335.Position - vmGraphics.Shift;
                        v463 = script_Parent.PrimaryPart.CFrame * CFrame.new(0, 1.5, 0);
                        u448 = {};
                        v395, v477 = RaycastUtil:MouseRaycast(u7, VFXModule.WithSeatedVehicles({ script_Parent, VFX_PARTS }));

                        if u43.HideTracer or not vmGraphics.LocalTracers and VFXModule.IsBulletTracer(u312.TracerName) then
                            v327 = "";
                        elseif table.find(VFXModule.TracerSkins, u309.Skin) then
                            v327 = u309.Skin .. "Bullet";
                        else
                            v327 = u312.TracerName;
                        end;

                        for v480, v444 in pairs(u312.Homing and {} or v373) do
                            v462 = v454 * CFrame.Angles(math.sin(v444.Degree) * v444.Radius, math.cos(v444.Degree) * v444.Radius, 0);
                            u359 = v444.ID;
                            v412 = VFXModule.CreateProjectile;
                            v456 = VFXModule;
                            v468 = {
                                FilterType = "Blacklist",
                                Position = v445,
                                Direction = (CFrame.new(v445, v395) * v462).LookVector,
                                PositionFirst = v463.p
                            };
                            v446 = RaycastParams.new();
                            v446.FilterType = Enum.RaycastFilterType.Include;
                            v446.FilterDescendantsInstances = { workspace.Terrain };
                            v446.IgnoreWater = true;

                            if workspace:Raycast(v463.p, v445 - v463.p, v446) then
                                v374 = (v445 - v463.p).Unit;
                            else
                                v374 = (v455 * v462).LookVector;
                            end;

                            v468.DirectionFirst = v374;
                            v468.Filters = {
                                script_Parent,
                                VFX_PARTS,
                                Drops,
                                Plants
                            };
                            v468.FilterFunction = u312.FilterType or "Hit";
                            v468.VisualizeRay = script:GetAttribute("DebugShowRays");
                            v468.Speed = v367.Speed * (1 + (u43.SpeedMult or 0)) * (u312.SpeedMult or 1);
                            v468.Gravity = v367.Gravity * (u312.GravityMult or 1);
                            v468.MaxRange = v367.MaxRange * (1 + (u43.RangeMult or 0)) * (u312.RangeMult or 1);
                            v468.Size = u312.BulletSize;
                            v468.TracerName = v327;

                            function v468.HitFunction(...) -- Line: 1405
                                -- upvalues: u293 (ref), u447 (copy), u359 (copy), u448 (copy), u312 (ref)
                                local v489 = { ... };
                                u293({
                                    v489[1],
                                    v489[2],
                                    v489[3],
                                    v489[4],
                                    u447,
                                    u359,
                                    u448
                                }, nil, u312.Impact);
                            end;

                            function v468.MissFunction() -- Line: 1409
                                -- upvalues: u5 (ref), u359 (copy), u447 (copy)
                                u5("Fire", "k@\218v4\1\236\153i\187\169v\148\191\230\193\216\130\176g", "\147?%\162K\200\129\236e\1-\228\211\151\188\184\168\148\29D", u359, u447);
                            end;

                            v457, v401 = pcall(v412, v456, v468);

                            if not v457 then
                                warn(v401, " - BULLET CALCULATION ERROR");
                            end;
                        end;

                        v313 = v313 - 1;
                        script:SetAttribute("LocalAmmo", v313);
                        u5("Fire", "k@\218v4\1\236\153i\187\169v\148\191\230\193\216\130\176g", "\195\142 F\238#\146\194\31\20IO\145\130\1Q\140NP\134", v467, v311.Name, v455, v463:PointToObjectSpace(v445), v463, v451, v372, v395);
                        v369 = u250;
                        v437 = TableUtil:TableRandom(u413.Pos.X);
                        v375 = TableUtil:TableRandom(u413.Pos.Y);
                        v458 = Vector3.new(v437, v375, TableUtil:TableRandom(u413.Pos.Z)) * v385;
                        v424 = TableUtil:TableRandom(u413.Rot.Y);
                        v425 = math.rad(v424);
                        v328 = TableUtil:TableRandom(u413.Rot.X);
                        v386 = math.rad(v328) * v336;
                        v368 = TableUtil:TableRandom(u413.Rot.Z);
                        v329 = math.rad(v368) * v336;
                        v369(v458, Vector3.new(v425, v386, v329) * v385, u413.StartTime);
                        u360 = u101.Code;
                        u99 = 0;
                        u100 = u100 + 1;
                        u102 = tick();
                        v414, v427 = u426.RecoilStart(u100);
                        v330, v338 = u426.RecoilFinish(u100);
                        v387 = v414 + TableUtil:TableRandom(u426.Shake.Y);
                        v394 = v427 + TableUtil:TableRandom(u426.Shake.X);
                        v337 = -math.rad(v394);
                        u389 = math.rad(v387);
                        u415 = v337;
                        v388 = -math.rad(v338);
                        u331 = math.rad(v330);
                        u428 = v388;
                        u348 = tick();
                        u464 = 0;
                        u339 = 0;
                        u402 = 0;
                        u403 = u426.Duration - u426.FinishStart;
                        task.spawn(function() -- Line: 1455
                            -- upvalues: u43 (ref), u464 (ref), u426 (copy), u389 (ref), u415 (ref), CFrame_new_ret6 (ref), u402 (ref), u339 (ref), u403 (copy), u331 (ref), u428 (ref), u348 (copy), u413 (copy), u101 (ref), u360 (copy), u250 (ref)
                            local v490 = true;
                            local v491 = false;

                            while v490 or not v491 do
                                local Attribute = script:GetAttribute("DebugFrameworkSpeed");
                                local v492 = Run.Heartbeat:Wait() * Attribute;

                                if v490 then
                                    local v493 = (script:GetAttribute("Aiming") and 0.7 or 1.2) * (StateController:GetAttribute("IsCrouch") and 0.75 or 1) * (1 + (u43.RecoilMult or 0)) * recoilInputMult();
                                    local v494 = u464;
                                    u464 = math.min(u464 + v492, u426.FinishStart);
                                    local v495 = (u464 - v494) / u426.FinishStart * v493;
                                    local CFrame_Angles_ret = CFrame.Angles(u389 * v495, u415 * v495, 0);
                                    CFrame_new_ret6 = CFrame_new_ret6 * CFrame_Angles_ret;
                                    Camera.CFrame = Camera.CFrame * CFrame_Angles_ret;
                                    local v496 = u402;
                                    u339 = math.min(u339 + v492, u426.Duration);
                                    u402 = math.clamp(u339 - u426.FinishStart, 0, u403);
                                    local v497 = (u402 - v496) / u403 * v493;
                                    local CFrame_Angles_ret2 = CFrame.Angles(u331 * v497, u428 * v497, 0);
                                    CFrame_new_ret6 = CFrame_new_ret6 * CFrame_Angles_ret2;
                                    Camera.CFrame = Camera.CFrame * CFrame_Angles_ret2;

                                    if tick() - u348 >= u426.Duration / Attribute then
                                        v490 = false;
                                    end;
                                end;

                                if tick() - u348 >= u413.StartTime / Attribute and not v491 then
                                    v491 = true;

                                    if u101.Code == u360 or not u101.Code then
                                        u250(Vector3.new(), Vector3.new(), u413.EndTime);
                                    end;
                                end;
                            end;
                        end);
                        task.defer(u261, v321, v452 and 0.4 or 1);

                        if v317.BurstRPM > 0 then
                            task.wait(v349);

                            if v313 <= 0 or (u172("Equip") or (InventoryController:GetAttribute("Open") or (CameraController:GetAttribute("ViewmodelCFrame") or tick() - u66 < 0.1))) then
                                script:SetAttribute("Using", false);

                                if not u309 then
                                    return;
                                end;

                                break;
                            else
                                v416 = InventoryController.Fetch:Invoke("Toolbar");

                                if v416 then
                                    v361 = v416[script:GetAttribute("Equipped")];

                                    if v361 == nil or v361 == 0 then
                                        v361 = false;
                                    end;
                                else
                                    v361 = nil;
                                end;

                                if v361 and (u309.Durability ~= nil and u309.Durability > 0) then
                                    continue;
                                else
                                    break;
                                end;
                            end;
                        end;
                    end;

                    if v320 then
                        u188("AimStart");
                        u188("AimHold");
                        u48 = "None";
                        u51 = false;

                        for v474, v350 in pairs(u14:GetChildren()) do
                            if v350:IsA("BasePart") and v350.Name:find("Arrow") then
                                v350.Transparency = 1;
                            end;
                        end;
                    end;

                    task.wait(v404);
                    v470 = v317.BoltAnimSpeed or 1;

                    if not u24.Local.Bolt then
                        v484 = 8;
                        continue;
                    end;

                    v340 = u11;
                    v438 = u182("Bolt", v470);

                    if v438 then
                        script:SetAttribute("CanUse", true);
                        task.wait(v438.Length);
                        script:SetAttribute("CanUse", nil);

                        if v340 and v340.Parent then
                            u188("Bolt");
                            v484 = 8;
                            continue;
                        end;
                    end;

                    break;
                else
                    break;
                end;
            end;
        end;
    end);
end;

local function u507() -- Line: 1797
    -- upvalues: u32 (ref)
    u32 = false;
end;

u191 = function(p508) -- Line: 1801
    -- upvalues: u33 (ref), u49 (ref), u192 (ref), Items (copy), ToolInfo (copy), u506 (ref), u50 (ref), u172 (copy), u105 (ref), u66 (ref), u182 (copy), u188 (copy), u43 (ref), ItemClass (copy), u36 (ref)
    local v509 = u33;

    if p508 then
        u33 = p508;
    else
        u33 = true;
    end;

    if p508 == nil and v509 == "Auto" then
        return;
    end;

    while u33 ~= false do
        u49 = false;
        local Attribute = script:GetAttribute("Using");

        if u33 == "Auto" and not Attribute then
            u192();
        end;

        local Attribute2 = script:GetAttribute("Aiming");
        local v510 = InventoryController.Fetch:Invoke("Toolbar");
        local v511;

        if v510 then
            v511 = v510[script:GetAttribute("Equipped")];

            if v511 == nil then
                v511 = false;
            elseif v511 == 0 then
                v511 = false;
            end;
        else
            v511 = nil;
        end;

        local v512;

        if v511 then
            v512 = Items[v511.ID];
        else
            v512 = v511;
        end;

        local v513;

        if v512 then
            v513 = ToolInfo[v512.Name];
        else
            v513 = v512;
        end;

        if v513 then
            v513 = v513.Weapon;
        end;

        local v514;

        if v513 then
            v514 = v513.ThrowInfo;
        else
            v514 = v513;
        end;

        if v514 and (v514.Logic == "Grenade" or v514.Logic == "PlaceableGrenade") then
            return u506(true);
        end;

        local v515 = true;

        if v512 and (v512.Type ~= "Bench" and (v512.Name ~= "Blueprint" and not (u50 or (u172("Equip") or (u105 or (u172("Bolt") or (u172("Throw") or (InventoryController:GetAttribute("Open") or (CameraController:GetAttribute("FreeLooking") or (tick() - u66 < 0.1 or not v511)))))))))) then
            if v512.Type == "Tool" and (v513.AimDownSpeed == nil or Attribute) then
                v515 = false;
            end;
        else
            v515 = false;
        end;

        if v515 then
            if not Attribute2 then
                script:SetAttribute("Aiming", true);
                u182("Aim");
                u188("Inspect");

                if type(v511) == "table" then
                    u43 = ItemClass.AttachmentStats(v511, script:GetAttribute("Aiming"));
                end;
            end;

            u49 = u36 >= 1;
        elseif Attribute2 then
            script:SetAttribute("Aiming", false);
            u188("Aim");

            if type(v511) == "table" then
                u43 = ItemClass.AttachmentStats(v511, script:GetAttribute("Aiming"));
            end;
        end;

        Run.Heartbeat:Wait();
    end;

    script:SetAttribute("Aiming", false);
    u188("Aim");
end;

u192 = function() -- Line: 1849
    -- upvalues: u33 (ref)
    u33 = false;
end;

local function u525(p516, p517, p518) -- Line: 1859
    -- upvalues: u13 (ref), u17 (ref), u31 (ref), u10 (ref), u14 (ref)
    if not (u13 and u17) then
        return false;
    end;

    local v519 = u31 and (u31.Model == u10 and u31) or nil;
    local v520 = u14 and u14:FindFirstChild("ReloadMissile");
    local ReloadMissile = u17:FindFirstChild("ReloadMissile");
    local LeftArm = u13:FindFirstChild("LeftArm");

    if not (LeftArm and (LeftArm:IsA("Motor6D") and LeftArm)) then
        LeftArm = nil;
    end;

    local v521 = {
        Missile = Vector3.new(0, 0, 0),
        MissileShown = false,
        Kind = p516,
        Start = os.clock(),
        Keys = p517,
        Name = p518,
        Played = {},
        Model = u10,
        Pivot = v519 and v519.Pivot or u13.CFrame:PointToObjectSpace(u17.Position),
        Pos = v519 and (v519.Pos or Vector3.new(0, 0, 0)) or Vector3.new(0, 0, 0),
        Rot = v519 and (v519.Rot or Vector3.new(0, 0, 0)) or Vector3.new(0, 0, 0),
        Hand = v519 and (v519.Hand or Vector3.new(0, 0, 0)) or Vector3.new(0, 0, 0),
        Roll = v519 and (v519.Roll or 0) or 0
    };

    if not (v520 and (ReloadMissile and v520)) then
        v520 = nil;
    end;

    v521.MissileRoot = v520;
    v521.MissileWeld = ReloadMissile;
    local v522 = v519 and v519.MissileLoaded;

    if v522 then
        ReloadMissile = v522;
    elseif ReloadMissile then
        ReloadMissile = ReloadMissile.C0;
    end;

    v521.MissileLoaded = ReloadMissile;
    v521.ArmMotor = LeftArm;
    local v523 = v519 and v519.ArmBase;

    if not v523 then
        if LeftArm then
            v523 = LeftArm.C0;
        else
            v523 = LeftArm;
        end;
    end;

    v521.ArmBase = v523;
    local v524 = v519 and v519.ArmC1;

    if v524 then
        LeftArm = v524;
    elseif LeftArm then
        LeftArm = LeftArm.C1;
    end;

    v521.ArmC1 = LeftArm;
    u31 = v521;

    return true;
end;

function HasReserveAmmo()
    -- upvalues: Items (copy)
    local v526 = InventoryController.Fetch:Invoke("Toolbar");
    local v527;

    if v526 then
        v527 = v526[script:GetAttribute("Equipped")];

        if v527 == nil then
            v527 = false;
        elseif v527 == 0 then
            v527 = false;
        end;
    else
        v527 = nil;
    end;

    if v527 then
        v527 = Items[v527.ID];
    end;

    if v527 then
        v527 = v527.AmmoType;
    end;

    if not v527 then
        return false;
    end;

    local v528 = InventoryController.Fetch:Invoke("NoSkins");

    for _, v in { "Inventory", "Toolbar" } do
        for _, v2 in v528 and (v528[v] or {}) or {} do
            if v2 ~= 0 and v2.Amount > 0 then
                local v529 = Items[v2.ID];

                if v529 and (v529.Type:find("Ammo") and v529.AmmoType == v527) then
                    return true;
                end;
            end;
        end;
    end;

    return false;
end;

local function u575(p530) -- Line: 1898
    -- upvalues: u104 (ref), u24 (copy), u172 (copy), u105 (ref), Items (copy), u43 (ref), NumberUtil (copy), ToolInfo (copy), u5 (copy), u14 (ref), WeldModule (copy), u11 (ref), u51 (ref), u188 (copy), u106 (ref), u182 (copy), ReloadLoop (copy), u525 (copy)
    local v531, v532, v533, v534, v535, v536, v537, v538, v539;
    local u104, v531, v532, v533, v534, v535, v536, v537, v538, v539;
    local v540 = 0;

    while true do
        if v540 == 0 then
            v540 = -1;
            u104 = true;
            v531 = 0;
            v532 = true;
            v533 = {};
            v534 = nil;
            v535 = nil;
            v536 = false;
            v537 = nil;
            v540 = 1;
            continue;
        elseif v540 == 1 then
            v540 = -1;

            if v531 >= 0.5 or p530 and not v532 then
                if v531 <= 0 or not (v533 and (v531 >= 0.5 or not (v534 and (v535 and v535 <= v534.Amount)))) then
                    return false;
                end;

                local v541 = nil;

                if v531 >= 0.5 then
                    local v542 = {};

                    for _, v in pairs(v533) do
                        local v543 = Items[v.ID];
                        local v544 = {
                            Selectable = true,
                            Image = v543.AmmoWheelImage,
                            Name = v543.Name,
                            Description = v543.Description,
                            Cost = NumberUtil:FormatNumber(v.Amount) .. " Left",
                            SelectFirst = v.IsEquipped
                        };
                        table.insert(v542, v544);
                    end;

                    local v545 = WheelController.Open:Invoke(v542, "Reload", true);

                    if not v545 then
                        return;
                    end;

                    local v546 = v533[v545];

                    if not v546 or v534 and (v534.ID == v546.ID and (v535 and v535 <= v534.Amount)) then
                        return;
                    end;

                    v541 = v546.ID;
                elseif v536 and not p530 then
                    return;
                end;

                if v537 ~= script:GetAttribute("Equipped") then
                    return;
                end;

                local v547 = InventoryController.Fetch:Invoke("Toolbar");
                local u548;

                if v547 then
                    u548 = v547[script:GetAttribute("Equipped")];

                    if u548 == nil then
                        u548 = false;
                    elseif u548 == 0 then
                        u548 = false;
                    end;
                else
                    u548 = nil;
                end;

                local Weapon = ToolInfo[Items[u548.ID].Name].Weapon;
                u5("Fire", "k@\218v4\1\236\153i\187\169v\148\191\230\193\216\130\176g", "\1887\1g\18\228\158\151\249B`\176\1ti\186\206\201S\r", workspace:GetServerTimeNow(), v541 or "None");

                if not v541 then
                    for _, v in pairs(v533) do
                        if v.IsEquipped then
                            v541 = v.ID;
                            break;
                        end;
                    end;
                end;

                local u549 = v541 or v533[1].ID;

                if p530 then
                    return true, u549;
                end;

                if u14 and u14:FindFirstChild("ReloadMissile") then
                    u14.ReloadMissile:SetAttribute("Ammo", u549);
                end;

                local Attribute = script:GetAttribute("Aiming");
                task.delay(v536 and Attribute and 1 or 0.1, function() -- Line: 2014
                    -- upvalues: u14 (ref), WeldModule (ref), u548 (copy), u549 (copy), u11 (ref)
                    if not (u14 and u14.Parent) then
                        return;
                    end;

                    WeldModule:WeldAttachments(u14, u548, nil, nil, u549, u11:GetScale());
                end);

                if v536 then
                    if Attribute then
                        u51 = true;
                    end;

                    return;
                end;

                u188("Inspect");
                u105 = true;
                local BoltFed = Weapon.BoltFed;
                local ReloadAnimSpeed = Weapon.ReloadAnimSpeed;

                if type(ReloadAnimSpeed) == "table" then
                    ReloadAnimSpeed = ReloadAnimSpeed[u548.Skin or "Default"] or (ReloadAnimSpeed.Default or ReloadAnimSpeed);
                end;

                local u550 = u11;
                local u551 = u106;
                task.delay(0.1, function() -- Line: 2033
                    -- upvalues: u550 (copy), u188 (ref)
                    if not (u550 and u550.Parent) then
                        return;
                    end;

                    u188("Unloaded", 0);
                    u188("Loaded", 0);
                end);

                if BoltFed then
                    local v552 = ReloadAnimSpeed or {};
                    local v553 = u182("Reload1", v552[1]);

                    if not v553 then
                        u105 = false;

                        return;
                    end;

                    task.wait((math.max(v553.Length / v552[1] - 0.15, 0)));

                    if not (u550 and u550.Parent) then
                        return;
                    end;

                    local u554 = nil;
                    u554 = InputService.InputBegan:Connect(function(p555, p556) -- Line: 2048
                        -- upvalues: u551 (ref), u106 (ref), u5 (ref), u554 (ref)
                        local UserInputType = p555.UserInputType;

                        if InputService:GetFocusedTextBox() or (p556 or UserInputType ~= Enum.UserInputType.MouseButton1) then
                            return;
                        end;

                        if u551 == u106 then
                            u5("Fire", "k@\218v4\1\236\153i\187\169v\148\191\230\193\216\130\176g", "\1887\1g\18\228\158\151\249B`\176\1ti\186\206\201S\r", workspace:GetServerTimeNow(), "Cancel");
                        end;

                        u551 = nil;
                        u554:Disconnect();
                    end);

                    if u551 == u106 then
                        local v557, v558, v559;
                        local v560 = 0;

                        while true do
                            if v560 == 0 then
                                v560 = -1;
                                local v561 = u182("Reload2", v552[2], 0.15);

                                if not v561 then
                                    u105 = false;

                                    return;
                                end;

                                local v562 = ReloadLoop(v561, u550) / v552[2];
                                v557 = math.max(v562, 0.1);
                                v558 = os.clock() + v557;
                                v560 = 1;
                                continue;
                            elseif v560 == 1 then
                                v560 = -1;
                                v559 = os.clock();

                                if u551 ~= u106 then
                                    v560 = 3;
                                    continue;
                                end;

                                if v558 <= v559 then
                                    v558 = v558 + v557;
                                    local Reload2 = u24.Global.Reload2;

                                    if Reload2 then
                                        Reload2:Stop(0);
                                        Reload2:Play(0, 1, v552[2]);
                                    end;
                                end;

                                v560 = 2;
                                continue;
                            elseif v560 == 2 then
                                v560 = -1;
                                task.wait();

                                if not (u550 and u550.Parent) then
                                    return;
                                end;

                                v560 = 1;
                                continue;
                            elseif v560 == 3 then
                                v560 = -1;

                                if v558 - v559 <= v557 * 0.75 and v558 > v559 then
                                    v560 = 2;
                                    continue;
                                end;

                                u188("Reload2", 0.15);
                                break;
                            else
                                break;
                            end;
                        end;
                    end;

                    local v563 = u182("Reload3", v552[3], 0.15);

                    if not v563 then
                        u105 = false;

                        return;
                    end;

                    task.wait(Weapon.ReloadAnimTime or v563.Length / v552[3]);
                else
                    local ProceduralReload = Weapon.ProceduralReload;
                    local v564 = Items[u548.ID];
                    local v565, v566;

                    if ProceduralReload then
                        if u525("Reload", ProceduralReload, v564 and v564.Name) then
                            v565 = Weapon.ReloadAnimTime or ProceduralReload[#ProceduralReload][1];
                            local Reload = u24.Camera.Reload;

                            if Reload then
                                Reload:Play(0.2, 1, Reload.Length <= 0 and 1 or Reload.Length / v565);
                            end;
                        else
                            v566 = u182("Reload", ReloadAnimSpeed);

                            if not v566 then
                                u105 = false;

                                return;
                            end;

                            v565 = Weapon.ReloadAnimTime or v566.Length / ReloadAnimSpeed;
                        end;
                    else
                        v566 = u182("Reload", ReloadAnimSpeed);

                        if not v566 then
                            u105 = false;

                            return;
                        end;

                        v565 = Weapon.ReloadAnimTime or v566.Length / ReloadAnimSpeed;
                    end;

                    local os_clock_ret = os.clock();

                    while os.clock() - os_clock_ret < v565 do
                        if not u105 then
                            u188("Reload");

                            return;
                        end;

                        task.wait();
                    end;
                end;

                u105 = false;

                return;
            end;

            v532 = false;
            v539 = p530 and 0.1 or Run.Heartbeat:Wait();
            local v567 = InventoryController.Fetch:Invoke("Toolbar");
            local v568;

            if v567 then
                v568 = v567[script:GetAttribute("Equipped")];

                if v568 == nil then
                    v568 = false;
                elseif v568 == 0 then
                    v568 = false;
                end;
            else
                v568 = nil;
            end;

            v537 = script:GetAttribute("Equipped");
            v536 = (u24.Local.Reload or u24.Local.Reload1) == nil;

            if u172("Equip") or (u105 or (u172("Reload") or (u172("Bolt") or (InventoryController:GetAttribute("Open") or (script:GetAttribute("Using") or not v568))))) then
                v540 = 6;
                continue;
            end;

            if not u104 then
                v540 = 6;
                continue;
            end;

            local v569 = Items[v568.ID];
            v538 = v569.AmmoType;
            v534 = v568.Ammo;

            if v569 == nil or v569.BaseMaxAmmo == nil then
                v535 = false;
            else
                v535 = math.round(v569.BaseMaxAmmo * (1 + (u43 and u43.MaxAmmoMult or 0)));
            end;

            if v538 then
                v540 = 2;
                continue;
            end;

            v540 = 5;
            continue;
        elseif v540 == 2 then
            v540 = -1;
            local v570 = InventoryController.Fetch:Invoke("NoSkins");
            v533 = {};

            for _, v in pairs({ "Inventory", "Toolbar" }) do
                for _, v2 in pairs(v570[v]) do
                    if v2 ~= 0 and v2.Amount > 0 then
                        local ID = v2.ID;
                        local Amount = v2.Amount;
                        local v571 = Items[ID];
                        local AmmoType = v571.AmmoType;

                        if v571.Type:find("Ammo") and v538 == AmmoType then
                            local v572 = false;

                            for _, v3 in pairs(v533) do
                                if v3.ID == ID then
                                    v3.Amount = v3.Amount + Amount;
                                    v572 = true;
                                    break;
                                end;
                            end;

                            if not v572 then
                                local v573 = {
                                    ID = ID,
                                    Amount = Amount
                                };
                                local v574;

                                if v534 == nil then
                                    v574 = false;
                                else
                                    v574 = v534.ID == ID;
                                end;

                                v573.IsEquipped = v574;
                                table.insert(v533, v573);
                            end;
                        end;
                    end;
                end;
            end;

            if #v533 > 0 then
                v540 = 3;
                continue;
            end;

            v540 = 5;
            continue;
        elseif v540 == 3 then
            v540 = -1;
            v531 = v531 + v539;
            v540 = 4;
            continue;
        elseif v540 == 4 then
            v540 = -1;

            if p530 then
                v540 = 6;
                continue;
            end;

            v540 = 5;
            continue;
        elseif v540 == 5 then
            v540 = -1;
            v540 = 1;
            continue;
        elseif v540 == 6 then
            v540 = -1;
            v531 = 0;

            if not u104 then
                v540 = -2;
                break;
            end;

            v540 = 4;
            continue;
        else
            break;
        end;
    end;

    if v540 == -2 then
        break;
    end;
end;

local function _() -- Line: 2111
    -- upvalues: u104 (ref)
    u104 = false;
    WheelController.Close:Invoke("Reload");
end;

local function u580() -- Line: 2116
    -- upvalues: u10 (ref), u172 (copy), u105 (ref), u188 (copy), Items (copy), ToolInfo (copy), u525 (copy), u182 (copy)
    if u10 == nil or (u172("Equip") or (u105 or (script:GetAttribute("Using") or script:GetAttribute("Aiming")))) then
        return;
    end;

    u188("Inspect");
    local v576 = InventoryController.Fetch:Invoke("Toolbar");
    local v577;

    if v576 then
        v577 = v576[script:GetAttribute("Equipped")];

        if v577 == nil then
            v577 = false;
        elseif v577 == 0 then
            v577 = false;
        end;
    else
        v577 = nil;
    end;

    if v577 then
        v577 = Items[v577.ID];
    end;

    local v578;

    if v577 then
        v578 = ToolInfo[v577.Name];
    else
        v578 = v577;
    end;

    local v579 = v578 and v578.Weapon and v578.Weapon.ProceduralInspect;

    if v579 and u525("Inspect", v579, v577.Name) then
        return;
    end;

    u182("Inspect");
end;

local function u585() -- Line: 2130
    -- upvalues: u11 (ref), u120 (ref), Items (copy), u5 (copy), u204 (copy)
    local v581 = InventoryController.Fetch:Invoke("Toolbar");
    local v582;

    if v581 then
        v582 = v581[script:GetAttribute("Equipped")];

        if v582 == nil then
            v582 = false;
        elseif v582 == 0 then
            v582 = false;
        end;
    else
        v582 = nil;
    end;

    if not (v582 and u11) then
        return;
    end;

    local Attachments = v582.Attachments;

    if not Attachments then
        return;
    end;

    local v583 = tick();

    if v583 - u120 < 0.15 then
        return;
    end;

    u120 = v583;
    local v584 = nil;

    for _, v in pairs(Attachments) do
        local AttachmentStats = Items[v.ID].AttachmentStats;

        if AttachmentStats and AttachmentStats.Toggle then
            v.On = not v.On;
            v584 = v.ID;
        end;
    end;

    if not v584 then
        return;
    end;

    script.AttachmentToggle.PlaybackSpeed = math.random(95, 105) / 100;
    Sound:PlayLocalSound(script.AttachmentToggle);
    u5("Fire", "k@\218v4\1\236\153i\187\169v\148\191\230\193\216\130\176g", "\238\225\19\160\239Z\248\1\193\2460\4L\236\172\204\172\24ph", v584);
    u204(v582);
end;

local function u587() -- Line: 2158
    -- upvalues: Codelock (copy), PreferredInputController (copy), Humanoid (copy), u70 (ref), u69 (ref)
    if WheelController:GetAttribute("Open") or (InteractController:GetAttribute("Dialog") or Codelock.Visible) then
        local v586 = PreferredInputController and PreferredInputController:GetAttribute("PreferredInput") == "Gamepad";

        if v586 then
            return;
        end;
    end;

    if not Humanoid.Parent then
        return;
    end;

    if Humanoid.SeatPart then
        Humanoid.Sit = false;
    end;

    if tick() - u70 < 0.25 or u69 then
        return;
    end;

    Humanoid.Jump = true;
end;

local function u590(u588) -- Line: 2167
    if u588.Name == "Reticle" then
        task.spawn(function() -- Line: 2169
            -- upvalues: u588 (copy)
            if not (u588 and u588.Parent) then
                return;
            end;

            local ReticleFront = u588:WaitForChild("ReticleFront", 5);

            if not ReticleFront then
                return;
            end;

            ReticleFront.Enabled = false;
        end);
        local ReticleBack = u588:WaitForChild("ReticleBack", 5);

        if not ReticleBack then
            return;
        end;

        ReticleBack.Enabled = false;
    end;

    if u588.Name ~= "Base" and u588.Name ~= "Laser" then
        return;
    end;

    local u589 = u588:WaitForChild(u588.Name == "Base" and "Light" or "Laser", 5);

    if not u589 then
        return;
    end;

    u589.Enabled = false;
    u589:GetPropertyChangedSignal("Enabled"):Connect(function() -- Line: 2184
        -- upvalues: u589 (copy)
        u589.Enabled = false;
    end);
end;

local function u592(p591) -- Line: 2189
    -- upvalues: u590 (copy)
    if not (p591 and p591.Parent) then
        return;
    end;

    p591.ChildAdded:Connect(u590);

    for _, child in pairs(p591:GetChildren()) do
        u590(child);
    end;
end;

local function u597(p593) -- Line: 2198
    if p593.Name == "Bolt" then
        for _, child in pairs(p593:GetChildren()) do
            if child:IsA("Beam") then
                child.Enabled = false;
            end;
        end;

        p593.ChildAdded:Connect(function(p594) -- Line: 2204
            if not p594:IsA("Beam") then
                return;
            end;

            p594.Enabled = false;
        end);

        return;
    end;

    if p593:IsA("Beam") then
        p593.Enabled = false;

        return;
    end;

    if p593.Name == "LightPart" then
        local function v596(u595) -- Line: 2212
            if not (u595:IsA("ParticleEmitter") or (u595:IsA("Light") or (u595:IsA("Beam") or (u595:IsA("Trail") or (u595:IsA("Fire") or u595:IsA("Smoke")))))) then
                return;
            end;

            u595.Enabled = false;
            u595:GetPropertyChangedSignal("Enabled"):Connect(function() -- Line: 2215
                -- upvalues: u595 (copy)
                u595.Enabled = false;
            end);
        end;

        for _, child in pairs(p593:GetChildren()) do
            v596(child);
        end;

        p593.ChildAdded:Connect(v596);
    end;
end;

local function u600(u598) -- Line: 2226
    -- upvalues: u597 (copy), u592 (copy)
    if not (u598 and (u598.Parent and u598:IsA("Model"))) then
        return;
    end;

    if u598.Name == "HolsterModel" or (u598.Name == "Crossbow" or (u598.Name == "Wooden Bow" or u598.Name == "Lighter")) then
        u598.ChildAdded:Connect(u597);

        for _, child in pairs(u598:GetChildren()) do
            u597(child);
        end;
    end;

    task.defer(function() -- Line: 2234
        -- upvalues: u598 (copy), u592 (ref)
        local Attachments = u598:WaitForChild("Attachments", 5);

        if not Attachments then
            return;
        end;

        Attachments.ChildAdded:Connect(function(p599) -- Line: 2237
            -- upvalues: u592 (ref)
            u592(p599);
        end);

        for _, child in pairs(Attachments:GetChildren()) do
            u592(child);
        end;
    end);
end;

local u601 = nil;
local u602 = {
    {
        Lighting,
        {
            Brightness = 1.4,
            ExposureCompensation = 3.5,
            OutdoorAmbient = Color3.fromRGB(38, 61, 63)
        }
    },
    { "Atmosphere", {
            Density = 0.43,
            Haze = 0.5,
            Glare = 1.5
        } },
    { "Bloom", {
            Enabled = true,
            Intensity = 2,
            Size = 45,
            Threshold = 0.8
        } }
};

local function _(p603) -- Line: 2256
    local v604 = p603[1];

    if typeof(v604) == "Instance" then
        return v604;
    end;

    return Lighting:FindFirstChild(v604);
end;

local function u608() -- Line: 2260
    -- upvalues: u602 (copy)
    for _, v in u602 do
        local v605 = v[1];

        if typeof(v605) ~= "Instance" then
            v605 = Lighting:FindFirstChild(v605);
        end;

        if v605 then
            for i, v2 in v[2] do
                local v606 = v605[i];
                local v607;

                if type(v2) == "number" then
                    v607 = math.abs(v606 - v2) > 0.0001;
                else
                    v607 = v606 ~= v2;
                end;

                if v607 then
                    v605[i] = v2;
                end;
            end;
        end;
    end;
end;

local function u610() -- Line: 2272
    -- upvalues: u602 (copy), SettingsModule (copy)
    for _, v in u602 do
        local v609 = v[1];

        if typeof(v609) ~= "Instance" then
            v609 = Lighting:FindFirstChild(v609);
        end;

        if v609 then
            for i in v[2] do
                local Attribute = v609:GetAttribute(i);

                if Attribute ~= nil then
                    v609[i] = Attribute;
                end;
            end;
        end;
    end;

    local Bloom = Lighting:FindFirstChild("Bloom");

    if Bloom then
        Bloom.Enabled = SettingsModule.GetSetting("Graphics", "Bloom") == true;
    end;
end;

local GuiService = game:GetService("GuiService");
local u611 = nil;

local function u614(p612: userdata) -- Line: 2292
    -- upvalues: GuiService (copy), Main (copy), u611 (ref)
    local ViewportSize = workspace.CurrentCamera.ViewportSize;
    local v613 = -GuiService:GetGuiInset() - Main.AbsolutePosition;
    local Vector3_new_ret2 = Vector3.new(ViewportSize.X, ViewportSize.Y, v613.X + v613.Y * 10000);

    if Vector3_new_ret2 == u611 then
        return;
    end;

    u611 = Vector3_new_ret2;
    p612.Position = UDim2.fromOffset(v613.X, v613.Y);
    p612.Size = UDim2.fromOffset(ViewportSize.X, ViewportSize.Y);
end;

local function u620(u615: userdata, p616: boolean) -- Line: 2304
    -- upvalues: u601 (ref)
    local TweenService = game:GetService("TweenService");
    local v617 = u615:GetAttribute("BaseVolume") or 0.08;

    if not p616 then
        local v618 = TweenService:Create(u615, TweenInfo.new(0.3, Enum.EasingStyle.Quad, Enum.EasingDirection.In), {
            Volume = 0,
            PlaybackSpeed = 0.7
        });
        v618.Completed:Connect(function(p619) -- Line: 2314
            -- upvalues: u601 (ref), u615 (copy)
            if p619 == Enum.PlaybackState.Completed and not u601 then
                u615:Stop();
            end;
        end);
        v618:Play();

        return;
    end;

    u615.Volume = 0;
    u615.PlaybackSpeed = 0.55;

    if not u615.IsPlaying then
        u615:Play();
    end;

    TweenService:Create(u615, TweenInfo.new(0.7, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
        PlaybackSpeed = 1,
        Volume = v617
    }):Play();
end;

local function u626(p621: boolean?) -- Line: 2320
    -- upvalues: u601 (ref), Main (copy), Items (copy), u5 (copy), u620 (copy), u611 (ref), u614 (copy), u608 (copy), u610 (copy), GuiService (copy)
    local v622 = p621 == true;

    if v622 and not Player:GetAttribute("Armor_NVG") then
        u601 = false;
        script:SetAttribute("NVGOn", false);

        return;
    end;

    if v622 == u601 then
        return;
    end;

    local NVGFilmGrain = Main:FindFirstChild("NVGFilmGrain");

    if not NVGFilmGrain then
        return;
    end;

    u601 = v622;
    script:SetAttribute("NVGOn", u601);

    for i, v in Items do
        if type(v) == "table" and v.Attribute == "NVG" then
            u5("Fire", "k@\218v4\1\236\153i\187\169v\148\191\230\193\216\130\176g", "\238\225\19\160\239Z\248\1\193\2460\4L\236\172\204\172\24ph", i, u601);
            break;
        end;
    end;

    Main.NVGVignette.Visible = u601;
    NVGFilmGrain.Visible = u601;
    local NVGWhine = Main:FindFirstChild("NVGWhine");

    if NVGWhine and NVGWhine:IsA("Sound") then
        u620(NVGWhine, u601);
    end;

    local v623 = u601 and Main:FindFirstChild("NVGOn");

    if v623 and v623:IsA("Sound") then
        v623:Play();
    end;

    local NVGStencil = Main:FindFirstChild("NVGStencil");

    if NVGStencil then
        u611 = nil;

        if u601 then
            u614(NVGStencil);
        end;

        NVGStencil.Visible = u601;
    end;

    Lighting.NVG.Enabled = u601;

    if not u601 then
        u610();
        pcall(Run.UnbindFromRenderStep, Run, "NVG");

        return;
    end;

    u608();
    local u624 = 0;
    Run:BindToRenderStep("NVG", Enum.RenderPriority.Last.Value + 1, function() -- Line: 2362
        -- upvalues: u608 (ref), u624 (ref), NVGFilmGrain (copy), u610 (ref), GuiService (ref), Main (ref), NVGStencil (copy), u614 (ref)
        local os_clock_ret = os.clock();
        u608();

        if os_clock_ret - u624 < 0.020833333333333332 then
            return;
        end;

        u624 = os_clock_ret;

        if not NVGFilmGrain.Parent then
            u610();
            Run:UnbindFromRenderStep("NVG");

            return;
        end;

        local Offset = NVGFilmGrain.TileSize.X.Offset;
        local v625 = -GuiService:GetGuiInset() - Main.AbsolutePosition;
        NVGFilmGrain.Position = UDim2.fromOffset(v625.X - math.random(0, Offset - 1), v625.Y - math.random(0, Offset - 1));

        if NVGStencil and NVGStencil.Parent then
            u614(NVGStencil);
        end;
    end);
end;

InputService.InputBegan:Connect(function(p627, p628) -- Line: 2390
    -- upvalues: SettingsModule (copy), PreferredInputController (copy), Codelock (copy), GiveBed (copy), RenameBed (copy), u506 (ref), u191 (ref), u575 (copy), u585 (copy), u580 (copy), u587 (copy), u626 (copy), u601 (ref), Items (copy), ToolInfo (copy), CFrame_new_ret2 (ref), CFrame_new_ret (ref)
    if SettingsModule.MainMenuOpen() then
        return;
    end;

    local UserInputType = p627.UserInputType;

    if InputService:GetFocusedTextBox() then
        return;
    end;

    if WheelController:GetAttribute("Open") or TeamNavigationController:GetAttribute("MapOpen") then
        local v629 = PreferredInputController and PreferredInputController:GetAttribute("PreferredInput") == "Gamepad";

        if v629 then
            return;
        end;
    end;

    if UserInputType == Enum.UserInputType.MouseButton1 and not (p628 or (Codelock.Visible or (GiveBed.Visible or RenameBed.Visible))) then
        u506();

        return;
    end;

    if UserInputType == Enum.UserInputType.MouseButton2 and (SettingsModule.GetSetting("Controls", "Aim Down Sight") == "MB2" and not p628) then
        u191();

        return;
    end;

    if UserInputType == Enum.UserInputType.Keyboard or UserInputType == Enum.UserInputType.Gamepad1 then
        local KeyCode = p627.KeyCode;
        local Attribute = script:GetAttribute("DebugEnableVMMovement");

        if not (KeyCode.Name ~= SettingsModule.GetSetting("Controls", "Reload") and KeyCode.Name ~= SettingsModule.GetSetting("Gamepad", "Interact/Reload") or p628) then
            u575();

            return;
        end;

        if KeyCode.Name == SettingsModule.GetSetting("Controls", "Use Attachment") then
            if not p628 then
                u585();

                return;
            end;
        elseif KeyCode.Name == SettingsModule.GetSetting("Gamepad", "Use Attachment") then
            local v630 = PreferredInputController and PreferredInputController:GetAttribute("PreferredInput") == "Gamepad";

            if not v630 then
                if not p628 then
                    u585();

                    return;
                end;
            end;
        end;

        if not (KeyCode.Name ~= SettingsModule.GetSetting("Controls", "Inspect") and KeyCode.Name ~= SettingsModule.GetSetting("Gamepad", "Inspect") or (p628 or UserInputType == Enum.UserInputType.Gamepad1 and InventoryController:GetAttribute("Open"))) then
            u580();

            return;
        end;

        if not (KeyCode.Name ~= SettingsModule.GetSetting("Controls", "Aim Down Sight") and KeyCode.Name ~= SettingsModule.GetSetting("Gamepad", "Aim Down Sight") or p628) then
            u191();

            return;
        end;

        if not (KeyCode.Name ~= SettingsModule.GetSetting("Controls", "Jump") and KeyCode.Name ~= SettingsModule.GetSetting("Gamepad", "Jump") or p628) then
            if UserInputType == Enum.UserInputType.Gamepad1 then
                script.MobileJump:Fire(true);

                return;
            end;

            u587();

            return;
        end;

        if not (KeyCode.Name ~= SettingsModule.GetSetting("Controls", "Use Armor Mod") and KeyCode.Name ~= SettingsModule.GetSetting("Gamepad", "Use Armor Mod") or (p628 or UserInputType == Enum.UserInputType.Gamepad1 and InventoryController:GetAttribute("Open"))) then
            u626(not u601);

            return;
        end;

        if KeyCode.Name == SettingsModule.GetSetting("Gamepad", "Fire") and not (p628 or TeamNavigationController:GetAttribute("MapOpen")) then
            u506();

            return;
        end;

        if KeyCode.Name == SettingsModule.GetSetting("Gamepad", "Aim Down Sight") and not (p628 or TeamNavigationController:GetAttribute("MapOpen")) then
            u191();

            return;
        end;

        if (KeyCode == Enum.KeyCode.J or (KeyCode == Enum.KeyCode.U or (KeyCode == Enum.KeyCode.K or (KeyCode == Enum.KeyCode.I or (KeyCode == Enum.KeyCode.L or KeyCode == Enum.KeyCode.O))))) and Attribute then
            local v631 = InventoryController.Fetch:Invoke("Toolbar");
            local v632;

            if v631 then
                v632 = v631[script:GetAttribute("Equipped")];

                if v632 == nil then
                    v632 = false;
                elseif v632 == 0 then
                    v632 = false;
                end;
            else
                v632 = nil;
            end;

            if not v632 then
                return;
            end;

            local v633 = ToolInfo[Items[v632.ID].Name];

            if v633 and (v633.Offsets and v633.Offsets.Local) then
                local Attribute2 = script:GetAttribute("DebugVMMovementAmount");
                local v634 = {
                    J = { CFrame.new(-Attribute2, 0, 0), CFrame.Angles(0, Attribute2, 0) },
                    U = { CFrame.new(Attribute2, 0, 0), CFrame.Angles(0, -Attribute2, 0) },
                    K = { CFrame.new(0, -Attribute2, 0), CFrame.Angles(Attribute2, 0, 0) },
                    I = { CFrame.new(0, Attribute2, 0), CFrame.Angles(-Attribute2, 0, 0) },
                    L = { CFrame.new(0, 0, -Attribute2), CFrame.Angles(0, 0, Attribute2) },
                    O = { CFrame.new(0, 0, Attribute2), CFrame.Angles(0, 0, -Attribute2) }
                };
                local v635 = script:GetAttribute("DebugVMRotating") and 2 or 1;

                if v634[KeyCode.Name] then
                    CFrame_new_ret2 = CFrame_new_ret2 * v634[KeyCode.Name][v635];
                    task.wait(0.25);

                    while InputService:IsKeyDown(KeyCode) do
                        CFrame_new_ret2 = CFrame_new_ret2 * v634[KeyCode.Name][v635];
                        task.wait();
                    end;
                end;
            end;
        elseif KeyCode == Enum.KeyCode.P and Attribute then
            local v636 = InventoryController.Fetch:Invoke("Toolbar");
            local v637;

            if v636 then
                v637 = v636[script:GetAttribute("Equipped")];

                if v637 == nil then
                    v637 = false;
                elseif v637 == 0 then
                    v637 = false;
                end;
            else
                v637 = nil;
            end;

            if not v637 then
                return;
            end;

            local v638 = ToolInfo[Items[v637.ID].Name];

            if v638 and (v638.Offsets and v638.Offsets.Local) then
                local Attribute2 = script:GetAttribute("DebugPrintRoundedDecimalPoints");
                local v639 = {};

                for i, v in pairs({ (CFrame_new_ret * CFrame_new_ret2):GetComponents() }) do
                    v639[i] = math.ceil(v * 10 ^ Attribute2) / 10 ^ Attribute2;
                end;

                print("CFrame.new(" .. table.concat(v639, ", ") .. ");");
            end;
        elseif not (KeyCode ~= Enum.KeyCode.H or not (Attribute or Run:IsStudio()) or p628) then
            Player.CameraMode = Enum.CameraMode.Classic;
            Player.CameraMaxZoomDistance = 10;
        end;
    end;
end);
InputService.InputEnded:Connect(function(p640, p641) -- Line: 2476
    -- upvalues: u507 (ref), SettingsModule (copy), u192 (ref), u104 (ref), PreferredInputController (copy), u585 (copy)
    local UserInputType = p640.UserInputType;

    if UserInputType == Enum.UserInputType.MouseButton1 then
        u507();

        return;
    end;

    if UserInputType == Enum.UserInputType.MouseButton2 and SettingsModule.GetSetting("Controls", "Aim Down Sight") == "MB2" then
        u192();

        return;
    end;

    if UserInputType == Enum.UserInputType.Keyboard or UserInputType == Enum.UserInputType.Gamepad1 then
        local Name = p640.KeyCode.Name;

        if Name == SettingsModule.GetSetting("Controls", "Aim Down Sight") or Name == SettingsModule.GetSetting("Gamepad", "Aim Down Sight") then
            u192();

            return;
        end;

        if Name == SettingsModule.GetSetting("Controls", "Reload") or Name == SettingsModule.GetSetting("Gamepad", "Interact/Reload") then
            u104 = false;
            WheelController.Close:Invoke("Reload");

            return;
        end;

        if Name == SettingsModule.GetSetting("Gamepad", "Fire") then
            u507();

            return;
        end;

        if UserInputType == Enum.UserInputType.Gamepad1 and Name == SettingsModule.GetSetting("Gamepad", "Jump") then
            script.MobileJump:Fire(false);

            return;
        end;

        local v642 = PreferredInputController and PreferredInputController:GetAttribute("PreferredInput") == "Gamepad";

        if v642 and (Name == SettingsModule.GetSetting("Gamepad", "Use Attachment") and not SettingsModule.MainMenuOpen()) then
            u585();
        end;
    end;
end);
script:WaitForChild("MobileUse").Event:Connect(function(p643) -- Line: 2499
    -- upvalues: SettingsModule (copy), Codelock (copy), GiveBed (copy), RenameBed (copy), u191 (ref), u48 (ref), u506 (ref), u507 (ref), u192 (ref), Items (copy), ToolInfo (copy), u43 (ref), u33 (ref), u49 (ref)
    if SettingsModule.MainMenuOpen() then
        return;
    end;

    if TeamNavigationController:GetAttribute("MapOpen") then
        return;
    end;

    if Codelock.Visible or (GiveBed.Visible or RenameBed.Visible) then
        return;
    end;

    if script:GetAttribute("IsBow") then
        if p643 then
            u191();

            return;
        end;

        if u48 == "Holding" or u48 == "NoneJump" then
            task.spawn(u506);
            u507();
        end;

        u192();

        return;
    end;

    if script:GetAttribute("EquippedType") ~= "Gun" or SettingsModule.GetSetting("Mobile", "Aim When Firing") == false then
        if p643 then
            u506();

            return;
        end;

        u507();

        return;
    end;

    if p643 and (script:GetAttribute("LocalAmmo") or 0) <= 0 then
        local l_mobileAimFire = mobileAimFire;
        l_mobileAimFire.Hold = l_mobileAimFire.Hold + 1;
        mobileAimFire.Empty = true;
        u506();

        return;
    end;

    if not p643 and mobileAimFire.Empty then
        mobileAimFire.Empty = false;
        u507();

        return;
    end;

    local v644 = InventoryController.Fetch:Invoke("Toolbar");
    local v645;

    if v644 then
        v645 = v644[script:GetAttribute("Equipped")];

        if v645 == nil then
            v645 = false;
        elseif v645 == 0 then
            v645 = false;
        end;
    else
        v645 = nil;
    end;

    if v645 then
        v645 = Items[v645.ID];
    end;

    if v645 then
        v645 = ToolInfo[v645.Name];
    end;

    if v645 then
        v645 = v645.Weapon;
    end;

    local v646;

    if type(v645) == "table" and v645.FireOnRelease == true then
        v646 = true;
    elseif type(u43) == "table" then
        v646 = u43.Scope ~= nil;
    else
        v646 = false;
    end;

    if not p643 then
        if not (v646 or mobileAimFire.Firing) then
            mobileAimFire.Tap = true;

            return;
        end;

        local l_mobileAimFire = mobileAimFire;
        l_mobileAimFire.Hold = l_mobileAimFire.Hold + 1;

        if v646 and u49 then
            task.spawn(u506);
        end;

        u507();

        if mobileAimFire.Raised then
            mobileAimFire.Raised = false;
            u192();
        end;

        return;
    end;

    local l_mobileAimFire = mobileAimFire;
    l_mobileAimFire.Hold = l_mobileAimFire.Hold + 1;
    mobileAimFire.Tap = false;
    mobileAimFire.Firing = false;
    local mobileAimFire_Hold = mobileAimFire.Hold;

    if u33 == false then
        mobileAimFire.Raised = true;
        task.spawn(u191);
    end;

    if v646 then
        return;
    end;

    task.spawn(function() -- Line: 2553
        -- upvalues: mobileAimFire_Hold (copy), u49 (ref), u506 (ref), u507 (ref), u192 (ref)
        local os_clock_ret = os.clock();

        while mobileAimFire.Hold == mobileAimFire_Hold and (not u49 and os.clock() - os_clock_ret < 0.4) do
            Run.Heartbeat:Wait();
        end;

        if mobileAimFire.Hold ~= mobileAimFire_Hold then
            return;
        end;

        mobileAimFire.Firing = true;
        u506();

        if mobileAimFire.Tap then
            mobileAimFire.Tap = false;
            u507();

            if mobileAimFire.Raised then
                mobileAimFire.Raised = false;
                u192();
            end;
        end;
    end);
end);
script:WaitForChild("MobileADS").Event:Connect(function(p647) -- Line: 2600
    -- upvalues: SettingsModule (copy), Codelock (copy), u192 (ref), u191 (ref)
    if not p647 then
        return;
    end;

    if SettingsModule.MainMenuOpen() then
        return;
    end;

    if Codelock.Visible or InventoryController:GetAttribute("Open") then
        return;
    end;

    if mobileADSToggled then
        mobileADSToggled = false;
        u192();

        return;
    end;

    mobileADSToggled = true;
    u191();
end);
script:WaitForChild("MobileReload").Event:Connect(function(p648) -- Line: 2616
    -- upvalues: SettingsModule (copy), Codelock (copy), u575 (copy), u104 (ref)
    if SettingsModule.MainMenuOpen() then
        return;
    end;

    if Codelock.Visible or InventoryController:GetAttribute("Open") then
        return;
    end;

    if p648 then
        u575();

        return;
    end;

    if not WheelController:GetAttribute("Open") then
        u104 = false;
        WheelController.Close:Invoke("Reload");
    end;
end);
script:WaitForChild("MobileJump").Event:Connect(function(p649) -- Line: 2632
    -- upvalues: SettingsModule (copy), Codelock (copy), GiveBed (copy), RenameBed (copy), u587 (copy), Humanoid (copy)
    if not p649 then
        script:SetAttribute("MobileJumpHold", 0);

        return;
    end;

    if SettingsModule.MainMenuOpen() then
        return;
    end;

    if TeamNavigationController:GetAttribute("MapOpen") then
        return;
    end;

    if Codelock.Visible or (GiveBed.Visible or RenameBed.Visible) then
        return;
    end;

    u587();
    local u650 = (script:GetAttribute("MobileJumpHold") or 0) + 1;
    script:SetAttribute("MobileJumpHold", u650);
    task.spawn(function() -- Line: 2643
        -- upvalues: u650 (copy), Humanoid (ref), SettingsModule (ref), Codelock (ref), u587 (ref)
        local v651 = nil;

        while script:GetAttribute("MobileJumpHold") == u650 and Humanoid.Parent do
            Run.Heartbeat:Wait();

            if not (SettingsModule.MainMenuOpen() or (TeamNavigationController:GetAttribute("MapOpen") or (Codelock.Visible or InventoryController:GetAttribute("Open")))) then
                if Humanoid.FloorMaterial == Enum.Material.Air then
                    v651 = nil;
                else
                    v651 = v651 or os.clock();

                    if os.clock() - v651 >= 0.25 then
                        u587();
                    end;
                end;
            end;
        end;
    end);
end);
local BindableEvent = Instance.new("BindableEvent");
BindableEvent.Name = "MobileThrow";
BindableEvent.Event:Connect(function(p652) -- Line: 2668
    -- upvalues: SettingsModule (copy), Codelock (copy), u33 (ref), u191 (ref), u47 (ref), u506 (ref), u507 (ref), u192 (ref)
    if SettingsModule.MainMenuOpen() then
        return;
    end;

    if Codelock.Visible or InventoryController:GetAttribute("Open") then
        return;
    end;

    if p652 then
        if u33 == false then
            task.spawn(u191);
        end;

        return;
    end;

    if u47 == "Holding" then
        task.spawn(u506);
        u507();
    end;

    u192();
end);
BindableEvent.Parent = script;
script:WaitForChild("MobileInspect").Event:Connect(function(p653) -- Line: 2686
    -- upvalues: SettingsModule (copy), Codelock (copy), u580 (copy)
    if not p653 then
        return;
    end;

    if SettingsModule.MainMenuOpen() then
        return;
    end;

    if Codelock.Visible or InventoryController:GetAttribute("Open") then
        return;
    end;

    u580();
end);
PreferredInputController:GetAttributeChangedSignal("PreferredInput"):Connect(function() -- Line: 2694
    -- upvalues: u11 (ref), u73 (ref)
    if isCrosshairAlwaysOn() and (u11 and u11.Parent) then
        u73 = 0.3;
    end;
end);
InputService.InputChanged:Connect(function(p654) -- Line: 2699
    -- upvalues: u54 (ref), u55 (ref), u34 (ref), SettingsModule (copy), PreferredInputController (copy)
    local UserInputType = p654.UserInputType;

    if UserInputType == Enum.UserInputType.MouseWheel then
        if script:GetAttribute("ScopeZoomWheel") and (scopeState.Min and not InputService:GetFocusedTextBox()) then
            local v655 = scopeState.Target or scopeState.Max;
            scopeState.Target = math.clamp(v655 * 2 ^ ((p654.Position.Z > 0 and 1 or -1) / 3), scopeState.Min, scopeState.Max);

            if math.abs(scopeState.Target - v655) > 0.01 then
                script.ScopeZoom.PlaybackSpeed = (v655 < scopeState.Target and 1.18 or 0.98) + math.random(-3, 3) / 100;
                Sound:PlayLocalSound(script.ScopeZoom);
            end;
        end;
    else
        if UserInputType == Enum.UserInputType.MouseMovement then
            local math_max_ret = math.max(p654.Delta.x * 1.5, -150);
            u54 = math.min(math_max_ret, 150);
            local math_max_ret2 = math.max(p654.Delta.y * 1.5, -150);
            u55 = math.min(math_max_ret2, 150);
            u34 = tick();

            return;
        end;

        if UserInputType == Enum.UserInputType.Gamepad1 and p654.KeyCode == Enum.KeyCode.Thumbstick2 then
            if not InventoryController:GetAttribute("Open") then
                local Setting = SettingsModule.GetSetting("Gamepad", "Mouse Sensitivity");

                if script:GetAttribute("Aiming") then
                    Setting = SettingsModule.GetSetting("Gamepad", "Aiming Sensitivty");
                end;

                local v656 = PreferredInputController:GetAttribute("JoystickDeadzone") or 0.225;
                local v657 = p654.Position.Y < v656 and p654.Position.Y > -v656 and 0 or p654.Position.Y;
                local math_max_ret = math.max((p654.Position.X < v656 and p654.Position.X > -v656 and 0 or p654.Position.X) * 50 * Setting, -150);
                u54 = math.min(math_max_ret, 150);
                local math_max_ret2 = math.max(v657 * 50 * Setting, -150);
                u55 = math.min(math_max_ret2, 150);
                u34 = tick();
            end;
        elseif UserInputType == Enum.UserInputType.Touch then
            if CameraInputModule.getPanTouch() ~= p654 then
                return;
            end;

            if InventoryController:GetAttribute("Open") then
                return;
            end;

            local math_max_ret = math.max(p654.Delta.X * 1.5, -150);
            u54 = math.min(math_max_ret, 150);
            local math_max_ret2 = math.max(p654.Delta.Y * 1.5, -150);
            u55 = math.min(math_max_ret2, 150);
            u34 = tick();
        end;
    end;
end);
Humanoid.StateChanged:Connect(function(p658, p659) -- Line: 2757
    -- upvalues: u65 (ref), script_Parent (copy), Humanoid (copy), u69 (ref), NumberUtil (copy), u70 (ref), u133 (copy)
    local v660 = p659 == Enum.HumanoidStateType.Landed;

    if p659 == Enum.HumanoidStateType.Jumping then
        u65 = 2;

        if not (script_Parent and (script_Parent.Parent and (Humanoid and Humanoid.Health > 0))) then
            return;
        end;

        local PrimaryPart = script_Parent.PrimaryPart;

        if not PrimaryPart then
            return;
        end;

        local Velocity = PrimaryPart.Velocity;
        local MoveDirection = Humanoid.MoveDirection;
        local Magnitude = Vector3.new(Velocity.X, 0, Velocity.Z).Magnitude;
        local v661 = Humanoid.WalkSpeed / 3 <= Magnitude and Vector3.new(MoveDirection.X, 0, MoveDirection.Z) or Vector3.new();

        if u69 and u69.Parent then
            u69:Destroy();
        end;

        u69 = Instance.new("BodyVelocity");
        u69.MaxForce = Vector3.new(20000, 0, 20000);
        u69.Velocity = v661 * math.clamp(Magnitude, 6, 18);
        local v662 = u69.Velocity.Magnitude <= 0.01;
        u69.Name = "JumpForce";
        u69.Parent = PrimaryPart;
        local os_clock_ret = os.clock();
        local v663 = 1;

        while v663 >= 0 do
            local v664 = Run.Heartbeat:Wait();

            if not (u69 and u69.Parent) then
                break;
            end;

            if os.clock() - os_clock_ret >= (v662 and 0.1 or 0.15) then
                local v665 = NumberUtil:Lerp(v663, 0, v664 * 1.15);
                v663 = v665 <= 0.01 and 0 or v665;
                u69.MaxForce = u69.MaxForce:Lerp(Vector3.new(), v663);
            end;
        end;
    else
        if v660 or p659 == Enum.HumanoidStateType.Running then
            u65 = 0;

            if u69 and u69.Parent then
                u70 = tick();
                u69:Destroy();
            end;

            u69 = nil;

            if v660 == false or StateController:GetAttribute("IsCrouch") then
                return;
            end;

            u133.Target = u133.Target + Vector3.new(0, -1, 0);

            return;
        end;

        if p659 == Enum.HumanoidStateType.Freefall or p658 == Enum.HumanoidStateType.Freefall then
            u65 = 1;
        end;
    end;
end);
Humanoid.Died:Connect(function() -- Line: 2805
    -- upvalues: u121 (ref), u194 (copy)
    u121:Disconnect();
    u194();
end);
Humanoid:GetAttributeChangedSignal("Downed"):Connect(u194);
script_Parent.ChildAdded:Connect(function(p666) -- Line: 2812
    -- upvalues: u600 (copy)
    task.wait();
    u600(p666);
end);

for _, child in pairs(script_Parent:GetChildren()) do
    task.defer(u600, child);
end;

Player:GetAttributeChangedSignal("ArmorSleeves"):Connect(v215);
Player:GetAttributeChangedSignal("Armor_NVG"):Connect(function() -- Line: 2822
    -- upvalues: u626 (copy)
    if not Player:GetAttribute("Armor_NVG") then
        u626(false);
    end;
end);
u626(false);
u5("Setup", "k@\218v4\1\236\153i\187\169v\148\191\230\193\216\130\176g", "\147?%\162K\200\129\236e\1-\228\211\151\188\184\168\148\29D", function(p667, ...) -- Line: 2830
    -- upvalues: u265 (copy)
    local v668 = { ... };

    if p667 ~= "HitMarker" then
        return;
    end;

    if v668[2] then
        local os_clock_ret = os.clock();

        if os_clock_ret - npcMarker.ConfirmAt < 0.05 then
            return;
        end;

        npcMarker.ConfirmAt = os_clock_ret;

        if npcMarker.Count > 0 and os_clock_ret - npcMarker.At < 1 then
            local l_npcMarker = npcMarker;
            l_npcMarker.Count = l_npcMarker.Count - 1;

            return;
        end;
    end;

    u265(v668[1]);
end);
u5("Setup", "k@\218v4\1\236\153i\187\169v\148\191\230\193\216\130\176g", "\1887\1g\18\228\158\151\249B`\176\1ti\186\206\201S\r", function(p669: boolean) -- Line: 2847
    -- upvalues: u106 (ref), u105 (ref)
    u106 = u106 + 1;

    if not p669 then
        return;
    end;

    u105 = false;
end);
EquipVM.Event:Connect(function(...) -- Line: 2855
    -- upvalues: u242 (copy), u194 (copy)
    local v670 = ({ ... })[1];

    if v670 and v670 > 0 then
        u242(...);

        return;
    end;

    u194();
end);
UpdateVM.Event:Connect(u204);
script:WaitForChild("MobileAttachment").Event:Connect(function(p671) -- Line: 2870
    -- upvalues: u585 (copy)
    if not p671 then
        return;
    end;

    u585();
end);
script:WaitForChild("MobileNVG").Event:Connect(function(p672) -- Line: 2876
    -- upvalues: SettingsModule (copy), u626 (copy), u601 (ref)
    if not p672 then
        return;
    end;

    if SettingsModule.MainMenuOpen() then
        return;
    end;

    u626(not u601);
end);
PlayVMAnimation.Event:Connect(u182);
Mouse.TargetFilter = VFX_PARTS;
ReadGraphicsSettings();
pcall(function() -- Line: 2889
    Run:UnbindFromRenderStep("ViewmodelController");
    Run:UnbindFromRenderStep("HumCamOffset");
end);
u121 = Run.Heartbeat:Connect(function(p673) -- Line: 2894
    -- upvalues: ChatController (copy), PreferredInputController (copy), u123 (ref), u57 (ref), NumberUtil (copy), u74 (ref), HitMarker (copy), u72 (ref), u71 (ref), Items (copy), ToolInfo (copy), Humanoid (copy), Codelock (copy), SettingsModule (copy), u62 (ref), u58 (ref), u61 (ref), u133 (copy), u134 (ref), u135 (copy), u136 (ref), u127 (copy), u128 (ref), u129 (copy), Vector3_new_ret (ref), CFrame_new_ret12 (ref), u130 (ref), u132 (ref), u131 (ref), CFrame_new_ret13 (ref), u101 (copy), u124 (ref), u214 (copy), u11 (ref), u13 (ref), u73 (ref), Crosshair (copy), u97 (ref), u92 (ref), u172 (copy), u48 (ref), CFrame_new_ret3 (ref), u107 (ref), u43 (ref), u27 (ref), u29 (ref), u28 (ref), u30 (ref), u25 (ref), u26 (ref), u34 (ref), u54 (ref), u55 (ref), u125 (copy), u52 (ref), u53 (ref), u56 (ref), u41 (ref), u42 (ref), u36 (ref), u40 (ref), u37 (ref), u45 (ref), u19 (ref), CFrame_new_ret4 (ref), u47 (ref), u182 (copy), u188 (copy), u24 (copy), u51 (ref), u575 (copy), WeldModule (copy), u14 (ref), u67 (ref), u20 (ref), u38 (ref), u39 (ref), u65 (ref), u66 (ref), u60 (ref), u59 (ref), u93 (ref), u94 (ref), u95 (ref), u96 (ref), u126 (copy), u99 (ref), u100 (ref), u102 (ref), CFrame_new_ret7 (ref), CFrame_new_ret6 (ref), u105 (ref), u108 (ref), u98 (ref), Scope (copy), Size (copy), u246 (copy), Toolbar (copy), Stats (copy), GamepadControls (copy), CFrame_new_ret (ref), u122 (ref), u31 (ref), u10 (ref), script_Parent (copy), SoundModule (copy), u17 (ref), CFrame_new_ret8 (ref), CFrame_new_ret2 (ref), u64 (ref), u103 (ref), u68 (ref), CFrame_new_ret9 (ref), CFrame_new_ret10 (ref), u63 (ref), CFrame_new_ret11 (ref)
    local v674 = script:GetAttribute("DebugDisableScriptAnims") or (WheelController:GetAttribute("Open") or InventoryController:GetAttribute("Open") or ChatController:GetAttribute("Typing")) and PreferredInputController and PreferredInputController:GetAttribute("PreferredInput") == "Gamepad";
    local Attribute = script:GetAttribute("Aiming");
    local Attribute2 = script:GetAttribute("Using");

    if Attribute2 and (u123 and coroutine.status(u123) == "dead") then
        script:SetAttribute("Using", false);
        Attribute2 = false;
    end;

    local Attribute3 = StateController:GetAttribute("Direction");
    local Attribute4 = StateController:GetAttribute("IsSprint");
    local Attribute5 = StateController:GetAttribute("IsCrouch");
    local Attribute6 = script:GetAttribute("DebugFrameworkSpeed");
    local Attribute7 = CameraController:GetAttribute("UI");
    local Attribute8 = script:GetAttribute("CanUse");
    local v675 = p673 * Attribute6;
    local v676 = v675 / 0.016666666666666666;
    local math_clamp_ret = math.clamp(0.016666666666666666 / v675, 0.001, 100);

    if u57 then
        u57 = math.abs(u57 - math_clamp_ret) <= 0.001 and math_clamp_ret and math_clamp_ret or NumberUtil:Lerp(u57, math_clamp_ret, (math.clamp(0.25 * v676, 0, 1)));
    else
        u57 = math_clamp_ret;
    end;

    local v677;

    if u74 < 1 then
        v677 = Attribute7;
    else
        v677 = false;
    end;

    if v677 then
        u74 = math.min(u74 + v675 * 5, 1);
        local v678 = u74 < 0.1 and u74 * -8 + 1 or (u74 <= 0.75 and 0.2 or (u74 * 4 - 3) * 0.8 + 0.2);

        for _, child in pairs(HitMarker:GetChildren()) do
            if child:IsA("GuiObject") then
                child.BackgroundTransparency = 1 - (1 - v678) * (1 - vmGraphics.HitMarkerTrans);
            end;
        end;

        local v679 = (u74 - 1) ^ 3 * -15 + 8;
        HitMarker.Up.Position = UDim2.new(0, 0, 0, -v679);
        HitMarker.Left.Position = UDim2.new(0, -v679, 0, 0);
        HitMarker.Down.Position = UDim2.new(0, 0, 0, v679 + 2);
        HitMarker.Right.Position = UDim2.new(0, v679 + 2, 0, 0);
    end;

    if v677 then
        v677 = vmGraphics.HitMarker;
    end;

    HitMarker.Visible = v677;
    local v680 = Attribute4 and 5 or 0;
    u72 = math.abs(u72 - v680) <= 0.01 and v680 and v680 or NumberUtil:Lerp(u72, v680, (math.clamp(0.15 * v676, 0, 1)));
    Camera.FieldOfView = u71 + u72;
    local v681 = InventoryController.Fetch:Invoke("Toolbar");
    local v682;

    if v681 then
        v682 = v681[script:GetAttribute("Equipped")];

        if v682 == nil then
            v682 = false;
        elseif v682 == 0 then
            v682 = false;
        end;
    else
        v682 = nil;
    end;

    local v683;

    if v682 then
        v683 = Items[v682.ID];
    else
        v683 = v682;
    end;

    local v684;

    if v683 then
        v684 = ToolInfo[v683.Name];
    else
        v684 = v683;
    end;

    local v685;

    if v684 then
        v685 = v684.Weapon;
    else
        v685 = v684;
    end;

    local v686 = v685 and (v685.VMMovementMults or {}) or {};
    local v687 = Humanoid.WalkSpeed / 10;
    local v688 = Attribute3 == "" and 0 or math.max(v687, 0.5);
    local v689 = PreferredInputController and PreferredInputController:GetAttribute("PreferredInput") == "Gamepad";
    local v690 = v689 and (InventoryController:GetAttribute("Open") or (Codelock.Visible or (SettingsModule.MainMenuOpen() or ChatController:GetAttribute("Typing")))) and 0 or v688;
    u62 = math.abs(v690 - u62) <= 0.01 and v690 and v690 or NumberUtil:Lerp(u62, v690, (math.clamp(0.15 * v676, 0, 1)));
    u58 = math.abs(u58 - v687) <= 0.01 and v687 and v687 or NumberUtil:Lerp(u58, v687, (math.clamp(0.12 * v676, 0, 1)));
    u61 = u61 + v675 * 6.5 * v687;
    local v691 = v686.Bobbing or 1;
    local v692 = (math.sin(u61) * 0.05 + math.sin(u61 * 1.6) * 0.007) * u62;
    local v693 = (math.cos(u61 * 2) * 0.0225 + math.cos(u61 * 2.2) * 0.007) * 0.9 * u62;
    local Target = u133.Target;

    if Target ~= Vector3.new() then
        u133.Target = Target.X ^ 2 + Target.Y ^ 2 + Target.Z ^ 2 <= 0.01 and Vector3.new() or Target:Lerp(Vector3.new(), (math.clamp(0.2 * v676, 0, 1)));
    end;

    u134 = u133.Position;
    local Target2 = u135.Target;

    if Target2 ~= Vector3.new() then
        u135.Target = Target2.X ^ 2 + Target2.Y ^ 2 + Target2.Z ^ 2 <= 0.01 and Vector3.new() or Target2:Lerp(Vector3.new(), (math.clamp(0.3 * v676, 0, 1)));
    end;

    u136 = u135.Position;
    u127.Target = (Attribute3 == "" or WaterController:GetAttribute("IsSwim")) and Vector3.new() or Vector3.new(v692, v693 * 1.5, 0) * -2;
    u128 = u127.Position;
    u129.Target = Vector3_new_ret * v676;
    local Position = u129.Position;
    CFrame_new_ret12 = CFrame.Angles(Position.Y, Position.X, Position.Z);
    u130 = u129.Target == Vector3.new() and (u130 + v675 or 0) or 0;

    if u132 <= u130 then
        local math_clamp_ret2 = math.clamp(u131 + 0.1 * v676, 0, 1);
        CFrame_new_ret12 = CFrame_new_ret13:Lerp(CFrame.new(), 1 - (math_clamp_ret2 - u131)):inverse();
        u131 = math_clamp_ret2;
    else
        local v694, v695, v696 = CFrame_new_ret12:ToEulerAnglesXYZ();
        CFrame_new_ret12 = CFrame.Angles(v694, v695, v696);
    end;

    CFrame_new_ret13 = CFrame_new_ret13 * CFrame_new_ret12;

    if u101.Code then
        u101.X = math.min(u101.X + u101.Increment * v676, 90);
        local PrevPos = u101.PrevPos;
        local NewPos = u101.NewPos;
        local math_rad_ret = math.rad(u101.X);
        u101.Pos = PrevPos:Lerp(NewPos, (math.sin(math_rad_ret)));
        local PrevRot = u101.PrevRot;
        local NewRot = u101.NewRot;
        local math_rad_ret2 = math.rad(u101.X);
        u101.Rot = PrevRot:Lerp(NewRot, (math.sin(math_rad_ret2)));

        if u101.X >= 90 then
            u101.Code = nil;
        end;
    end;

    if u124 then
        u124 = false;
        u214();
    end;

    local v697;

    if Humanoid.SeatPart == nil then
        v697 = false;
    else
        v697 = Humanoid.SeatPart.Name == "VehicleSeat";
    end;

    if not (v682 and (u11 and (u11.Parent == VM_PARTS and (type(v684) == "table" and u13)))) then
        u71 = SettingsModule.GetSetting("General", "Field Of View");

        if isCrosshairAlwaysOn() then
            u73 = NumberUtil:Lerp(u73, 0.3, (math.clamp(0.4 * v676, 0, 1)));
            local v698;

            if u73 < 1 then
                v698 = SettingsModule.GetSetting("Graphics", "Toggle Crosshair") == true;
            else
                v698 = false;
            end;

            Crosshair.Visible = v698;

            if Crosshair.Visible then
                for _, child in pairs(Crosshair:GetChildren()) do
                    if child:IsA("GuiObject") then
                        child.BackgroundTransparency = 1 - (1 - u73) * (1 - vmGraphics.CrosshairTrans);
                    end;
                end;

                u97 = ((vmGraphics.Static or Attribute3 == "") and 0 or 6) * vmGraphics.MovePenalty;
                local v699 = vmGraphics.CrosshairGap + u97;
                Crosshair.Up.Position = UDim2.new(0, 0, 0, -v699);
                Crosshair.Left.Position = UDim2.new(0, -v699, 0, 0);
                Crosshair.Down.Position = UDim2.new(0, 0, 0, v699 + vmGraphics.CrosshairThickness);
                Crosshair.Right.Position = UDim2.new(0, v699 + vmGraphics.CrosshairThickness, 0, 0);

                return;
            end;
        else
            Crosshair.Visible = false;
        end;

        return;
    end;

    local Type = v683.Type;
    local Melee = v684.Melee;
    local Spread = v684.Spread;
    local Recoil = v684.Recoil;
    local Offsets = v684.Offsets;
    local v700;

    if v685 then
        v700 = v685.UsePositionTimes;
    else
        v700 = v685;
    end;

    local v701 = tick() - u92;
    local v702 = v700 and (v700.Start <= v701 and (v701 <= v700.End and (v674 == false and (v700.PlayOnMiss or not u172("Miss"))))) and "LocalUse" or "Local";

    if v702 == "Local" and Offsets[`Local{v682.Skin}`] then
        v702 = `Local{v682.Skin}`;
    end;

    local v703;

    if v685 == nil then
        v703 = false;
    else
        v703 = v685.AimDownSpeed ~= nil;
    end;

    local v704;

    if v685 == nil then
        v704 = false;
    else
        v704 = v685.IsBow;
    end;

    if Attribute then
        Attribute = (v704 ~= true or u48 == "AimingIn2") and true or u48 == "Holding";
    end;

    CFrame_new_ret3 = CFrame_new_ret3:Lerp(Offsets[v702], (math.clamp((v700 and v700.Alpha or 0.1) * v676, 0, 1)));
    u107 = NumberUtil:Lerp(u107, Attribute and ((1 + (u43.SwayMult or 0)) * ((v685 == nil or not v685.AimSwayMult) and 1 or v685.AimSwayMult) or 1) or 1, (math.clamp(0.1 * v676, 0, 1)));
    u27 = NumberUtil:Lerp(u27, 0.0135, 0.01);
    u29 = NumberUtil:Lerp(u29, 0.015, 0.01);
    u28 = NumberUtil:Lerp(u28, 0.0025, 0.01);
    u30 = NumberUtil:Lerp(u30, 0.006, 0.01);
    local v705 = u62 * 2 + 1;
    u25 = (u25 + u27 * v705 * v676) % 6.283185307179586;
    u26 = (u26 + u29 * v705 * v676) % 6.283185307179586;
    local v706 = math.sin(u26) * (u30 * u58 * u107);
    local v707 = math.sin(u25) * (u28 * u58 * u107);

    if tick() - u34 >= 0.15 / Attribute6 then
        u54 = NumberUtil:Lerp(u54, 0, (math.clamp(0.1 * v676, 0, 1)));
        u55 = NumberUtil:Lerp(u55, 0, (math.clamp(0.1 * v676, 0, 1)));
    end;

    u125.Target = CameraController:GetAttribute("FreeLooking") and Vector3.new() or Vector3.new(u54, u55, 0);
    local v708 = u125.Position * u57;
    u52 = v708.X / 16.666666666666668;
    u53 = v708.Y / 16.666666666666668;
    u56 = NumberUtil:Lerp(u56, Attribute and 15 or 1, (math.clamp(0.1 * v676, 0, 1)));
    local v709 = (v685 == nil or not v685.AimDownSpeed) and 1 or v685.AimDownSpeed[Attribute and "In" or "Out"];

    if Attribute ~= u41 then
        u42 = math.clamp(Attribute and 1 - u36 / 1.1 or u36 / 1.1, 0, 1);
        u41 = Attribute;
    end;

    u40 = NumberUtil:Lerp(u40, (Attribute3 == "" and 7 or 5) / (Attribute5 and 0.9 or (Attribute4 and Attribute3 ~= "" and 1.25 or 1)), (math.clamp((Attribute3 == "" and 0.01 or 0.15) * v676, 0, 1)));
    local v710 = Attribute and (v704 ~= true or u48 ~= "Started" and not u48:find("None")) and v675 and v675 or -v675;
    local math_min_ret = math.min(u36 + v710 * u42 / v709, 1.1);
    u36 = math.max(0, math_min_ret);
    local math_min_ret2 = math.min(u36, 1);
    u37 = u36 >= 1 and (u37 + v675 * 1.5 or 1) or 1;
    local v711 = Attribute and (v703 and not (Melee or Offsets.Aim)) and (u45 or u19);

    if v711 then
        CFrame_new_ret4 = u13.CFrame:ToObjectSpace(v711.CFrame):inverse();
    end;

    if v703 then
        if Melee then
            if Attribute then
                if u47 == "None" then
                    u47 = "Started";
                    u182("ThrowWindup");
                elseif u47 == "Started" and not u172("ThrowWindup") then
                    u47 = "Holding";
                    u182("ThrowHold");
                end;
            elseif u172("ThrowHold") or u172("ThrowWindup") then
                u47 = "None";
                u188("ThrowWindup");
                u188("ThrowHold");
            end;
        elseif v704 then
            local AimStart = u24.Local.AimStart;

            if script:GetAttribute("Aiming") and not u51 then
                if u48 == "None" then
                    local Ammo = v682.Ammo;
                    local v712 = nil;

                    if not (u172("AimStop") or Attribute2) then
                        if Ammo == nil or Ammo.Amount <= 0 then
                            local v713;
                            v713, v712 = u575(true);

                            if v713 then
                                u48 = "Started";
                                u182("AimStart", 0.9);

                                if v712 then
                                    WeldModule:WeldAttachments(u14, v682, nil, nil, v712, u11:GetScale());
                                end;
                            end;
                        else
                            u48 = "Started";
                            u182("AimStart", 0.9);

                            if v712 then
                                WeldModule:WeldAttachments(u14, v682, nil, nil, v712, u11:GetScale());
                            end;
                        end;
                    end;
                elseif u172("AimStart") and AimStart.TimePosition >= 0.85 then
                    u48 = "AimingIn2";
                elseif u172("AimStart") and AimStart.TimePosition >= 0.7 then
                    u48 = "AimingIn1";
                elseif not u172("AimStart") then
                    u48 = "Holding";
                    u182("AimHold");
                end;
            elseif u48 == "Holding" or not (u48:find("None") or u172("AimStart")) then
                local v714 = tick() - u67;
                u48 = v714 >= 0.25 and v714 <= 0.45 and "NoneJump" or "None";

                if u48 == "NoneJump" then
                    task.delay(0.3, function() -- Line: 3131
                        -- upvalues: u48 (ref)
                        if u48 ~= "NoneJump" then
                            return;
                        end;

                        u48 = "None";
                    end);
                else
                    u188("AimStart");
                    u188("AimHold");
                    u182("AimStop", -1);
                end;

                u51 = false;
            end;
        end;
    end;

    local v715 = u20 and (u20:FindFirstChild("Military ACOG Sight") or u20:FindFirstChild("Bruno\'s ACOG Sight"));

    if v715 then
        local v716 = math_min_ret2 >= 0.5;
        v715.ADS.Transparency = v716 and 0 or 1;
        v715.Front.Transparency = v716 and 1 or 0;
        v715.Middle.Transparency = v716 and 1 or 0;
        v715.Red.Transparency = v716 and 1 or 0;
        v715.Vignette.Transparency = v716 and 1 or 0.95;
        v715.Lenses.Transparency = math.clamp(math_min_ret2 * 2.5, 0, 1);
    end;

    local v717 = math_min_ret2 <= 0.5 and math_min_ret2 ^ 3 * 4 or (math_min_ret2 - 1) ^ 3 * 4 + 1;
    local v718;

    if v685 == nil then
        v718 = false;
    else
        v718 = v685.ThermalSight == true;
    end;

    local v719;

    if v718 then
        v719 = math.clamp((v717 - 0.8) / 0.2, 0, 1);
    else
        v719 = nil;
    end;

    if script:GetAttribute("ThermalSightIn") ~= v719 then
        script:SetAttribute("ThermalSightIn", v719);
    end;

    u38 = u37 > 1 and 2 ^ (-u40 * u37) * math.sin(u37 * 12.566370614359172) or NumberUtil:Lerp(u38, 0, (math.clamp(0.5 * v676, 0, 1)));
    u39 = NumberUtil:Lerp(u39, Attribute and 0.1 or 1, (math.clamp(0.2 * v676, 0, 1))) * u107;

    if Attribute4 then
        Attribute4 = not (Attribute8 and Attribute2);
    end;

    local v720 = u65 >= 1 and true or (WaterController:GetAttribute("IsSwim") or v697);
    local v721;

    if v720 then
        v721 = Type ~= "Tool" and true or not Attribute2;
    else
        v721 = v720;
    end;

    local v722 = Attribute4 and (v686.SprintTilt or 1) or 1;
    local Setting = SettingsModule.GetSetting("General", "Field Of View");
    local ZoomMin = u43.ZoomMin;
    local ZoomLevel = u43.ZoomLevel;

    if ZoomMin and (ZoomLevel and u43.Scope) then
        scopeState.Min = ZoomMin;
        scopeState.Max = ZoomLevel;
        scopeState.Target = math.clamp(scopeState.Target or ZoomLevel, ZoomMin, ZoomLevel);
        scopeState.Zoom = scopeState.Zoom or scopeState.Target;
        local l_scopeState = scopeState;
        l_scopeState.Zoom = l_scopeState.Zoom + (scopeState.Target - scopeState.Zoom) * math.clamp(v675 * 14, 0, 1);
    else
        scopeState.Min = nil;
    end;

    local v723 = scopeState.Min ~= nil and Attribute and true or false;

    if script:GetAttribute("ScopeZoomWheel") ~= v723 then
        script:SetAttribute("ScopeZoomWheel", v723);
    end;

    local v724;

    if scopeState.Min then
        v724 = scopeState.Zoom;
    else
        v724 = u43.ZoomLevel;
    end;

    u71 = NumberUtil:Lerp(Setting, Setting / (v724 or (v685 == nil and 1 or (v685.DefaultZoomLevel or 1))), v719 or math.min(v717 * 1.2, 1));
    u66 = v720 and Type ~= "Tool" and tick() or u66;
    u67 = u65 >= 1 and u67 or tick();
    local v725;

    if Attribute3:find("Forward") then
        v725 = Attribute4 and -15 * v722 or -2;
    else
        v725 = Attribute3:find("Backward") and 2 or 0;
    end;

    u60 = NumberUtil:Lerp(u60, math.rad((v721 and ((Attribute4 and -5 or -15) * v722 or 0) or 0) + v725) / (v704 and (u172("AimStart") and v721) and 10 or 1), (math.clamp((v721 and 0.25 or 0.15) * v676, 0, 1)));
    local v726 = Attribute3:find("Right") and 1 or (Attribute3:find("Left") and -1 or 0);
    u59 = NumberUtil:Lerp(u59, math.rad(4 * v726), (math.clamp(0.1 * v676, 0, 1)));
    local v727 = nil;
    local v728 = 1;
    local Ammo = v682.Ammo;

    if Ammo then
        Ammo = Items[Ammo.ID];
    end;

    local v729 = (Ammo and Ammo.AmmoStats or {})[(Attribute and "Aim" or "Hip") .. "SpreadMult"] or 1;

    if Spread then
        v727 = Spread[Attribute and "Aiming" or "Hip"];
        v728 = 1 + (u43[(Attribute and "Aim" or "Hip") .. "SpreadMult"] or 0);
        local v730 = NumberUtil:Lerp(u93, (v727 or Spread.Hip)[Attribute3 == "" and "Idle" or "Moving"] * v728 * v729, (math.clamp(0.2 * v676, 0, 1)));
        u93 = math.max(v730, 0);
        local v731 = NumberUtil:Lerp(u94, (v727 or Spread.Hip).Idle * v728 * v729, (math.clamp(0.2 * v676, 0, 1)));
        u94 = math.max(v731, 0);
        u95 = NumberUtil:Lerp(u95, v728 * v729, (math.clamp(0.2 * v676, 0, 1)));
        local Shooting = Spread.Shooting;

        if Shooting then
            if tick() - u92 >= Shooting.DecayStart / Attribute6 then
                u96 = math.max(u96 - v675 * (1 / (Shooting.DecayEnd - Shooting.DecayStart)), 0);
            end;
        else
            u96 = 0;
        end;

        u126.Target = u101.Rot;

        if Recoil then
            Recoil = Recoil.Camera;
        end;

        if Recoil and (u99 < 1 or u100 > 0) then
            local v732 = tick() - u92;

            if Recoil.Decay.Start / Attribute6 <= v732 then
                u99 = math.min(u99 + Recoil.Decay.Rate / (u100 * Recoil.Decay.Multiplier) * v676, 1);

                if Recoil.Decay.Bullet <= v732 then
                    local v733 = tick() - u102;
                    local v734 = 0.016666666666666666 / Attribute6;

                    if u100 > 0 and v734 <= v733 then
                        for i = 1, math.floor(v733 / v734) do
                            u100 = math.max(u100 - 1, 0);
                            local _ = i;
                        end;

                        u102 = tick();
                    end;
                end;
            else
                u102 = tick();
                CFrame_new_ret7 = CFrame_new_ret6;
            end;
        end;
    end;

    for _, child in pairs(Crosshair:GetChildren()) do
        if child:IsA("GuiObject") then
            child.BackgroundTransparency = 1 - (1 - u73) * (1 - vmGraphics.CrosshairTrans);
        end;
    end;

    if isCrosshairAlwaysOn() and Type ~= "Gun" then
        u73 = NumberUtil:Lerp(u73, Attribute4 and 0.5 or 0.3, (math.clamp(0.4 * v676, 0, 1)));
        local v735;

        if u73 < 1 then
            v735 = SettingsModule.GetSetting("Graphics", "Toggle Crosshair") == true;
        else
            v735 = false;
        end;

        Crosshair.Visible = v735;

        if Crosshair.Visible then
            for _, child in pairs(Crosshair:GetChildren()) do
                if child:IsA("GuiObject") then
                    child.BackgroundTransparency = 1 - (1 - u73) * (1 - vmGraphics.CrosshairTrans);
                end;
            end;

            u97 = ((vmGraphics.Static or Attribute3 == "") and 0 or 6) * vmGraphics.MovePenalty;
            local v736 = vmGraphics.CrosshairGap + u97;
            Crosshair.Up.Position = UDim2.new(0, 0, 0, -v736);
            Crosshair.Left.Position = UDim2.new(0, -v736, 0, 0);
            Crosshair.Down.Position = UDim2.new(0, 0, 0, v736 + vmGraphics.CrosshairThickness);
            Crosshair.Right.Position = UDim2.new(0, v736 + vmGraphics.CrosshairThickness, 0, 0);
        end;
    else
        local v737;

        if v727 == nil then
            v737 = isCrosshairAlwaysOn() and (Attribute4 and 0.5 or 0.3) or 1;
        elseif Attribute4 or (u172("Equip") or (u105 or (u172("Inspect") or CameraController:GetAttribute("FreeLooking")))) then
            v737 = 1;
        else
            local v738 = Attribute or math_min_ret2 >= 0.8;
            v737 = v738 and Spread.Aiming.Hide and 1 or (v738 == false and Spread.Hip.Hide and 1 or 0.2);
        end;

        u73 = NumberUtil:Lerp(u73, v737, (math.clamp(0.4 * v676, 0, 1)));

        if v737 >= 1 and u73 > 0.95 then
            u73 = 1;
        end;

        local v739;

        if u73 < 1 then
            if Type == "Gun" or (isCrosshairAlwaysOn() or Attribute) then
                v739 = (u108 or isCrosshairAlwaysOn()) and (Attribute7 or isCrosshairAlwaysOn()) and SettingsModule.GetSetting("Graphics", "Toggle Crosshair") == true;
            else
                v739 = Attribute;
            end;
        else
            v739 = false;
        end;

        Crosshair.Visible = v739;

        if Crosshair.Visible and v727 then
            local v740 = v727.ShootingExtra * v728 * u96 * v729;
            u98 = v727[Attribute3 == "" and "IdleExtra" or "MovingExtra"] or 0;
            u97 = math.abs(u97 - v690) <= 0.01 and u98 or NumberUtil:Lerp(u97, u98, (math.clamp(0.16 * v676, 0, 1)));
            local v741 = v727.IdleExtra or 0;
            local v742;

            if vmGraphics.Static then
                v742 = vmGraphics.CrosshairGap;
            else
                local v743 = vmGraphics.CrosshairGap + math.max(u93 - u94, 0) * vmGraphics.MovePenalty + ((v727.Idle or 0) * (u95 - 1) + v740) * vmGraphics.ShootPenalty + math.max(u97 - v741, 0) * vmGraphics.MovePenalty;
                v742 = math.max(v743, 0);
            end;

            Crosshair.Up.Position = UDim2.new(0, 0, 0, -v742);
            Crosshair.Left.Position = UDim2.new(0, -v742, 0, 0);
            Crosshair.Down.Position = UDim2.new(0, 0, 0, v742 + vmGraphics.CrosshairThickness);
            Crosshair.Right.Position = UDim2.new(0, v742 + vmGraphics.CrosshairThickness, 0, 0);
        end;
    end;

    local Scope2 = u43.Scope;
    local v744 = Scope2 and math.clamp(1 - v717 * 1.2, 0, 1) or (v719 and 1 - v719 or 1);

    if Scope2 then
        Scope.Size = NumberUtil:MultUDim2ByNum(Size, Scope2);

        if not scopeState.Parts then
            scopeState.Parts = {};

            for _, descendant in Scope:GetDescendants() do
                local v745 = descendant;

                for _, v in descendant:IsA("UIStroke") and { "Transparency" } or (descendant:IsA("TextLabel") and { "TextTransparency", "TextStrokeTransparency" } or descendant:IsA("ImageLabel") and { "ImageTransparency" } or (descendant:IsA("Frame") and { "BackgroundTransparency" } or {})) do
                    table.insert(scopeState.Parts, { v745, v, v745[v] });
                end;
            end;
        end;

        if scopeState.LastTrans ~= v744 then
            scopeState.LastTrans = v744;

            for _, v in scopeState.Parts do
                v[1][v[2]] = 1 - (1 - v[3]) * (1 - v744);
            end;
        end;

        Scope.Fine.Visible = u43.Reticle == "Fine";
        Scope.Duplex.Visible = not Scope.Fine.Visible;
        Scope.Grain.Visible = v744 <= 0.02;
    end;

    Scope.Visible = Scope2 ~= nil;
    Scope.Position = UDim2.new(0.55, 0, 0.55, 0):Lerp(UDim2.new(0.5, 0, 0.5, 0), v717 + u38 * 15 * u107);

    if u246(v744 >= 0.8) and (Scope2 or v718) then
        local v746 = u108 and CameraController:GetAttribute("UI");
        Toolbar.Visible = v746;
        local v747 = u108 and CameraController:GetAttribute("UI");
        Stats.Visible = v747;
        local v748 = u108 and (CameraController:GetAttribute("UI") and PreferredInputController) and PreferredInputController:GetAttribute("PreferredInput") == "Gamepad";
        GamepadControls.Visible = v748;
    end;

    if u108 then
        local l_Camera = Camera;
        l_Camera.CFrame = l_Camera.CFrame * scopeState.Drift:Inverse();
        scopeState.Drift = CFrame.identity;
    else
        local l_scopeState = scopeState;
        l_scopeState.T = l_scopeState.T + v675 * (u62 * 1.5 + 1);
        local scopeState_T = scopeState.T;
        local v749 = 0.004363323129985824 * (Attribute5 and 0.6 or 1) * (u62 * 2 + 1) * u107;
        local CFrame_Angles_ret = CFrame.Angles(math.sin(scopeState_T * 2.2) * v749 * 0.45 + math.sin(scopeState_T * 0.83) * v749 * 0.2, math.sin(scopeState_T * 1.1) * v749 + math.sin(scopeState_T * 0.37) * v749 * 0.3, 0);
        local l_Camera = Camera;
        l_Camera.CFrame = l_Camera.CFrame * (scopeState.Drift:Inverse() * CFrame_Angles_ret);
        scopeState.Drift = CFrame_Angles_ret;
    end;

    CFrame_new_ret = CFrame_new_ret4 and CFrame_new_ret3:Lerp(CFrame_new_ret4, Scope2 and 1 - v744 or v717 + u38 * u107) or CFrame_new_ret3;
    u122 = u36 >= 0.85;
    local CFrame_identity = CFrame.identity;
    local v750 = nil;
    local v751;

    if u31 then
        local v752 = u31;
        local Keys = v752.Keys;
        local v753 = os.clock() - v752.Start;
        v751 = nil;
        local v754 = v752.Cancelled or (Keys[#Keys][1] <= v753 and true or v752.Model ~= u10);
        local v755, v756, v757, v758;

        if v754 then
            v755 = Vector3.new(0, 0, 0);
            v756 = Vector3.new(0, 0, 0);
            v757 = Vector3.new(0, 0, 0);
            v758 = 0;
        else
            local u759 = #Keys;
            local v760 = 1;

            while Keys[v760][1] <= v753 do
                v760 = v760 + 1;
            end;

            if Keys[v760][4] and not v752.Played[v760] then
                v752.Played[v760] = true;
                local v761 = script_Parent.PrimaryPart and script_Parent.PrimaryPart:FindFirstChild(v752.Name .. Keys[v760][4]);

                if v761 then
                    SoundModule:PlaySound(v761);
                end;
            end;

            local function keyAt(p762) -- Line: 3382
                -- upvalues: Keys (copy), u759 (copy)
                if p762 < 1 then
                    return 0, Vector3.new(0, 0, 0), Vector3.new(0, 0, 0), nil, Vector3.new(0, 0, 0), 0;
                end;

                local v763 = Keys[math.min(p762, u759)];

                return v763[1], v763[2], v763[3], v763.Missile, v763.Hand or Vector3.new(0, 0, 0), v763.Roll or 0;
            end;

            local v764 = v760 - 1;
            local v765, v766, v767, v768, v769, v770;

            if v764 < 1 then
                v765 = Vector3.new(0, 0, 0);
                v766 = 0;
                v767 = Vector3.new(0, 0, 0);
                v768 = 0;
                v769 = nil;
                v770 = Vector3.new(0, 0, 0);
            else
                local v771 = Keys[math.min(v764, u759)];
                v766 = v771[1];
                v767 = v771[2];
                v770 = v771[3];
                v769 = v771.Missile;
                v765 = v771.Hand or Vector3.new(0, 0, 0);
                v768 = v771.Roll or 0;
            end;

            local v772, v773, v774, v775, v776, v777;

            if v760 < 1 then
                v772 = Vector3.new(0, 0, 0);
                v773 = Vector3.new(0, 0, 0);
                v774 = 0;
                v775 = Vector3.new(0, 0, 0);
                v776 = 0;
                v777 = nil;
            else
                local v778 = Keys[math.min(v760, u759)];
                v774 = v778[1];
                v775 = v778[2];
                v772 = v778[3];
                v777 = v778.Missile;
                v773 = v778.Hand or Vector3.new(0, 0, 0);
                v776 = v778.Roll or 0;
            end;

            local v779 = v760 - 2;
            local v780, v781;

            if v779 < 1 then
                v780 = Vector3.new(0, 0, 0);
                v781 = Vector3.new(0, 0, 0);
            else
                local v782 = Keys[math.min(v779, u759)];
                local _ = v782[1];
                v780 = v782[2];
                v781 = v782[3];
                local _ = v782.Missile;
                local _ = v782.Hand;
                local _ = v782.Roll or 0;
            end;

            local v783 = v760 + 1;
            local v784, v785;

            if v783 < 1 then
                v784 = Vector3.new(0, 0, 0);
                v785 = Vector3.new(0, 0, 0);
            else
                local v786 = Keys[math.min(v783, u759)];
                local _ = v786[1];
                v785 = v786[2];
                v784 = v786[3];
                local _ = v786.Missile;
                local _ = v786.Hand;
                local _ = v786.Roll or 0;
            end;

            local u787 = (v753 - v766) / (v774 - v766);

            local function curve(p788, p789, p790, p791) -- Line: 3392
                -- upvalues: u787 (copy)
                return 0.5 * (2 * p789 + (p790 - p788) * u787 + (2 * p788 - 5 * p789 + 4 * p790 - p791) * u787 * u787 + (3 * p789 - p788 - 3 * p790 + p791) * u787 * u787 * u787);
            end;

            v757 = 0.5 * (2 * v767 + (v775 - v780) * u787 + (2 * v780 - 5 * v767 + 4 * v775 - v785) * u787 * u787 + (3 * v767 - v780 - 3 * v775 + v785) * u787 * u787 * u787);
            v755 = 0.5 * (2 * v770 + (v772 - v781) * u787 + (2 * v781 - 5 * v770 + 4 * v772 - v784) * u787 * u787 + (3 * v770 - v781 - 3 * v772 + v784) * u787 * u787 * u787);
            local v792 = u787 * u787 * (3 - 2 * u787);
            v756 = v765:Lerp(v773, v792);
            v758 = v768 + (v776 - v768) * v792;

            if v769 and v777 then
                v751 = v769:Lerp(v777, v792);
            end;
        end;

        local v793 = 1 - math.exp(-v675 / 0.14);
        v752.Pos = v752.Pos:Lerp(v757, v793);
        v752.Rot = v752.Rot:Lerp(v755, v793);

        if v754 then
            v756 = v752.Hand:Lerp(v756, v793);
        end;

        v752.Hand = v756;

        if v754 then
            v758 = v752.Roll + (v758 - v752.Roll) * v793;
        end;

        v752.Roll = v758;
        local v794;

        if v752.Model == u10 then
            v794 = u13 and u17;
        else
            v794 = false;
        end;

        if not v794 then
            v751 = v750;
        end;

        if v752.ArmMotor and v794 then
            v752.ArmMotor.C0 = CFrame.new(u13.CFrame:VectorToObjectSpace(u17.CFrame:VectorToWorldSpace(v752.Hand))) * v752.ArmBase;
            v752.ArmMotor.C1 = v752.ArmC1 * CFrame.Angles(0, 0, -math.rad(v752.Roll));
        end;

        if v754 and (v752.Pos.Magnitude < 0.002 and (v752.Rot.Magnitude < 0.05 and (v752.Hand.Magnitude < 0.002 and math.abs(v752.Roll) < 0.1))) then
            if v752.ArmMotor then
                v752.ArmMotor.C0 = v752.ArmBase;
                v752.ArmMotor.C1 = v752.ArmC1;
            end;

            u31 = nil;
        else
            local Rot = v752.Rot;
            CFrame_identity = CFrame.new(v752.Pos + v752.Pivot) * CFrame.Angles(math.rad(Rot.X), math.rad(Rot.Y), (math.rad(Rot.Z))) * CFrame.new(-v752.Pivot);
        end;
    else
        v751 = v750;
    end;

    local v795 = u14 and u14:FindFirstChild("ReloadMissile");
    local v796 = v795 and u17 and u17:FindFirstChild("ReloadMissile");

    if v796 then
        if not v751 then
            if v685 and (v685.LoadedMissile and (script:GetAttribute("LocalAmmo") or 0) > 0) then
                v751 = v685.LoadedMissile;
            else
                v751 = nil;
            end;
        end;

        if v751 then
            v796.C0 = CFrame.new(0, v751.Y, v751.Z) * (v796:GetAttribute("LoadedC0") or v796.C0) * CFrame.new(0, 0, -v751.X);
        end;

        local v797;

        if v751 == nil then
            v797 = false;
        else
            v797 = u108;
        end;

        local Attribute9 = v795:GetAttribute("Ammo");

        if v795:GetAttribute("Shown") ~= v797 or v795:GetAttribute("ShownAmmo") ~= Attribute9 then
            v795:SetAttribute("Shown", v797);
            v795:SetAttribute("ShownAmmo", Attribute9);

            for _, child in v795:GetChildren() do
                if child:IsA("BasePart") then
                    local Attribute10 = child:GetAttribute("Ammo");
                    child.Transparency = v797 and (Attribute10 == nil and true or Attribute10 == (Attribute9 or 350)) and (child:GetAttribute("ShownTransparency") or 0) or 1;
                end;
            end;
        end;
    end;

    CFrame_new_ret8 = CFrame_new_ret * CFrame_new_ret2 * CFrame_identity * (v674 and CFrame.new() or CFrame.Angles(v706 * u39, v707 * (u39 * 3), 0)) + (u134 or u133.Position) / -4;
    local v798;

    if Attribute then
        v798 = u122 and 0.2 or 0.1;
    else
        v798 = u122 and 0.1 or 0.2;
    end;

    local math_clamp_ret2 = math.clamp(v798 * v676, 0, 1);
    u64 = NumberUtil:Lerp(u64, u122 and 0 or 1, math_clamp_ret2);
    u103 = NumberUtil:Lerp(u103, Attribute and 0 or 1, (math.clamp(0.25 * v676, 0, 1)));
    local v799 = u126.Position * (u103 * 0.8 + 0.2);
    local v800 = u101.Pos * (u103 * 0.5 + 0.5);
    u68 = NumberUtil:Lerp(u68, Attribute4 and 1 or 0, (math.clamp(0.25 * v676, 0, 1)));
    local v801 = (v686.SprintMoveDown or 0) * u68;
    local v802 = (v686.SprintMoveBackward or 0) * u68;
    CFrame_new_ret9 = v674 and CFrame.new() or CFrame.new(v692 * v691 * u64, v693 * v691 * u64 + u60 * v801, u60 * -v802);
    CFrame_new_ret10 = v674 and CFrame.new() or CFrame.Angles(u60 * u64 + v799.X, u59 * u64 + v799.Y, -u59 * u64 + v799.Z) * CFrame.new(v800.X, v800.Y, v800.Z);
    u63 = NumberUtil:Lerp(u63, u122 and u37 >= 1.5 and 1 or 0, math_clamp_ret2);
    local v803 = v686.MouseSway or 1;
    CFrame_new_ret11 = v674 and CFrame.new() or CFrame.Angles(math.rad(u53) * v803 / u56 + (math.rad(v693 * v691 * 3 * v687) + u60 / 30) * u63, math.rad(u52) * v803 / u56 + (math.rad(v692 * v691 * 3 * v687) + u59 / 30) * u63, 0);
end);
Run:BindToRenderStep("HumCamOffset", Enum.RenderPriority.Camera.Value - 1, function(p804) -- Line: 3493
    -- upvalues: Humanoid (copy), u128 (ref), u127 (copy), u136 (ref), u135 (copy), CFrame_new_ret12 (ref)
    Humanoid.CameraOffset = Vector3.new(0, -0.25, 0) + (u128 or u127.Position) + (u136 or u135.Position) + (WaterController:GetAttribute("SwimCamOffset") or Vector3.new(0, 0, 0));
    local l_Camera = Camera;
    l_Camera.CFrame = l_Camera.CFrame * CFrame_new_ret12;
end);
Run:BindToRenderStep("ViewmodelController", Enum.RenderPriority.Camera.Value + 2, function(p805) -- Line: 3498
    -- upvalues: u134 (ref), u133 (copy), u12 (ref), u24 (copy), u31 (ref), u108 (ref), CFrame_new_ret5 (ref), u11 (ref), NumberUtil (copy), u44 (ref), u18 (ref), CFrame_new_ret8 (ref), u13 (ref), u122 (ref), u17 (ref), u23 (ref), CFrame_new_ret9 (ref), CFrame_new_ret10 (ref), u16 (ref), CFrame_new_ret11 (ref)
    Camera.CFrame = Camera.CFrame + (u134 or u133.Position);
    local CFrame_new_ret14 = CFrame.new();

    if u12 then
        local Reload = u24.Local.Reload;
        local CFrame2 = u12.Root.CFrame;
        local v806 = (Reload and Reload.IsPlaying or u31 and u31.Kind == "Reload") and CFrame2 and CFrame2 or CFrame2:Lerp(CFrame.new(CFrame2.Position), 0.5);
        local l_Camera = Camera;
        local CFrame3 = l_Camera.CFrame;
        local v807;

        if u108 then
            v807 = CFrame_new_ret5:ToObjectSpace(v806);
        else
            v807 = CFrame.identity:Lerp(CFrame_new_ret5:ToObjectSpace(v806), 0.25);
        end;

        l_Camera.CFrame = CFrame3 * v807;
        CFrame_new_ret5 = v806;
        CFrame_new_ret14 = v806:ToObjectSpace(CFrame.new(v806.Position));
    end;

    if not u11 or u11.Parent ~= VM_PARTS then
        return;
    end;

    local v808 = (CameraController:GetAttribute("ViewmodelCFrame") or Camera.CFrame) * CFrame_new_ret14;
    vmGraphics.Blend = NumberUtil:Lerp(vmGraphics.Blend, script:GetAttribute("Aiming") and 0 or 1, (math.clamp(p805 * 12, 0, 1)));
    local vmGraphics_Depth = vmGraphics.Depth;
    local math_rad_ret = math.rad(vmGraphics.Fov / 2);
    local v809 = vmGraphics_Depth * (math.tan(math_rad_ret) / 0.7002075382097097 - 1) * vmGraphics.Blend;
    local v810 = v808 * CFrame.new(0, 0, -v809);
    vmGraphics.Shift = v810.LookVector * v809;
    local v811 = u44 or u18;
    local v812 = v810 * CFrame_new_ret8;
    local CFrame2 = u13.CFrame;
    local v813 = u122 and v811 and v811 or u17;
    local v814;

    if u23 then
        v814 = v812 * CFrame_new_ret9 * CFrame_new_ret10 or v812;
    else
        v814 = v812;
    end;

    local v815 = v814 * CFrame2:Inverse();

    if not u23 then
        local v816, v817, v818 = v812:ToEulerAnglesXYZ();
        local v819 = v815 * u16.CFrame;
        local v820 = CFrame.new(v819.Position) * CFrame.Angles(v816, v817, v818);
        v815 = v820 * CFrame_new_ret9 * CFrame_new_ret10 * v820:ToObjectSpace(v819) * v819:Inverse() * v815;
    end;

    local v821 = v815 * v813.CFrame;
    local v822 = v821 * CFrame_new_ret11 * v821:Inverse() * v815;
    u11.WorldPivot = CFrame2;
    u11:PivotTo(v822 * CFrame2);
    u11.WorldPivot = v813.CFrame;
end);
InteractController:GetAttributeChangedSignal("Digging"):Connect(function() -- Line: 3539
    -- upvalues: u24 (copy), script_Parent (copy), u172 (copy), u182 (copy), SoundModule (copy), u188 (copy)
    local Dig = u24.Local.Dig;
    local PrimaryPart = script_Parent.PrimaryPart;
    local v823;

    if PrimaryPart then
        v823 = PrimaryPart:FindFirstChild(Dig and "DigWithShovel" or "DigWithHand");
    else
        v823 = nil;
    end;

    if InteractController:GetAttribute("Digging") then
        if Dig and not u172("Dig") then
            u182("Dig");
        end;

        if v823 then
            SoundModule:PlaySound(v823);
        end;

        return;
    end;

    u188("Dig");

    if v823 then
        SoundModule:StopSound(v823);
    end;
end);
u12 = workspace:FindFirstChild("CameraRoot");

if not u12 then
    u12 = CameraRoot:Clone();
    u12.Parent = workspace;
end;

VM_PARTS:ClearAllChildren();

for _, child in Camera:GetChildren() do
    if child:GetAttribute("_") == true then
        child:Destroy();
    end;
end;