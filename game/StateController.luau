-- ReplicatedStorage.CharacterScripts.StateController
-- Decompiled with Potassium's decompiler.

local UserInputService = game:GetService("UserInputService");
local Players = game:GetService("Players");
local ReplicatedStorage = game:GetService("ReplicatedStorage");
local RunService = game:GetService("RunService");
local Modules = ReplicatedStorage:WaitForChild("Modules");
local Drops = workspace:WaitForChild("Drops");
local VFX = workspace:WaitForChild("VFX");
local Animals = workspace:WaitForChild("Animals");
local Plants = workspace:WaitForChild("Plants");
local RaycastUtil = require(Modules:WaitForChild("RaycastUtil"));
local SettingsModule = require(Modules:WaitForChild("SettingsModule"));
local GamepadIconModule = require(Modules:WaitForChild("GamepadIconModule"));
local LocalPlayer = Players.LocalPlayer;
local PlayerScripts = LocalPlayer:WaitForChild("PlayerScripts");
local PlayerGui = LocalPlayer:WaitForChild("PlayerGui");
local script_Parent = script.Parent;
local u1 = nil;
local v2 = nil;
local u3 = nil;

while true do
    u1 = u1 or script_Parent:FindFirstChild("Humanoid");
    u3 = u3 or script_Parent:FindFirstChild("HumanoidRootPart");
    v2 = v2 or script_Parent:FindFirstChild("Head");

    if u1 and (u3 and v2) then
        break;
    end;

    task.wait(0.1);
end;

local ViewmodelController = script_Parent:WaitForChild("ViewmodelController");
local InventoryController = script_Parent:WaitForChild("InventoryController");
local WaterController = script_Parent:WaitForChild("WaterController");
local WheelController = script_Parent:WaitForChild("WheelController");
local TeamNavigationController = script_Parent:WaitForChild("TeamNavigationController");
local WeatherController = PlayerScripts:WaitForChild("WeatherController");
local PreferredInputController = PlayerScripts:WaitForChild("PreferredInputController");
local ChatController = PlayerScripts:WaitForChild("ChatController");
local ControlModule = require(PlayerScripts:WaitForChild("PlayerModule"):WaitForChild("ControlModule"));

local function getDeadzone() -- Line: 70
    -- upvalues: PreferredInputController (copy)
    return PreferredInputController:GetAttribute("JoystickDeadzone") or 0.225;
end;

local function isTouch() -- Line: 71
    -- upvalues: PreferredInputController (copy)
    return PreferredInputController:GetAttribute("PreferredInput") == "Touch";
end;

local Main = PlayerGui:WaitForChild("Main");
local GamepadControls = Main:WaitForChild("GamepadControls");
local Codelock = Main:WaitForChild("Codelock");
local GamepadImage = ReplicatedStorage:WaitForChild("VFX"):WaitForChild("Info"):WaitForChild("Action"):WaitForChild("GamepadImage");
local TopControls = GamepadControls:WaitForChild("TopControls");
local ToolTip = GamepadControls:WaitForChild("ToolTip");
GamepadControls:WaitForChild("Interaction");
local v4 = {};

for _, child in pairs(ToolTip:GetChildren()) do
    if child:IsA("TextLabel") then
        table.insert(v4, child);
    end;
end;

local v5 = tick();
local u6 = RaycastUtil:FilterFunction("View");
GamepadIconModule.RegisterSetting(TopControls.Inventory.ImageLabel, "Gamepad", "Open Inventory/Crafting");
GamepadIconModule.RegisterSetting(TopControls.Interact.ImageLabel, "Gamepad", "Jump");
GamepadIconModule.Register(TopControls.ToggleUINavigation.ImageLabel, "ButtonB");
GamepadIconModule.RegisterSetting(TopControls.OpenMap.ImageLabel, "Gamepad", "Open Map");
GamepadIconModule.RegisterSetting(TopControls.OpenChat.ImageLabel, "Gamepad", "Open Map");
local u7 = false;
local v8 = false;
local u9 = false;
local u10 = {
    Left = false,
    Right = false,
    Forward = false,
    Backward = false,
    Sprint = false,
    Crouch = false
};
local u11 = false;

for _, child in TopControls:GetChildren() do
    if child:IsA("TextLabel") and child.Text == " - Equip Items" then
        GamepadIconModule.RegisterSetting(child.ImageLabel, "Gamepad", "Toolbar Right");
    end;
end;

GamepadIconModule.RegisterSetting(GamepadControls.ToolbarRight.ImageLabel, "Gamepad", "Toolbar Right");
GamepadIconModule.RegisterSetting(GamepadControls.ToolbarLeft.ImageLabel, "Gamepad", "Toolbar Left");
GamepadIconModule.RegisterSetting(ToolTip.DragEntry.ImageLabel, "Gamepad", "Jump");
GamepadIconModule.RegisterSetting(ToolTip.MenuEntry.ImageLabel, "Gamepad", "Interact/Reload");
GamepadIconModule.RegisterSetting(GamepadImage, "Gamepad", "Interact/Reload");
local u12 = TopControls.ToggleUINavigation:Clone();
u12.Name = "Crouch";
u12.Text = " - Crouch";
u12.Parent = TopControls;
GamepadIconModule.RegisterSetting(u12.ImageLabel, "Gamepad", "Crouch");
local v13 = SettingsModule.GetSetting("Gamepad", "Crouch") == "ButtonB";
TopControls.ToggleUINavigation.Text = v13 and " - Crouch / Close Menu" or " - Close Menu";
u12.Visible = not v13;
ReplicatedStorage:GetAttributeChangedSignal("Settings"):Connect(function() -- Line: 130
    -- upvalues: SettingsModule (copy), TopControls (copy), u12 (copy)
    local v14 = SettingsModule.GetSetting("Gamepad", "Crouch") == "ButtonB";
    TopControls.ToggleUINavigation.Text = v14 and " - Crouch / Close Menu" or " - Close Menu";
    u12.Visible = not v14;
end);
task.spawn(function() -- Line: 137
    -- upvalues: SettingsModule (copy), TopControls (copy), u12 (copy)
    while not SettingsModule.Settings do
        task.wait(0.5);
    end;

    local v15 = SettingsModule.GetSetting("Gamepad", "Crouch") == "ButtonB";
    TopControls.ToggleUINavigation.Text = v15 and " - Crouch / Close Menu" or " - Close Menu";
    u12.Visible = not v15;
end);

local function _() -- Line: 151
    -- upvalues: SettingsModule (copy)
    return SettingsModule.GetSetting("General", "Disable Tooltip Menu") == true;
end;

TopControls:GetPropertyChangedSignal("Visible"):Connect(function() -- Line: 154
    -- upvalues: TopControls (copy), SettingsModule (copy)
    if TopControls.Visible and SettingsModule.GetSetting("General", "Disable Tooltip Menu") == true then
        TopControls.Visible = false;
    end;
end);
local u16 = TopControls:Clone();
u16.Name = "ContextHints";

local function v18() -- Line: 142
    -- upvalues: PreferredInputController (copy), GamepadControls (copy), TeamNavigationController (copy)
    local v17;

    if PreferredInputController:GetAttribute("PreferredInput") == "Gamepad" then
        v17 = not TeamNavigationController:GetAttribute("MapOpen");
    else
        v17 = false;
    end;

    GamepadControls.Visible = v17;
end;

for _, child in u16:GetChildren() do
    if child:IsA("GuiObject") then
        child:Destroy();
    end;
end;

u16.Visible = false;
u16.Parent = GamepadControls;
local Interact = TopControls.Interact;
local u19 = nil;

local function u27(p20: string?, p21: any) -- Line: 171
    -- upvalues: u19 (ref), u16 (copy), SettingsModule (copy), TopControls (copy), Interact (copy), GamepadIconModule (copy)
    if p20 == u19 then
        return;
    end;

    u19 = p20;

    for _, child in u16:GetChildren() do
        if child:IsA("GuiObject") then
            child:Destroy();
        end;
    end;

    local v22;

    if p20 == nil then
        v22 = false;
    else
        local v23 = SettingsModule.GetSetting("General", "Disable Tooltip Menu") == true;
        v22 = not v23;
    end;

    u16.Visible = v22;

    if not p20 then
        return;
    end;

    local v24;

    if p20 == "Knowledge" then
        v24 = TopControls.Position;
    else
        v24 = TopControls.Position + UDim2.fromScale(0, 0.3);
    end;

    u16.Position = v24;

    for i, v in p21 do
        local v25 = Interact:Clone();
        v25.Name = "Hint" .. i;
        v25.LayoutOrder = i;
        v25.Text = " - " .. v[3];
        v25.Visible = true;
        v25.Parent = u16;
        local v26 = v25:FindFirstChildWhichIsA("ImageLabel");

        if v26 and v[1] == "Setting" then
            GamepadIconModule.RegisterSetting(v26, "Gamepad", v[2]);
        elseif v26 then
            GamepadIconModule.Register(v26, v[2]);
        end;
    end;
end;

local u28 = { { "Button", "Thumbstick1", "Point At An Item (Info)" }, { "Button", "Thumbstick2", "Move The View" }, { "Button", "ButtonR2", "Zoom In" }, { "Button", "ButtonL2", "Zoom Out" }, { "Button", "DPadLeft", "Back To Inventory" }, { "Button", "ButtonB", "Close" } };

local function v35() -- Line: 200
    -- upvalues: PreferredInputController (copy), u1 (ref), u19 (ref), u16 (copy), InventoryController (copy), u27 (copy), u28 (copy)
    if PreferredInputController:GetAttribute("PreferredInput") ~= "Gamepad" or not (u1 and (u1.Parent and u1.Health > 0)) then
        if u19 == nil then
            return;
        end;

        u19 = nil;

        for _, child in u16:GetChildren() do
            if child:IsA("GuiObject") then
                child:Destroy();
            end;
        end;

        u16.Visible = false;

        return;
    end;

    if InventoryController:GetAttribute("Open") then
        if InventoryController:GetAttribute("CurOpen") == "Knowledge" then
            u27("Knowledge", u28);

            return;
        end;

        if u19 == nil then
            return;
        end;

        u19 = nil;

        for _, child in u16:GetChildren() do
            if child:IsA("GuiObject") then
                child:Destroy();
            end;
        end;

        u16.Visible = false;

        return;
    end;

    local SeatPart = u1.SeatPart;
    local v29;

    if SeatPart then
        v29 = SeatPart.Parent;
    else
        v29 = SeatPart;
    end;

    if not v29 then
        if u19 == nil then
            return;
        end;

        u19 = nil;

        for _, child in u16:GetChildren() do
            if child:IsA("GuiObject") then
                child:Destroy();
            end;
        end;

        u16.Visible = false;

        return;
    end;

    local v30 = v29:GetAttribute("Helicopter") == true;
    local v31 = v29:FindFirstChild("BoatController") ~= nil;

    if SeatPart.Name ~= "VehicleSeat" or not v30 then
        if SeatPart.Name == "VehicleSeat" and v31 then
            u27("Boat", { { "Button", "Thumbstick1", "Steer / Throttle" }, { "Setting", "Jump", "Get Out" } });

            return;
        end;

        if v30 or (v31 or v29.Parent and v29.Parent:GetAttribute("Helicopter") == true) then
            u27("Passenger", { { "Setting", "Jump", "Get Out" } });

            return;
        end;

        if u19 == nil then
            return;
        end;

        u19 = nil;

        for _, child in u16:GetChildren() do
            if child:IsA("GuiObject") then
                child:Destroy();
            end;
        end;

        u16.Visible = false;

        return;
    end;

    local Events = v29:FindFirstChild("Events");
    local v32;

    if Events then
        v32 = Events:FindFirstChild("Weapons");
    else
        v32 = Events;
    end;

    local v33 = { { "Button", "Thumbstick1", "Up / Down, Turn" }, { "Button", "Thumbstick2", "Pitch / Roll" } };
    local v34 = "Heli";

    if v32 then
        table.insert(v33, { "Button", "ButtonR2", "Fire" });
        table.insert(v33, { "Button", "ButtonY", "Swap Weapons (HOLD = LIST)" });
        v34 = v34 .. "Armed";
    end;

    if v32 or Events and Events:FindFirstChild("Lights") then
        table.insert(v33, { "Setting", "Use Attachment", "Landing Light" });
        v34 = v34 .. "Light";
    end;

    if v29.Name == "Salvaged Flycopter" then
        table.insert(v33, { "Setting", "Crouch", "Drive On The Ground (HOLD)" });
        v34 = v34 .. "Drive";
    end;

    table.insert(v33, { "Setting", "Jump", "Get Out" });
    u27(v34, v33);
end;

u1:GetPropertyChangedSignal("SeatPart"):Connect(v35);
InventoryController:GetAttributeChangedSignal("Open"):Connect(v35);
InventoryController:GetAttributeChangedSignal("CurOpen"):Connect(v35);
PreferredInputController:GetAttributeChangedSignal("PreferredInput"):Connect(v35);
u1.Died:Connect(v35);
task.defer(v35);
local K = Enum.KeyCode.K;
local v36 = {
    { "Open Inventory", "Open Inventory" },
    { "Open Crafting", "Open Crafting" },
    { "Interact", "Interact" },
    { "Crouch", "Crouch" },
    {
        "Hotbar",
        Enum.KeyCode.One,
        Enum.KeyCode.Six,
        "→"
    },
    { "Open Map", "Open Map" },
    { "Open Settings", Enum.KeyCode.P },
    { "Free Look", "Free Look" }
};
local u37 = {
    Image = "rbxasset://textures/ui/Controls/key_single@2x.png",
    Height = 60,
    Joiner = 0.8,
    Mouse = 0.75,
    Scale = 0.7,
    HeldRows = 7,
    MouseLeft = "MB1",
    CloseEdge = Color3.fromRGB(241, 72, 72)
};
local Toolbar = Main:WaitForChild("Toolbar");
local u38 = game:GetService("GuiService"):IsTenFootInterface();
local EquipController = script_Parent:WaitForChild("EquipController");
local BuildController = script_Parent:WaitForChild("BuildController");
local InteractController = script_Parent:WaitForChild("InteractController");
local Items = require(Modules:WaitForChild("Items"));
local ToolInfo = require(Modules:WaitForChild("ToolInfo"));
local u39 = TopControls:Clone();
u39.Name = "KeyboardControls";
local u40 = {
    LeftShift = "Shift",
    RightShift = "Shift",
    LeftControl = "Ctrl",
    RightControl = "Ctrl",
    LeftAlt = "Alt",
    RightAlt = "Alt",
    Return = "Enter",
    Space = "Space",
    Tab = "Tab",
    Backspace = "Back",
    CapsLock = "Caps",
    Escape = "Esc"
};

for _, child in u39:GetChildren() do
    if child:IsA("GuiObject") then
        child:Destroy();
    end;
end;

u39.AnchorPoint = Vector2.zero;
u39.Position = TopControls.Position - UDim2.fromScale(TopControls.AnchorPoint.X * TopControls.Size.X.Scale + Interact.ImageLabel.Size.X.Scale * Interact.Size.X.Scale * TopControls.Size.X.Scale, TopControls.AnchorPoint.Y * TopControls.Size.Y.Scale);
u39.Size = UDim2.fromScale(TopControls.Size.X.Scale * u37.Scale, TopControls.Size.Y.Scale * u37.Scale);
u39.ZIndex = GamepadControls.ZIndex;
u39.Visible = false;
u39.Parent = Main;
local u41 = {};

local function u45(p42: string, p43: userdata, p44: number) -- Line: 301
    -- upvalues: Interact (copy)
    local TextLabel = Instance.new("TextLabel");
    TextLabel.Name = p42;
    TextLabel.BackgroundTransparency = 1;
    TextLabel.FontFace = Font.new(Interact.FontFace.Family, Enum.FontWeight.Bold);
    TextLabel.TextColor3 = Color3.new(1, 1, 1);
    TextLabel.TextStrokeTransparency = Interact.TextStrokeTransparency;
    TextLabel.TextScaled = true;
    TextLabel.ZIndex = p44;
    TextLabel.Parent = p43;

    return TextLabel;
end;

local function _(p46: userdata, p47: number) -- Line: 313
    local Frame = Instance.new("Frame");
    Frame.BackgroundColor3 = Color3.new(1, 1, 1);
    Frame.BorderSizePixel = 0;
    Frame.ZIndex = p47;
    Frame.Parent = p46;

    return Frame;
end;

local function _(p48, p49) -- Line: 385
    p48.Spec = p49;
    p48.Row.Visible = p49 ~= nil;

    if not p49 then
        return;
    end;

    p48.Row.Text = " - " .. p49[1];
    p48.Joiner.Text = p49[4] or "";
end;

local function v60(p50: number, p51: number, p52: boolean) -- Line: 324
    -- upvalues: Interact (copy), u37 (copy), u45 (copy), GamepadIconModule (copy), u39 (copy), u41 (copy)
    local v53 = Interact:Clone();
    v53:FindFirstChildWhichIsA("ImageLabel"):Destroy();
    v53.Name = "Hint" .. p50;
    v53.LayoutOrder = p50;
    v53.TextSize = math.round(Interact.TextSize * u37.Scale);
    v53.Visible = false;
    local v54 = {
        Row = v53,
        Pad = Instance.new("UIPadding"),
        Keys = Instance.new("Frame"),
        Slots = {}
    };
    v54.Pad.Parent = v53;
    v54.Keys.Name = "Keys";
    v54.Keys.BackgroundTransparency = 1;
    v54.Keys.AnchorPoint = Vector2.new(1, 0.5);
    v54.Keys.Position = UDim2.fromScale(0, 0.5);
    v54.Keys.SizeConstraint = Enum.SizeConstraint.RelativeYY;
    v54.Keys.Parent = v53;
    v54.Joiner = u45("Joiner", v54.Keys, v53.ZIndex);

    for i = 1, p51 do
        local v55 = {
            Cap = Instance.new("ImageLabel")
        };
        v55.Cap.Name = "Key";
        v55.Cap.BackgroundTransparency = 1;
        v55.Cap.Image = u37.Image;
        v55.Cap.ScaleType = Enum.ScaleType.Slice;
        v55.Cap.SliceCenter = Rect.new(18, 18, 38, 42);
        v55.Cap.ZIndex = v53.ZIndex;
        v55.Cap.Parent = v54.Keys;
        GamepadIconModule.Outline(v55.Cap);
        v55.Label = u45("KeyText", v55.Cap, v55.Cap.ZIndex + 2);
        v55.Label.AnchorPoint = Vector2.new(0.5, 0.5);
        v55.Label.Position = UDim2.fromScale(0.5, 0.5);
        v55.Label.Size = UDim2.fromScale(0.78, 0.6);

        if p52 then
            v55.Mouse = Instance.new("Frame");
            v55.Mouse.Name = "Mouse";
            v55.Mouse.BackgroundColor3 = Color3.new(0, 0, 0);
            v55.Mouse.BackgroundTransparency = 0.55;
            v55.Mouse.ZIndex = v53.ZIndex;
            v55.Mouse.Parent = v54.Keys;
            local UICorner = Instance.new("UICorner");
            UICorner.CornerRadius = UDim.new(0.5, 0);
            UICorner.Parent = v55.Mouse;
            v55.Stroke = Instance.new("UIStroke");
            v55.Stroke.Color = Color3.new(1, 1, 1);
            v55.Stroke.Parent = v55.Mouse;
            local v56 = {};
            local Mouse = v55.Mouse;
            local v57 = v53.ZIndex + 1;
            local Frame = Instance.new("Frame");
            Frame.BackgroundColor3 = Color3.new(1, 1, 1);
            Frame.BorderSizePixel = 0;
            Frame.ZIndex = v57;
            Frame.Parent = Mouse;
            local Mouse2 = v55.Mouse;
            local v58 = v53.ZIndex + 1;
            local Frame2 = Instance.new("Frame");
            Frame2.BackgroundColor3 = Color3.new(1, 1, 1);
            Frame2.BorderSizePixel = 0;
            Frame2.ZIndex = v58;
            Frame2.Parent = Mouse2;
            v56[1], v56[2] = Frame, Frame2;
            v55.Lines = v56;
            v55.Lines[1].AnchorPoint = Vector2.new(0.5, 0);
            v55.Lines[1].Position = UDim2.fromScale(0.5, 0);
            v55.Lines[2].AnchorPoint = Vector2.new(0, 0.5);
            v55.Lines[2].Position = UDim2.fromScale(0, 0.42);
            local Mouse3 = v55.Mouse;
            local v59 = v53.ZIndex + 1;
            local Frame3 = Instance.new("Frame");
            Frame3.BackgroundColor3 = Color3.new(1, 1, 1);
            Frame3.BorderSizePixel = 0;
            Frame3.ZIndex = v59;
            Frame3.Parent = Mouse3;
            v55.Button = Frame3;
            v55.Button.Size = UDim2.fromScale(0.3, 0.28);
            local UICorner2 = Instance.new("UICorner");
            UICorner2.CornerRadius = UDim.new(0.35, 0);
            UICorner2.Parent = v55.Button;
        end;

        table.insert(v54.Slots, v55);
        local _ = i;
    end;

    v53.Parent = u39;
    table.insert(u41, v54);

    return v54;
end;

for i, v in v36 do
    local v61 = v60(i, #v - 1 - (v[4] and 1 or 0), false);
    v61.Spec = v;
    v61.Row.Visible = v ~= nil;

    if v then
        v61.Row.Text = " - " .. v[1];
        v61.Joiner.Text = v[4] or "";
    end;
end;

local u62 = Interact:Clone();
u62:FindFirstChildWhichIsA("ImageLabel"):Destroy();
u62.Name = "HeldItem";
u62.LayoutOrder = 20;
u62.TextSize = math.round(Interact.TextSize * u37.Scale);
u62.TextTransparency = 0.2;
u62.Visible = false;
u62.Parent = u39;
local u63 = {};

for i = 1, u37.HeldRows do
    u63[i] = v60(i + 20, 2, true);
    local _ = i;
end;

local v64 = v60(99, 1, false);
local v65 = { "Close Tooltips", K };
v64.Spec = v65;
v64.Row.Visible = v65 ~= nil;

if v65 then
    v64.Row.Text = " - " .. v65[1];
    v64.Joiner.Text = v65[4] or "";
end;

v64.Slots[1].Cap.ImageColor3 = u37.CloseEdge;
v64.Slots[1].Label.TextColor3 = u37.CloseEdge;

local function u69(u66) -- Line: 414
    -- upvalues: u37 (copy), SettingsModule (copy), u40 (copy), UserInputService (copy)
    if typeof(u66) == "EnumItem" then
        u66 = u66.Name;
    elseif u66 ~= u37.MouseLeft then
        u66 = SettingsModule.GetSetting("Controls", u66);
    end;

    if u66 == "MB1" or u66 == "MB2" then
        return "Mouse", u66;
    end;

    if type(u66) ~= "string" then
        return "Key", "?";
    end;

    if u40[u66] then
        return "Key", u40[u66];
    end;

    if u66:sub(1, 7) == "M.Wheel" then
        return "Key", "Wheel";
    end;

    local success, result = pcall(function() -- Line: 420
        -- upvalues: u66 (copy)
        return Enum.KeyCode[u66];
    end);
    local v67 = not (success and result) and "" or UserInputService:GetStringForKeyCode(result);
    local v68 = "Key";

    if utf8.len(v67) == 1 and v67:match("%S") then
        return v68, v67:upper();
    end;

    return v68, u66;
end;

local function u81() -- Line: 427
    -- upvalues: u41 (copy), u37 (copy), u69 (copy)
    local math_max_ret = math.max(u41[1].Row.AbsoluteSize.Y * 0.982, 1);
    local math_round_ret = math.round(math_max_ret / 16);
    local math_max_ret2 = math.max(1, math_round_ret);
    local v70 = 0;

    for _, v in u41 do
        local Spec = v.Spec;

        if Spec then
            local v71 = not Spec[4] and 0 or u37.Joiner;
            local v72 = v;

            for i, v3 in v.Slots do
                local v73 = Spec[i + 1];
                local v74, v75;

                if v73 == nil then
                    v74 = "None";
                    v75 = "";
                else
                    v74, v75 = u69(v73);
                end;

                local v76;

                if v74 == "Mouse" then
                    v76 = v3.Mouse ~= nil;
                else
                    v76 = false;
                end;

                local v77;

                if v73 == nil then
                    v77 = false;
                else
                    v77 = not v76;
                end;

                v3.Cap.Visible = v77;

                if v3.Mouse then
                    v3.Mouse.Visible = v76;
                end;

                v3.Units = 0;

                if v73 ~= nil then
                    if v76 then
                        v3.Units = u37.Mouse;
                        v3.Button.Position = UDim2.fromScale(v75 == "MB1" and 0.14 or 0.56, 0.08);
                        v3.Stroke.Thickness = math_max_ret2;
                        v3.Lines[1].Size = UDim2.new(0, math_max_ret2, 0.42, 0);
                        v3.Lines[2].Size = UDim2.new(1, 0, 0, math_max_ret2);
                    else
                        v3.Label.Text = v74 == "Mouse" and (v75 == "MB1" and "LMB" or "RMB") or v75;
                        local v78 = utf8.len(v3.Label.Text) or #v3.Label.Text;
                        v3.Units = v78 <= 1 and 1 or 0.5 + 0.38 * v78;
                        v3.Cap.SliceScale = math_max_ret / u37.Height;
                    end;

                    v71 = v71 + v3.Units;
                end;
            end;

            local v79 = 0;

            for i, v3 in v72.Slots do
                if v3.Units ~= 0 then
                    if i == 2 and Spec[4] then
                        v72.Joiner.Position = UDim2.fromScale(v79 / v71, 0);
                        v72.Joiner.Size = UDim2.fromScale(u37.Joiner / v71, 1);
                        v79 = v79 + u37.Joiner;
                    end;

                    local v80;

                    if v3.Mouse and v3.Mouse.Visible then
                        v80 = v3.Mouse;
                    else
                        v80 = v3.Cap;
                    end;

                    v80.Position = UDim2.fromScale(v79 / v71, 0);
                    v80.Size = UDim2.fromScale(v3.Units / v71, 1);
                    v79 = v79 + v3.Units;
                end;
            end;

            v72.Keys.Size = UDim2.fromScale(v71 * 0.982, 0.982);
            v70 = math.max(v70, v71);
        end;
    end;

    for _, v in u41 do
        v.Pad.PaddingLeft = UDim.new(0, (math.ceil(v70 * math_max_ret)));
    end;
end;

local u82 = {};

local function u86() -- Line: 481
    -- upvalues: u82 (copy), EquipController (copy), InventoryController (copy), Items (copy)
    u82.Name = nil;
    u82.Attachment = nil;
    local Attribute = EquipController:GetAttribute("Equipped");

    if type(Attribute) ~= "number" or Attribute <= 0 then
        return;
    end;

    local success, result = pcall(function() -- Line: 485
        -- upvalues: InventoryController (ref)
        return InventoryController.Fetch:Invoke();
    end);
    local v83 = success and (result and result.Toolbar) and result.Toolbar[Attribute];
    local v84;

    if type(v83) == "table" then
        v84 = Items[v83.ID];
    else
        v84 = false;
    end;

    if not v84 then
        return;
    end;

    u82.Name = v84.Name;

    for _, v in v83.Attachments or {} do
        local v85 = Items[v.ID];

        if v85 and (v85.AttachmentStats and v85.AttachmentStats.Toggle) then
            u82.Attachment = v85.Name == "Weapon Flashlight" and "Flashlight" or (v85.Name:find(" Lasersight") and "Laser" or nil);

            if u82.Attachment then
                break;
            end;
        end;
    end;
end;

local function u93() -- Line: 500
    -- upvalues: ViewmodelController (copy), u82 (copy), ToolInfo (copy), BuildController (copy), u37 (copy), InteractController (copy), LocalPlayer (copy)
    local u87 = {};

    local function v88(...) -- Line: 502
        -- upvalues: u87 (copy)
        table.insert(u87, { ... });
    end;

    local Attribute = ViewmodelController:GetAttribute("EquippedType");
    local v89;

    if Attribute == nil then
        v89 = nil;
    else
        v89 = u82.Name or nil;
    end;

    local v90 = v89 and ToolInfo[v89] and ToolInfo[v89].Weapon;
    local v91;

    if type(v90) == "table" and type(v90.ThrowInfo) == "table" then
        v91 = v90.ThrowInfo.Logic;
    else
        v91 = false;
    end;

    local v92 = BuildController:GetAttribute("PlacingBlueprint") == true;

    if v92 or (BuildController:GetAttribute("Equipped") or 0) ~= 0 then
        v88("Place", u37.MouseLeft);

        if v92 then
            v88("Build Menu (Hold)", "Change Building");
        end;

        if BuildController:GetAttribute("CanRotate") == true then
            v88("Rotate", "Rotate Building");
        end;
    elseif Attribute == "Gun" and ViewmodelController:GetAttribute("IsBow") == true then
        v88("Draw (Hold)", "Aim Down Sight");
        v88("Shoot", u37.MouseLeft);
    elseif Attribute == "Gun" then
        v88("Fire", u37.MouseLeft);
        v88("Aim", "Aim Down Sight");
    elseif ViewmodelController:GetAttribute("CanThrow") == true then
        v88("Swing", u37.MouseLeft);
        v88("Throw", "Aim Down Sight", u37.MouseLeft, "+");
    elseif v89 == "Hammer" then
        v88("Repair", u37.MouseLeft);

        if InteractController:GetAttribute("HammerOptions") == true then
            v88("Upgrade Menu (Hold)", "Change Building");
        end;
    elseif v91 then
        v88("Throw", u37.MouseLeft);

        if v91 == "Grenade" then
            v88("Underhand Throw", "Aim Down Sight");
        elseif v91 == "PlaceableGrenade" then
            v88("Place / Underhand Throw", "Aim Down Sight");
        end;
    elseif ViewmodelController:GetAttribute("HasPrimaryAction") == true then
        v88("Use", u37.MouseLeft);
    end;

    if InteractController:GetAttribute("HasInteractAction") == true then
        v88(Attribute == "Lock" and "Put Lock On" or "Use", u37.MouseLeft);
    end;

    if ViewmodelController:GetAttribute("CanReload") == true then
        v88("Reload", "Reload");
    end;

    if ViewmodelController:GetAttribute("CanInspect") == true and ViewmodelController:GetAttribute("Aiming") ~= true then
        v88("Inspect", "Inspect");
    end;

    if v89 and u82.Attachment then
        v88("Toggle " .. u82.Attachment, "Use Attachment");
    end;

    if LocalPlayer:GetAttribute("Armor_NVG") then
        v88("Night Vision", "Use Armor Mod");
    end;

    return u87, v89;
end;

local function u98() -- Line: 545
    -- upvalues: u93 (copy), u63 (copy), u62 (copy), u81 (copy)
    local v94, v95 = u93();

    for i, v in u63 do
        local v96 = v94[i];
        v.Spec = v96;
        v.Row.Visible = v96 ~= nil;

        if v96 then
            v.Row.Text = " - " .. v96[1];
            v.Joiner.Text = v96[4] or "";
        end;
    end;

    u62.Text = string.upper(v95 or "");
    local v97;

    if #v94 > 0 then
        v97 = v95 ~= nil;
    else
        v97 = false;
    end;

    u62.Visible = v97;
    u81();
end;

local function u101() -- Line: 555
    -- upvalues: u38 (copy), PreferredInputController (copy), Toolbar (copy), InventoryController (copy), TeamNavigationController (copy), SettingsModule (copy)
    local v99 = not u38;

    if v99 then
        if PreferredInputController:GetAttribute("PreferredInput") == "KeyboardAndMouse" then
            v99 = Toolbar.Visible and not (InventoryController:GetAttribute("Open") or TeamNavigationController:GetAttribute("MapOpen"));

            if v99 then
                local v100 = SettingsModule.GetSetting("General", "Disable Tooltip Menu") == true;
                v99 = not v100;
            end;
        else
            v99 = false;
        end;
    end;

    return v99;
end;

local function v103() -- Line: 560
    -- upvalues: u39 (copy), u101 (copy), PreferredInputController (copy)
    local v102 = u101() and PreferredInputController:GetAttribute("KeyboardHintsHidden") ~= true;
    u39.Visible = v102;
end;

UserInputService.InputBegan:Connect(function(p104, p105) -- Line: 563
    -- upvalues: K (copy), UserInputService (copy), SettingsModule (copy), u1 (ref), u101 (copy), PreferredInputController (copy)
    if p104.KeyCode ~= K or (p105 or UserInputService:GetFocusedTextBox()) then
        return;
    end;

    if SettingsModule.MainMenuOpen() or (u1:GetAttribute("Sleeping") == true or not u101()) then
        return;
    end;

    PreferredInputController:SetAttribute("KeyboardHintsHidden", PreferredInputController:GetAttribute("KeyboardHintsHidden") ~= true);
end);
PreferredInputController.AttributeChanged:Connect(function(p106) -- Line: 568
    -- upvalues: u39 (copy), u101 (copy), PreferredInputController (copy)
    if p106 == "PreferredInput" or p106 == "KeyboardHintsHidden" then
        local v107 = u101() and PreferredInputController:GetAttribute("KeyboardHintsHidden") ~= true;
        u39.Visible = v107;
    end;
end);
Toolbar:GetPropertyChangedSignal("Visible"):Connect(v103);
InventoryController:GetAttributeChangedSignal("Open"):Connect(function() -- Line: 572
    -- upvalues: u39 (copy), u101 (copy), PreferredInputController (copy), InventoryController (copy), u86 (copy), u98 (copy)
    local v108 = u101() and PreferredInputController:GetAttribute("KeyboardHintsHidden") ~= true;
    u39.Visible = v108;

    if not InventoryController:GetAttribute("Open") then
        u86();
        u98();
    end;
end);
TeamNavigationController:GetAttributeChangedSignal("MapOpen"):Connect(v103);
u39:GetPropertyChangedSignal("AbsoluteSize"):Connect(u81);

local function v113() -- Line: 583
    -- upvalues: u81 (copy), u39 (copy), u101 (copy), PreferredInputController (copy), SettingsModule (copy), TopControls (copy), InventoryController (copy), u16 (copy), u19 (ref)
    u81();
    local v109 = u101() and PreferredInputController:GetAttribute("KeyboardHintsHidden") ~= true;
    u39.Visible = v109;
    local v110 = SettingsModule.GetSetting("General", "Disable Tooltip Menu") == true;
    local v111 = not v110 and not InventoryController:GetAttribute("Open");
    TopControls.Visible = v111;
    local v112;

    if u19 == nil then
        v112 = false;
    else
        v112 = not v110;
    end;

    u16.Visible = v112;
end;

ReplicatedStorage:GetAttributeChangedSignal("Settings"):Connect(v113);
local u114 = {
    Equipped = true,
    EquippedType = true,
    IsBow = true,
    CanReload = true,
    CanThrow = true,
    CanInspect = true,
    HasPrimaryAction = true,
    Aiming = true,
    PlacingBlueprint = true,
    CanRotate = true,
    HammerOptions = true,
    HasInteractAction = true
};

local function v116(p115: string) -- Line: 595
    -- upvalues: u114 (copy), u86 (copy), u98 (copy)
    if not u114[p115] then
        return;
    end;

    if p115 == "EquippedType" then
        u86();
    end;

    u98();
end;

ViewmodelController.AttributeChanged:Connect(v116);
BuildController.AttributeChanged:Connect(v116);
InteractController.AttributeChanged:Connect(v116);
EquipController:GetAttributeChangedSignal("Equipped"):Connect(function() -- Line: 603
    -- upvalues: u86 (copy), u98 (copy)
    u86();
    u98();
end);
LocalPlayer:GetAttributeChangedSignal("Armor_NVG"):Connect(u98);
task.spawn(function() -- Line: 608
    -- upvalues: SettingsModule (copy), u86 (copy), u98 (copy), u81 (copy), u39 (copy), u101 (copy), PreferredInputController (copy), TopControls (copy), InventoryController (copy), u16 (copy), u19 (ref)
    while not SettingsModule.Settings do
        task.wait(0.5);
    end;

    u86();
    u98();
    u81();
    local v117 = u101() and PreferredInputController:GetAttribute("KeyboardHintsHidden") ~= true;
    u39.Visible = v117;
    local v118 = SettingsModule.GetSetting("General", "Disable Tooltip Menu") == true;
    local v119 = not v118 and not InventoryController:GetAttribute("Open");
    TopControls.Visible = v119;
    local v120;

    if u19 == nil then
        v120 = false;
    else
        v120 = not v118;
    end;

    u16.Visible = v120;
end);
local v121 = u101() and PreferredInputController:GetAttribute("KeyboardHintsHidden") ~= true;
u39.Visible = v121;

local function u140() -- Line: 616
    -- upvalues: u10 (copy), u1 (ref), PreferredInputController (copy), InventoryController (copy), WheelController (copy), TeamNavigationController (copy), Codelock (copy), SettingsModule (copy), ChatController (copy), u9 (ref), u7 (ref), ViewmodelController (copy), WaterController (copy), u11 (ref), LocalPlayer (copy), u3 (ref)
    local v122 = "";
    local Forward = u10.Forward;
    local Backward = u10.Backward;

    if Forward and not Backward then
        v122 = v122 .. "Forward";
    elseif Backward and not Forward then
        v122 = v122 .. "Backward";
    end;

    if u10.Left and not u10.Right then
        v122 = v122 .. "Left";
    elseif u10.Right and not u10.Left then
        v122 = v122 .. "Right";
    end;

    local v123 = u1.SeatPart ~= nil;
    local v124 = u1:GetAttribute("Sleeping") == true;
    local v125 = PreferredInputController:GetAttribute("PreferredInput") == "Gamepad";
    local v126 = InventoryController:GetAttribute("Open") and v125;
    local v127 = WheelController:GetAttribute("Open") and v125;
    local v128 = TeamNavigationController:GetAttribute("MapOpen") and v125;
    local v129 = Codelock.Visible and v125;
    local v130 = SettingsModule.MainMenuOpen() and v125;
    local v131 = ChatController:GetAttribute("Typing") and v125;
    local v132 = (v126 or (v127 or (v128 or (v129 or (v130 or v131))))) and true or false;

    if script:GetAttribute("FreezeMoveInput") ~= v132 then
        script:SetAttribute("FreezeMoveInput", v132);
    end;

    local v133 = v132 and "" or ((v123 or v124) and "" or v122);
    local v134;

    if v125 or PreferredInputController:GetAttribute("PreferredInput") == "Touch" then
        v134 = u9;
    else
        v134 = v133 == "Forward";
    end;

    if u10.Sprint then
        u7 = true;
    elseif not v134 then
        u7 = false;
    end;

    local Attribute = ViewmodelController:GetAttribute("Aiming");
    local Attribute2 = ViewmodelController:GetAttribute("Using");
    local Attribute3 = WaterController:GetAttribute("IsSwim");
    local v135 = (u11 or u10.Crouch) and (not (v123 or v124) and not Attribute3);
    v134 = u7;

    if v134 then
        if v134 then
            local v136 = v123 or (v135 or (Attribute or (Attribute2 and not ViewmodelController:GetAttribute("CanUse") or (Attribute3 or script:GetAttribute("IsClimbing")))));
            v134 = not v136;
        end;
    end;

    local v137 = (u1:GetAttribute("DamageConnections") or 0) > 0;
    script:SetAttribute("Direction", v133);
    script:SetAttribute("IsSprint", v134);
    script:SetAttribute("IsCrouch", v135);
    script:SetAttribute("IsSlowed", v137);
    script:SetAttribute("SprintInput", u10.Sprint);
    script:SetAttribute("CrouchInput", u10.Crouch);
    u1.WalkSpeed = ((v126 or (v127 or (v128 or (v129 or (v130 or v131))))) and 0 or (u1:GetAttribute("Downed") and 0 or (v135 and 6.5 or (v134 and 18 or 11)) * (Attribute and 0.8 or 1) * (v137 and 0.3 or 1)) * (ViewmodelController:GetAttribute("SReduction") or 1) * (LocalPlayer:GetAttribute("Armor_HasFlippers") and (Attribute3 and 1.5 or 0.5) or 1)) * (WaterController:GetAttribute("SpeedMult") or 1);
    u1.HipHeight = v135 and 1.1 or 1.6;
    u1.MaxSlopeAngle = Attribute3 and 80 or 60;
    local v138;

    if v137 then
        v138 = 0;
    else
        local v139 = WaterController:GetAttribute("JumpMult") or 1;
        v138 = math.clamp(v139, 0, 1) * 3.25;
    end;

    u1.JumpHeight = v138;
    u3.Size = Vector3.new(2, v135 and 2.1 or 2.5, 2);
end;

local function u146() -- Line: 733
    -- upvalues: PreferredInputController (copy), ControlModule (copy), u10 (copy), u9 (ref), SettingsModule (copy), u7 (ref), u140 (copy)
    if PreferredInputController:GetAttribute("PreferredInput") ~= "Touch" then
        return;
    end;

    local MoveVector = ControlModule:GetMoveVector();
    local X = MoveVector.X;
    local v141 = -MoveVector.Z;
    local v142 = PreferredInputController:GetAttribute("JoystickDeadzone") or 0.225;
    local v143 = false;

    for i, v in {
        Forward = v142 < v141,
        Backward = v141 < -v142,
        Right = v142 < X,
        Left = X < -v142
    } do
        if u10[i] ~= v then
            u10[i] = v;
            v143 = true;
        end;
    end;

    local v144;

    if v142 < v141 then
        v144 = math.abs(X) <= math.max(v142, v141 * 0.6248693519093275);
    else
        v144 = false;
    end;

    if v144 ~= u9 then
        u9 = v144;
        v143 = true;
    end;

    if SettingsModule.GetSetting("Mobile", "Joystick Sprint") ~= false then
        local ActiveController = ControlModule:GetActiveController();
        local v145 = ActiveController and ActiveController.pushFraction or 0;

        if v144 then
            if MoveVector.Magnitude > 0 then
                v144 = v145 >= 0.95;
            else
                v144 = false;
            end;
        end;

        if v144 ~= (u10.Sprint == true) then
            u10.Sprint = v144;

            if v144 then
                v143 = true;
            else
                u7 = false;
                v143 = true;
            end;
        end;
    end;

    if v143 then
        u140();
    end;
end;

UserInputService.InputChanged:Connect(function(p147: userdata) -- Line: 692
    -- upvalues: PreferredInputController (copy), u10 (copy), u9 (ref), u140 (copy)
    if PreferredInputController:GetAttribute("PreferredInput") ~= "Gamepad" then
        return;
    end;

    if p147.UserInputType ~= Enum.UserInputType.Gamepad1 then
        return;
    end;

    if p147.KeyCode ~= Enum.KeyCode.Thumbstick1 then
        return;
    end;

    local Position = p147.Position;
    local X = Position.X;
    local Y = Position.Y;
    local v148 = PreferredInputController:GetAttribute("JoystickDeadzone") or 0.225;
    local v149 = false;

    for i, v in {
        Forward = v148 < Y,
        Backward = Y < -v148,
        Right = v148 < X,
        Left = X < -v148
    } do
        if u10[i] ~= v then
            u10[i] = v;
            v149 = true;
        end;
    end;

    local v150;

    if v148 < Y then
        v150 = math.abs(X) <= math.max(v148, Y * 0.4663076581549986);
    else
        v150 = false;
    end;

    if v150 ~= u9 then
        u9 = v150;
        v149 = true;
    end;

    if v149 then
        u140();
    end;
end);
UserInputService.InputBegan:Connect(function(p151) -- Line: 779
    -- upvalues: SettingsModule (copy), u1 (ref), PreferredInputController (copy), TeamNavigationController (copy), Codelock (copy), InventoryController (copy), UserInputService (copy), u10 (copy), ChatController (copy), u140 (copy)
    if SettingsModule.MainMenuOpen() then
        return;
    end;

    if u1:GetAttribute("Sleeping") == true then
        return;
    end;

    if PreferredInputController:GetAttribute("PreferredInput") == "Gamepad" then
        local v152 = TeamNavigationController:GetAttribute("MapOpen") or tick() - (TeamNavigationController:GetAttribute("MapClosedTick") or 0) < 0.15;
        local v153 = Codelock and Codelock.Visible;

        if InventoryController:GetAttribute("Open") or (v152 or (v153 or tick() - (InventoryController:GetAttribute("ClosedTick") or 0) < 0.15)) then
            return;
        end;
    end;

    local UserInputType = p151.UserInputType;
    local FocusedTextBox = UserInputService:GetFocusedTextBox();

    if not (UserInputType ~= Enum.UserInputType.Keyboard and UserInputType ~= Enum.UserInputType.Gamepad1 or FocusedTextBox) then
        local Name = p151.KeyCode.Name;
        local v154 = false;

        if Name == SettingsModule.GetSetting("Controls", "Move Forward") then
            u10.Forward = true;
            v154 = true;
        elseif Name == SettingsModule.GetSetting("Controls", "Move Backward") then
            u10.Backward = true;
            v154 = true;
        elseif Name == SettingsModule.GetSetting("Controls", "Move Right") then
            u10.Right = true;
            v154 = true;
        elseif Name == SettingsModule.GetSetting("Controls", "Move Left") then
            u10.Left = true;
            v154 = true;
        elseif Name == SettingsModule.GetSetting("Controls", "Sprint") then
            u10.Sprint = not SettingsModule.GetSetting("Controls", "Toggle Sprint") and true or not u10.Sprint;
            v154 = true;
        elseif Name == SettingsModule.GetSetting("Controls", "Crouch") then
            u10.Crouch = not SettingsModule.GetSetting("Controls", "Toggle Crouch") and true or not u10.Crouch;
            v154 = true;
        elseif Name == SettingsModule.GetSetting("Gamepad", "Sprint") then
            u10.Sprint = not SettingsModule.GetSetting("Gamepad", "Toggle Sprint") and true or not u10.Sprint;
            v154 = true;
        elseif Name == SettingsModule.GetSetting("Gamepad", "Crouch") and not ChatController:GetAttribute("Typing") then
            u10.Crouch = not SettingsModule.GetSetting("Gamepad", "Toggle Crouch") and true or not u10.Crouch;
            v154 = true;
        end;

        if not v154 then
            return;
        end;

        u140();
    end;
end);
UserInputService.InputEnded:Connect(function(p155) -- Line: 821
    -- upvalues: PreferredInputController (copy), TeamNavigationController (copy), Codelock (copy), InventoryController (copy), UserInputService (copy), u10 (copy), u9 (ref), SettingsModule (copy), u140 (copy)
    if PreferredInputController:GetAttribute("PreferredInput") == "Gamepad" then
        local v156 = TeamNavigationController:GetAttribute("MapOpen") or tick() - (TeamNavigationController:GetAttribute("MapClosedTick") or 0) < 0.15;
        local v157 = Codelock and Codelock.Visible;

        if InventoryController:GetAttribute("Open") or (v156 or (v157 or tick() - (InventoryController:GetAttribute("ClosedTick") or 0) < 0.15)) then
            return;
        end;
    end;

    local UserInputType = p155.UserInputType;
    local FocusedTextBox = UserInputService:GetFocusedTextBox();

    if not (UserInputType ~= Enum.UserInputType.Keyboard and UserInputType ~= Enum.UserInputType.Gamepad1 or FocusedTextBox) then
        local Name = p155.KeyCode.Name;
        local v158 = false;

        if p155.KeyCode == Enum.KeyCode.Thumbstick1 and PreferredInputController:GetAttribute("PreferredInput") == "Gamepad" then
            u10.Forward = false;
            u10.Backward = false;
            u10.Right = false;
            u10.Left = false;
            u9 = false;
            v158 = true;
        elseif Name == SettingsModule.GetSetting("Controls", "Move Forward") then
            u10.Forward = false;
            v158 = true;
        elseif Name == SettingsModule.GetSetting("Controls", "Move Backward") then
            u10.Backward = false;
            v158 = true;
        elseif Name == SettingsModule.GetSetting("Controls", "Move Right") then
            u10.Right = false;
            v158 = true;
        elseif Name == SettingsModule.GetSetting("Controls", "Move Left") then
            u10.Left = false;
            v158 = true;
        elseif Name == SettingsModule.GetSetting("Controls", "Sprint") and not SettingsModule.GetSetting("Controls", "Toggle Sprint") then
            u10.Sprint = false;
            v158 = true;
        elseif Name == SettingsModule.GetSetting("Controls", "Crouch") and not SettingsModule.GetSetting("Controls", "Toggle Crouch") then
            u10.Crouch = false;
            v158 = true;
        elseif Name == SettingsModule.GetSetting("Gamepad", "Sprint") and not SettingsModule.GetSetting("Gamepad", "Toggle Sprint") then
            u10.Sprint = false;
            v158 = true;
        elseif Name == SettingsModule.GetSetting("Gamepad", "Crouch") and not SettingsModule.GetSetting("Gamepad", "Toggle Crouch") then
            u10.Crouch = false;
            v158 = true;
        end;

        if not v158 then
            return;
        end;

        u140();
    end;
end);
ViewmodelController.AttributeChanged:Connect(function(p159) -- Line: 870
    -- upvalues: u140 (copy)
    if p159 ~= "Aiming" and (p159 ~= "Using" and (p159 ~= "SReduction" and p159 ~= "CanUse")) then
        return;
    end;

    u140();
end);
u1.AttributeChanged:Connect(function(p160) -- Line: 876
    -- upvalues: u140 (copy)
    if p160 ~= "DamageConnections" then
        return;
    end;

    u140();
end);
u1:GetPropertyChangedSignal("SeatPart"):Connect(u140);
u1.StateChanged:Connect(function(p161, p162) -- Line: 881
    -- upvalues: u140 (copy)
    local Attribute = script:GetAttribute("IsClimbing");

    if p161 == Enum.HumanoidStateType.Climbing or p162 ~= Enum.HumanoidStateType.Climbing then
        script:SetAttribute("IsClimbing", false);

        if Attribute then
            u140();
        end;

        return;
    end;

    script:SetAttribute("IsClimbing", true);

    if not Attribute then
        u140();
    end;
end);
UserInputService.TextBoxFocusReleased:Connect(function(p163) -- Line: 895
    -- upvalues: u10 (copy), PreferredInputController (copy), SettingsModule (copy), u140 (copy)
    task.wait();
    u10.Forward = false;
    u10.Backward = false;
    u10.Right = false;
    u10.Left = false;

    if PreferredInputController:GetAttribute("PreferredInput") ~= "Touch" and not SettingsModule.GetSetting("Controls", "Toggle Sprint") then
        u10.Sprint = false;
    end;

    if not SettingsModule.GetSetting("Controls", "Toggle Crouch") then
        u10.Crouch = false;
    end;

    u140();
end);
PreferredInputController.AttributeChanged:Connect(v18);

local function v164() -- Line: 917
    -- upvalues: RunService (copy), PreferredInputController (copy), u146 (copy)
    pcall(function() -- Line: 918
        -- upvalues: RunService (ref)
        RunService:UnbindFromRenderStep("StateControllerTouchMovement");
    end);

    if PreferredInputController:GetAttribute("PreferredInput") ~= "Touch" then
        return;
    end;

    RunService:BindToRenderStep("StateControllerTouchMovement", Enum.RenderPriority.Input.Value, u146);
end;

PreferredInputController:GetAttributeChangedSignal("PreferredInput"):Connect(v164);
v164();
script:WaitForChild("MobileSprint").Event:Connect(function(p165) -- Line: 928
    -- upvalues: SettingsModule (copy), u10 (copy), u7 (ref), u140 (copy)
    if SettingsModule.MainMenuOpen() or not p165 then
        return;
    end;

    u10.Sprint = not u10.Sprint;

    if not u10.Sprint then
        u7 = false;
    end;

    u140();
end);
script:WaitForChild("MobileCrouch").Event:Connect(function(p166) -- Line: 941
    -- upvalues: SettingsModule (copy), u10 (copy), u140 (copy)
    if SettingsModule.MainMenuOpen() or not p166 then
        return;
    end;

    u10.Crouch = not u10.Crouch;
    u140();
end);
TeamNavigationController:GetAttributeChangedSignal("MapOpen"):Connect(v18);
InventoryController:GetAttributeChangedSignal("Open"):Connect(u140);
WheelController:GetAttributeChangedSignal("Open"):Connect(u140);
TeamNavigationController:GetAttributeChangedSignal("MapOpen"):Connect(u140);
Codelock:GetPropertyChangedSignal("Visible"):Connect(u140);
ChatController:GetAttributeChangedSignal("Typing"):Connect(u140);
WaterController:GetAttributeChangedSignal("SpeedMult"):Connect(u140);
WaterController:GetAttributeChangedSignal("IsSwim"):Connect(u140);
WaterController:GetAttributeChangedSignal("JumpMult"):Connect(u140);
task.spawn(function() -- Line: 960
    -- upvalues: LocalPlayer (copy), u140 (copy)
    local MainMenu = LocalPlayer:WaitForChild("PlayerGui"):WaitForChild("MainMenu", 10);

    if MainMenu then
        MainMenu:GetPropertyChangedSignal("Enabled"):Connect(u140);
    end;
end);
local u167 = nil;
u1.Seated:Connect(function(p168, u169) -- Line: 970
    -- upvalues: u167 (ref), RunService (copy), UserInputService (copy), PreferredInputController (copy)
    if u167 then
        u167:Disconnect();
        u167 = nil;
    end;

    if not (p168 and (u169 and u169:IsA("VehicleSeat"))) then
        return;
    end;

    local v170 = u169.Parent and u169.Parent:FindFirstChild("BoatController");

    if not v170 then
        return;
    end;

    u167 = RunService.Heartbeat:Connect(function() -- Line: 975
        -- upvalues: u169 (copy), u167 (ref), UserInputService (ref), PreferredInputController (ref)
        if not (u169 and (u169.Parent and u169.Occupant)) then
            u169:SetAttribute("GamepadSteer", nil);
            u169:SetAttribute("GamepadThrottle", nil);

            if u167 then
                u167:Disconnect();
                u167 = nil;
            end;

            return;
        end;

        local u171 = 0;
        local u172 = 0;
        pcall(function() -- Line: 983
            -- upvalues: UserInputService (ref), PreferredInputController (ref), u171 (ref), u172 (ref)
            for _, v in UserInputService:GetGamepadState(Enum.UserInputType.Gamepad1) do
                if v.KeyCode == Enum.KeyCode.Thumbstick1 then
                    local X = v.Position.X;
                    local Y = v.Position.Y;

                    if math.abs(X) > (PreferredInputController:GetAttribute("JoystickDeadzone") or 0.225) then
                        u171 = X;
                    end;

                    if math.abs(Y) > (PreferredInputController:GetAttribute("JoystickDeadzone") or 0.225) then
                        u172 = Y;

                        return;
                    end;

                    break;
                end;
            end;
        end);
        u169:SetAttribute("GamepadSteer", u171);
        u169:SetAttribute("GamepadThrottle", u172);
    end);
end);
local u173 = {
    script_Parent,
    VFX,
    Drops,
    Animals,
    Plants
};
local RaycastParams_new_ret = RaycastParams.new();
RaycastParams_new_ret.FilterType = Enum.RaycastFilterType.Exclude;
RaycastParams_new_ret.IgnoreWater = true;
local Values = ReplicatedStorage:WaitForChild("Values");

local function EnvironmentFolders() -- Line: 1010
    local v174 = {};

    for _, v in { "Trees", "Vegetation", "Nodes" } do
        local v175 = workspace:FindFirstChild(v);

        if v175 then
            table.insert(v174, v175);
        end;
    end;

    return v174;
end;

local function IsEnvironment(p176: userdata) -- Line: 1018
    -- upvalues: EnvironmentFolders (copy)
    if p176.Name == "LeafPart" or p176.Name == "Main" and (p176.Parent and p176.Parent:FindFirstChild("LeafPart")) then
        return true;
    end;

    for _, v in EnvironmentFolders() do
        if p176:IsDescendantOf(v) then
            return true;
        end;
    end;

    return false;
end;

local function v184(p177: vector, p178: vector, p179: boolean?) -- Line: 1027
    -- upvalues: RaycastParams_new_ret (copy), u173 (copy), EnvironmentFolders (copy), Values (copy), u6 (copy), IsEnvironment (copy)
    RaycastParams_new_ret.FilterDescendantsInstances = u173;

    if p179 then
        RaycastParams_new_ret:AddToFilter((EnvironmentFolders()));
    end;

    local Loading = Values:FindFirstChild("Loading");
    local v180 = Loading and Loading.Value and 50 or 250;
    local v181 = p177 + p178;

    for i = 1, v180 do
        local v182 = workspace:Raycast(p177, v181 - p177, RaycastParams_new_ret);

        if not v182 then
            return nil, v181;
        end;

        local v183 = u6(v182.Instance) or p179 and IsEnvironment(v182.Instance) and v182.Instance;

        if not v183 or v180 <= i then
            return v182.Instance, v182.Position;
        end;

        RaycastParams_new_ret:AddToFilter(v183);
        p177 = v182.Position - (v181 - p177).Unit * 0.2;
        local _ = i;
    end;

    return nil, v181;
end;

while task.wait(0.03333333333333333) and (u3 and u3.Parent) do
    local v185 = script:GetAttribute("IsCrouch") and 2.6 or 1.7;
    local Position = u3.Position;
    local v186, v187 = v184(Position, Vector3.new(0, 100, 0));
    local v188;

    if v186 == nil or v186.Parent == nil then
        v188 = false;
    else
        v188 = v186.CanCollide or v186.Transparency < 1;
    end;

    local v189;

    if v188 and IsEnvironment(v186) then
        local v190 = v184(Position, Vector3.new(0, 100, 0), true);

        if v190 == nil or v190.Parent == nil then
            v189 = false;
        else
            v189 = v190.CanCollide or v190.Transparency < 1;
        end;
    else
        v189 = v188;
    end;

    if v189 == v8 then
        v189 = v8;
    else
        WeatherController:SetAttribute("BelowCeiling", v189);
    end;

    if v188 then
        v188 = v187.Y - Position.Y <= v185;
    end;

    if v188 ~= u11 then
        u11 = v188;
        u140();
    end;

    if tick() - v5 >= 0.4 and (v2 and v2.Parent) then
        v5 = tick();
        local v191 = Region3.new(v2.Position - 0.5 * v2.Size - Vector3.new(0, 3, 0), v2.Position + 0.5 * v2.Size - Vector3.new(0, 3, 0)):ExpandToGrid(4);
        local v192, _ = workspace.Terrain:ReadVoxels(v191, 4);

        if v192[1][1][1] == Enum.Material.Water then
            script:SetAttribute("IsWater", true);
        else
            script:SetAttribute("IsWater", false);
        end;
    end;

    v8 = v189;
end;