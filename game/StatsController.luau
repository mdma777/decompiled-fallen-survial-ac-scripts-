-- ReplicatedStorage.CharacterScripts.StatsController
-- Decompiled with Potassium's decompiler.

local Players = game:GetService("Players");
local ReplicatedStorage = game:GetService("ReplicatedStorage");
game:GetService("UserInputService");
game:GetService("RunService");
local Lighting = game:GetService("Lighting");
local Modules = ReplicatedStorage:WaitForChild("Modules");
require(Modules:WaitForChild("Items"));
local TweenUtil = require(Modules:WaitForChild("TweenUtil"));
local NumberUtil = require(Modules:WaitForChild("NumberUtil"));
local StatusClass = require(Modules:WaitForChild("StatusClass"));
require(Modules:WaitForChild("RaycastUtil"));
local ViewportModule = require(Modules:WaitForChild("ViewportModule"));
local MobileModule = require(Modules:WaitForChild("MobileModule"));
local SettingsModule = require(Modules:WaitForChild("SettingsModule"));
local v1 = require(Modules:WaitForChild("AssetContainer"))();
local Blur = Lighting:WaitForChild("Blur");
local ColorCorrection = Lighting:WaitForChild("ColorCorrection");
local Color3_fromRGB_ret = Color3.fromRGB(255, 165, 150);
local Color3_fromRGB_ret2 = Color3.fromRGB(255, 226, 226);
local SunriseTint = game:GetService("ReplicatedStorage"):WaitForChild("Values"):WaitForChild("SunriseTint");
local Color3_fromRGB_ret3 = Color3.fromRGB(255, 222, 205);
local SunsetTint = game:GetService("ReplicatedStorage"):WaitForChild("Values"):WaitForChild("SunsetTint");
local Radiation = script:WaitForChild("Radiation");
local CraftUpdate = script:WaitForChild("CraftUpdate");
local LocalPlayer = Players.LocalPlayer;
local script_Parent = script.Parent;
local PlayerGui = LocalPlayer:WaitForChild("PlayerGui");
local Humanoid = script_Parent:WaitForChild("Humanoid");
local _ = workspace.CurrentCamera;
local Main = PlayerGui:WaitForChild("Main");
local Stats = Main:WaitForChild("Stats");
Stats:WaitForChild("Health");
Stats:WaitForChild("Hunger");
Stats:WaitForChild("Thirst");
local Cold = Main:WaitForChild("Cold");
local Hot = Main:WaitForChild("Hot");
local Armor = Main:WaitForChild("Inventory"):WaitForChild("Armor");
local ViewportFrame = Armor:WaitForChild("ViewportFrame");
local HitboxHead = Armor:WaitForChild("HitboxHead");
local HitboxChest = Armor:WaitForChild("HitboxChest");
local HitboxLegs = Armor:WaitForChild("HitboxLegs");
local BulletBars = Armor:WaitForChild("BulletBars");
local BulletDetail = Armor:WaitForChild("BulletDetail");
local MeleeBars = Armor:WaitForChild("MeleeBars");
local MeleeDetail = Armor:WaitForChild("MeleeDetail");
local BulletPercent = Armor:WaitForChild("BulletPercent");
local MeleePercent = Armor:WaitForChild("MeleePercent");
task.spawn(function() -- Line: 83
    -- upvalues: ReplicatedStorage (copy), Armor (copy)
    local l_require = require;
    local MapRender = ReplicatedStorage:WaitForChild("MapRender");
    local success, result = pcall(l_require, MapRender:WaitForChild("MapTools"));

    if not (success and (type(result) == "table" and result.IconImage)) then
        return;
    end;

    for _, descendant in Armor:GetDescendants() do
        local v2 = descendant:IsA("ImageLabel") and descendant:GetAttribute("MapIcon");

        if v2 then
            local v3 = result.IconImage(v2, 64);

            if v3 then
                descendant.ImageContent = v3;
            end;
        end;
    end;
end);
local u4 = StatusClass.new();
local v5 = {
    Health = true,
    Hunger = true,
    Thirst = true,
    Template = true
};

if MobileModule.IsTouchDevice() then
    local Template = Stats.Template;
    local v6 = Template.Size.Y.Scale * 1.5;
    Template.Position = UDim2.fromScale(Template.Position.X.Scale, Template.Position.Y.Scale + Template.Size.Y.Scale * 0.5 - v6 * 0.5);
    Template.Size = UDim2.fromScale(Template.Size.X.Scale, v6);
end;

local u7 = Stats.Template.Size.Y.Scale + 0.01;
local u8 = {
    Health = 100,
    Hunger = 100,
    Thirst = 100,
    Bleeding = 100,
    Radiation = 499,
    Comfort = 100,
    Wet = 100,
    Temperature = 40
};
local u9 = {
    BCAccess = {
        Name = "Building Privilege",
        Color = Color3.fromRGB(89, 148, 64)
    },
    BCDenied = {
        Name = "Building Blocked",
        Color = Color3.fromRGB(255, 66, 69)
    },
    InCombat = {
        Name = "In Combat",
        Color = Color3.fromRGB(255, 66, 69)
    },
    Safezone = {
        Name = "Safezone!",
        Color = Color3.fromRGB(89, 148, 64)
    },
    Recipes = {
        Name = "Recipes Available",
        Color = Color3.fromRGB(89, 148, 64)
    },
    Comfort = {
        Color = Color3.fromRGB(89, 148, 64)
    },
    Craft = {
        Name = "Craft",
        Color = Color3.fromRGB(89, 148, 64)
    },
    Wet = {
        Color = Color3.fromRGB(255, 66, 69)
    },
    Drowning = {
        Color = Color3.fromRGB(255, 66, 69)
    },
    Oxygen = {
        Color = Color3.fromRGB(78, 148, 214)
    },
    Temperature = {
        Color = Color3.fromRGB(255, 66, 69)
    },
    Bleed = {
        Name = "Bleeding",
        Color = Color3.fromRGB(255, 66, 69)
    },
    Radiation = {
        Color = Color3.fromRGB(182, 179, 89)
    },
    Pickup = {
        Remove = "Pickup",
        Color = Color3.fromRGB(89, 148, 64)
    },
    Drop = {
        Remove = "Drop",
        Color = Color3.fromRGB(255, 94, 0)
    },
    Decay = {
        Name = "Building Decaying!",
        Color = Color3.fromRGB(255, 94, 0)
    },
    Health_Buff = {
        Name = "Health Buff",
        Color = Color3.fromRGB(89, 148, 64)
    },
    Node_Buff = {
        Name = "Mining Buff",
        Color = Color3.fromRGB(89, 148, 64)
    },
    Wood_Buff = {
        Name = "Chopping Buff",
        Color = Color3.fromRGB(89, 148, 64)
    },
    Caps_Buff = {
        Name = "Barrel Caps Buff",
        Color = Color3.fromRGB(89, 148, 64)
    },
    Regen_Buff = {
        Name = "Regeneration Buff",
        SkipLabelNumber = true,
        Color = Color3.fromRGB(89, 148, 64)
    }
};
local u10 = {
    Radiation = {
        BlurSize = 8,
        ColorCorrectionLowest = 83
    },
    Health = {
        BlurSize = 4,
        ColorCorrectionLowest = 83
    }
};
tick();
local v11 = tick();
local v12 = tick();
local u13 = {};
local u14 = {
    Head = {
        Bullet = 0,
        Melee = 0
    },
    Chest = {
        Bullet = 0,
        Melee = 0
    },
    Legs = {
        Bullet = 0,
        Melee = 0
    }
};
local u15 = "";
local u16 = 255;

local function u22() -- Line: 245
    -- upvalues: Lighting (copy), Color3_fromRGB_ret (copy), Color3_fromRGB_ret2 (copy), SunriseTint (copy), Color3_fromRGB_ret3 (copy), SunsetTint (copy), u16 (ref), ColorCorrection (copy)
    local v17 = tonumber(Lighting:GetAttribute("BloodMoon")) or 0;
    local math_clamp_ret = math.clamp(v17, 0, 1);
    local v18 = Color3.new(1, 1, 1):Lerp(Color3_fromRGB_ret, math_clamp_ret);
    local v19 = Color3.new(1, 1, 1):Lerp(Color3_fromRGB_ret2, (math.clamp(SunriseTint.Value, 0, 1)));
    local v20 = Color3.new(1, 1, 1):Lerp(Color3_fromRGB_ret3, (math.clamp(SunsetTint.Value, 0, 1)));
    local v21 = u16 / 255;
    ColorCorrection.TintColor = Color3.new(v18.R * v19.R * v20.R * v21, v18.G * v19.G * v20.G * v21, v18.B * v19.B * v20.B * v21);
end;

local function u25(p23, p24) -- Line: 253
    -- upvalues: NumberUtil (copy)
    if string.find(p24, "Pickup") then
        return "+" .. math.ceil(p23);
    end;

    if string.find(p24, "Drop") then
        return "-" .. math.ceil(p23);
    end;

    if p24 == "Wet" then
        return "" .. math.ceil(p23) .. "%";
    end;

    if p24 == "Drowning" then
        return "X";
    end;

    if p24 == "Oxygen" then
        local math_floor_ret = math.floor(p23);

        return math.max(math_floor_ret, 0) .. "s";
    end;

    if p24 == "BCAccess" then
        return NumberUtil:FormatTime(p23 == -1 and 0 or p23, "Days", "Minutes", true, 2);
    end;

    if p24 == "BCDenied" then
        return "X";
    end;

    if p24 == "InCombat" then
        return "X";
    end;

    if p24 == "Decay" then
        return "X";
    end;

    if p24 == "Craft" then
        return p23 .. "s";
    end;

    if p24 == "Safezone" then
        return "X";
    end;

    if p24 == "Temperature" then
        return "" .. math.ceil(p23) .. "°C";
    end;

    if p24 == "Comfort" then
        return "" .. math.ceil(p23) .. "%";
    end;

    if string.find(p24, "Buff") then
        return NumberUtil:FormatTime(p23 == -1 and 0 or p23, "Minutes", "Seconds", true, 2);
    end;

    local math_ceil_ret = math.ceil(p23);

    return tostring(math_ceil_ret);
end;

local function _(p26) -- Line: 290
    if not p26 then
        return;
    end;

    p26:Destroy();
end;

local function u29(u27, p28) -- Line: 296
    -- upvalues: TweenUtil (copy)
    local Attributes = u27:GetAttributes();

    for i, v in pairs(Attributes) do
        if pcall(function() -- Line: 299
            -- upvalues: u27 (copy), i (copy)
            local _ = u27[i];
        end) then
            TweenUtil:Tween(u27, i, p28 and v and v or 1, 0.4);
        end;
    end;
end;

local function u32(p30, p31) -- Line: 308
    -- upvalues: u29 (copy)
    u29(p31, p30);

    for _, child in pairs(p31:GetChildren()) do
        u29(child, p30);
    end;
end;

local function u43() -- Line: 316
    -- upvalues: u4 (copy), Stats (copy), u7 (copy), TweenUtil (copy), u9 (copy), u15 (ref), u25 (copy), u32 (copy)
    local StatsPickupTableCombined = u4:GetStatsPickupTableCombined();
    local Position = Stats.Template.Position;
    local v33 = { "I", "II", "III", "IV" };

    for i, v in pairs(StatsPickupTableCombined) do
        local v34 = string.find(v[1], "Buff") and true or false;
        local v35 = Stats:FindFirstChild(v[1]);

        if v35 then
            v35:SetAttribute("Reach", typeof(v[2]) == "table" and v[2][2] or v[2]);

            if i ~= v35:GetAttribute("Index") then
                v35:SetAttribute("Index", i);
                TweenUtil:Tween(v35, "Position", UDim2.new(Position.X.Scale, 0, Position.Y.Scale - u7 * (i - 1), 0), 0.4);
            end;

            if v34 then
                local v36 = u9[v[1]];
                v35.StatLabel.Text = v36 and v36.Name or v[1];
                v35.StatLabel.Text = v34 and v35.StatLabel.Text .. " " .. v33[v[2][1]] or v35.StatLabel.Text;
            end;
        else
            local v37 = u9[v[1]];

            if string.find(v[1], "Pickup") then
                v37 = u9.Pickup;
            elseif string.find(v[1], "Drop") then
                v37 = u9.Drop;
            end;

            if v37 then
                local v38 = Stats.Template:Clone();
                v38.Color.BackgroundColor3 = v37.Color;
                v38.Name = v[1];

                if v37.Remove == nil then
                    v38.StatLabel.Text = v[1];
                else
                    local string_gsub_ret = string.gsub(v[1], v37.Remove, "");
                    v38.StatLabel.Text = string_gsub_ret:find(" Trophy") and "Bone Trophy" or string_gsub_ret;
                end;

                v38.StatLabel.Text = v37.Name == "Craft" and u15 or (v37.Name ~= nil and v37.Name or v38.StatLabel.Text);
                v38.StatLabel.Text = v34 and not v37.SkipLabelNumber and v38.StatLabel.Text .. " " .. v33[v[2][1]] or v38.StatLabel.Text;
                local v39 = v34 and v[2][2] or v[2];
                local v40 = u25(v39, v[1]);

                if v40 == "X" then
                    v38.BackColor.Visible = false;
                    v38.Num.Visible = false;
                end;

                v38.Num.Text = v40;
                v38:SetAttribute("CurrentNum", v39);
                v38:SetAttribute("Reach", v39);
                v38:SetAttribute("Index", i);
                v38.Parent = Stats;
                v38.Position = UDim2.new(Position.X.Scale, 0, Position.Y.Scale - u7 * (i - 1), 0);
                u32(true, v38);
            end;
        end;
    end;

    for _, child in pairs(Stats:GetChildren()) do
        local IndexOfStat = u4:GetIndexOfStat(child.Name);
        local Name = child.Name;

        if IndexOfStat and (Name == "Health" or (Name == "Hunger" or (Name == "Thirst" or (Name == "Template" or not (string.find(Name, "Pickup") or string.find(Name, "Drop")))))) then
            local v41 = child;
            local v42 = false;

            for _, v in pairs(StatsPickupTableCombined) do
                if v[1] == Name then
                    v42 = true;
                end;
            end;

            if not v42 then
                if v41 then
                    v41:Destroy();
                end;
            end;
        end;
    end;
end;

local function u56(p44) -- Line: 406
    -- upvalues: u4 (copy), Stats (copy), Humanoid (copy), TweenUtil (copy), u8 (copy), u43 (copy), NumberUtil (copy), Radiation (copy), u10 (copy), SettingsModule (copy), Blur (copy), u16 (ref), u22 (copy), Cold (copy), Hot (copy)
    u4:CompareServerTable(p44);
    local Health = Stats:FindFirstChild("Health");
    local Health2 = Humanoid.Health;
    local Bar = Health.Bar;
    TweenUtil:Tween(Bar.Fill, "Size", UDim2.new(math.clamp(Health2 / 100, 0, 1), 0, 1, 0), 0.4);
    local StatLabel = Bar.StatLabel;
    local math_ceil_ret = math.ceil(Health2);
    StatLabel.Text = tostring(math_ceil_ret);

    for i, v in pairs(p44) do
        local v45 = Stats:FindFirstChild(i);

        if v45 and (i == "Hunger" or i == "Thirst") then
            local Bar2 = v45.Bar;
            TweenUtil:Tween(Bar2.Fill, "Size", UDim2.new(v / u8[i], 0, 1, 0), 0.4);
            local StatLabel2 = Bar2.StatLabel;
            local math_ceil_ret2 = math.ceil(v);
            StatLabel2.Text = tostring(math_ceil_ret2);
        elseif i == "HQueue" then
            TweenUtil:Tween(Stats.Health.Bar.HQueue, "Size", UDim2.new(math.clamp((Humanoid.Health + v) / 100, 0, 1), 0, 1, 0), 0.4);
        end;
    end;

    u43();
    local v46 = Stats:FindFirstChild("Radiation") and Stats.Radiation:GetAttribute("Reach") or 0;
    local v47 = v46 / 120;
    local v48 = NumberUtil:Lerp(0.8, 1.3, v47);
    local math_clamp_ret = math.clamp(v48, 0.8, 1.3);
    local v49 = NumberUtil:Lerp(0.9, 1.2, v47);
    local math_clamp_ret2 = math.clamp(v49, 0.9, 1.2);
    Radiation.Volume = math_clamp_ret;
    Radiation.PlaybackSpeed = math_clamp_ret2;

    if v46 > 0 then
        Radiation:Play();
    else
        Radiation:Stop();
    end;

    local v50 = Health2 <= 40 and (u10.Health.BlurSize - Health2 / 40 * u10.Health.BlurSize or 0) or 0;
    local v51 = v46 >= 15 and (math.clamp(v46 / 120 * u10.Radiation.BlurSize, 0, u10.Radiation.BlurSize) or 0) or 0;

    if v51 <= v50 then
        v51 = v50 or v51;
    end;

    local v52 = SettingsModule.GetSetting("Graphics", "Screen Blur") == false and 0 or v51;
    local v53 = Health2 <= 40 and 255 - (u10.Health.ColorCorrectionLowest - Health2 / 40 * u10.Health.ColorCorrectionLowest) or 255;
    local v54 = v46 >= 15 and math.clamp(255 - v46 / 120 * u10.Radiation.ColorCorrectionLowest, u10.Radiation.ColorCorrectionLowest, 255) or 255;

    if v53 <= v54 then
        v54 = v53 or v54;
    end;

    Blur.Size = v52;

    if Blur.Enabled ~= (v52 > 0) then
        Blur.Enabled = v52 > 0;
    end;

    u16 = v54;
    u22();
    local v55 = Stats:FindFirstChild("Temperature") and Stats.Temperature:GetAttribute("Reach") or 0;
    Cold.Visible = v55 <= -8;
    Hot.Visible = v55 >= 29;
end;

local function u59(p57, p58) -- Line: 469
    for _, child in pairs(p57:GetChildren()) do
        if child:IsA("Frame") then
            child.Fill.BackgroundColor3 = p58;
        end;
    end;
end;

local function u67(p60, p61) -- Line: 476
    -- upvalues: u59 (copy), Armor (copy)
    local v62 = p61 < 0;
    local v63;

    if v62 and p60:GetAttribute("ColorNegative") then
        v63 = p61 * -1;
        u59(p60, p60:GetAttribute("ColorNegative"));
    elseif p60:GetAttribute("ColorPositive") == nil then
        v63 = p61;
    else
        u59(p60, p60:GetAttribute("ColorPositive"));
        v63 = p61;
    end;

    local math_ceil_ret = math.ceil(v63 / 10);

    for i = 1, 10 do
        local v64 = p60:FindFirstChild(i >= 10 and tostring(i) or "0" .. i);
        local v65 = math_ceil_ret < i and 0 or math.min((v63 - (i - 1) * 10) / 10, 1);
        v64.Fill.Size = UDim2.new(v65, 0, 1, 0);
        local _ = i;
    end;

    local v66 = Armor:FindFirstChild(p60.Name:gsub("Bars$", "") .. "Percent");

    if v66 then
        v66.Text = math.round(p61) .. "%";
        v66.TextColor3 = v62 and p60:GetAttribute("ColorNegative") or (v66:GetAttribute("BaseColor") or v66.TextColor3);
    end;
end;

local function _(p68) -- Line: 541
    -- upvalues: BulletBars (copy), BulletDetail (copy), BulletPercent (copy), MeleeBars (copy), MeleeDetail (copy), MeleePercent (copy)
    BulletBars.Visible = p68;
    BulletDetail.Visible = p68;
    BulletPercent.Visible = p68;
    MeleeBars.Visible = p68;
    MeleeDetail.Visible = p68;
    MeleePercent.Visible = p68;
end;

local function _(p69, p70) -- Line: 550
    -- upvalues: u67 (copy), BulletBars (copy), u14 (copy), MeleeBars (copy), BulletDetail (copy), BulletPercent (copy), MeleeDetail (copy), MeleePercent (copy)
    if not p69 then
        BulletBars.Visible = p69;
        BulletDetail.Visible = p69;
        BulletPercent.Visible = p69;
        MeleeBars.Visible = p69;
        MeleeDetail.Visible = p69;
        MeleePercent.Visible = p69;

        return;
    end;

    u67(BulletBars, u14[p70].Bullet);
    u67(MeleeBars, u14[p70].Melee);
    BulletBars.Visible = p69;
    BulletDetail.Visible = p69;
    BulletPercent.Visible = p69;
    MeleeBars.Visible = p69;
    MeleeDetail.Visible = p69;
    MeleePercent.Visible = p69;
end;

HitboxHead.MouseEnter:Connect(function() -- Line: 566
    -- upvalues: u67 (copy), BulletBars (copy), u14 (copy), MeleeBars (copy), BulletDetail (copy), BulletPercent (copy), MeleeDetail (copy), MeleePercent (copy), ViewportModule (copy), ViewportFrame (copy)
    u67(BulletBars, u14.Head.Bullet);
    u67(MeleeBars, u14.Head.Melee);
    BulletBars.Visible = true;
    BulletDetail.Visible = true;
    BulletPercent.Visible = true;
    MeleeBars.Visible = true;
    MeleeDetail.Visible = true;
    MeleePercent.Visible = true;
    ViewportModule:HighlightCharArea(ViewportFrame, "Head");
end);
HitboxHead.MouseLeave:Connect(function() -- Line: 570
    -- upvalues: BulletBars (copy), BulletDetail (copy), BulletPercent (copy), MeleeBars (copy), MeleeDetail (copy), MeleePercent (copy), ViewportModule (copy), ViewportFrame (copy)
    BulletBars.Visible = false;
    BulletDetail.Visible = false;
    BulletPercent.Visible = false;
    MeleeBars.Visible = false;
    MeleeDetail.Visible = false;
    MeleePercent.Visible = false;
    ViewportModule:HighlightCharArea(ViewportFrame);
end);
HitboxChest.MouseEnter:Connect(function() -- Line: 575
    -- upvalues: u67 (copy), BulletBars (copy), u14 (copy), MeleeBars (copy), BulletDetail (copy), BulletPercent (copy), MeleeDetail (copy), MeleePercent (copy), ViewportModule (copy), ViewportFrame (copy)
    u67(BulletBars, u14.Chest.Bullet);
    u67(MeleeBars, u14.Chest.Melee);
    BulletBars.Visible = true;
    BulletDetail.Visible = true;
    BulletPercent.Visible = true;
    MeleeBars.Visible = true;
    MeleeDetail.Visible = true;
    MeleePercent.Visible = true;
    ViewportModule:HighlightCharArea(ViewportFrame, "Chest");
end);
HitboxChest.MouseLeave:Connect(function() -- Line: 579
    -- upvalues: BulletBars (copy), BulletDetail (copy), BulletPercent (copy), MeleeBars (copy), MeleeDetail (copy), MeleePercent (copy), ViewportModule (copy), ViewportFrame (copy)
    BulletBars.Visible = false;
    BulletDetail.Visible = false;
    BulletPercent.Visible = false;
    MeleeBars.Visible = false;
    MeleeDetail.Visible = false;
    MeleePercent.Visible = false;
    ViewportModule:HighlightCharArea(ViewportFrame);
end);
HitboxLegs.MouseEnter:Connect(function() -- Line: 584
    -- upvalues: u67 (copy), BulletBars (copy), u14 (copy), MeleeBars (copy), BulletDetail (copy), BulletPercent (copy), MeleeDetail (copy), MeleePercent (copy), ViewportModule (copy), ViewportFrame (copy)
    u67(BulletBars, u14.Legs.Bullet);
    u67(MeleeBars, u14.Legs.Melee);
    BulletBars.Visible = true;
    BulletDetail.Visible = true;
    BulletPercent.Visible = true;
    MeleeBars.Visible = true;
    MeleeDetail.Visible = true;
    MeleePercent.Visible = true;
    ViewportModule:HighlightCharArea(ViewportFrame, "Legs");
end);
HitboxLegs.MouseLeave:Connect(function() -- Line: 588
    -- upvalues: BulletBars (copy), BulletDetail (copy), BulletPercent (copy), MeleeBars (copy), MeleeDetail (copy), MeleePercent (copy), ViewportModule (copy), ViewportFrame (copy)
    BulletBars.Visible = false;
    BulletDetail.Visible = false;
    BulletPercent.Visible = false;
    MeleeBars.Visible = false;
    MeleeDetail.Visible = false;
    MeleePercent.Visible = false;
    ViewportModule:HighlightCharArea(ViewportFrame);
end);
task.spawn(function() -- Line: 594
    -- upvalues: ViewportModule (copy), ViewportFrame (copy)
    local InventoryController = script.Parent:WaitForChild("InventoryController", 10);

    if not InventoryController then
        return;
    end;

    InventoryController:GetAttributeChangedSignal("CurOpen"):Connect(function() -- Line: 597
        -- upvalues: InventoryController (copy), ViewportModule (ref), ViewportFrame (ref)
        if InventoryController:GetAttribute("CurOpen") ~= "Inventory" then
            ViewportModule:HighlightCharArea(ViewportFrame);
        end;
    end);
end);
LocalPlayer:GetAttributeChangedSignal("SafeZone"):Connect(function() -- Line: 604
    -- upvalues: LocalPlayer (copy), u4 (copy)
    if LocalPlayer:GetAttribute("SafeZone") then
        u4:InsertStat("Safezone", 1);

        return;
    end;

    u4:UpdateStat("Safezone", 0);
end);
CraftUpdate.Event:Connect(function(p71, p72, p73) -- Line: 614
    -- upvalues: u4 (copy), u15 (ref), u43 (copy)
    if p71 == "UpdateRecipes" then
        if p72 <= 0 then
            u4:InsertStat("Recipes", 0);

            return;
        end;

        u4:InsertStat("Recipes", p72);

        return;
    end;

    if p71 == "UpdateCraft" then
        u15 = p72;
        u4:InsertStat("Craft", p73);
    elseif p71 == "RemoveCraft" then
        u4:InsertStat("Craft", 0);
    end;

    u43();
end);
task.spawn(function() -- Line: 644
    -- upvalues: script_Parent (copy), Humanoid (copy), LocalPlayer (copy), u4 (copy), u43 (copy)
    local WaterController = script_Parent:WaitForChild("WaterController", 10);
    local v74 = nil;
    local v75 = 0;

    while WaterController and (WaterController.Parent and (Humanoid.Parent and Humanoid.Health > 0)) do
        local v76;

        if WaterController:GetAttribute("IsUnder") == true then
            v76 = not LocalPlayer:GetAttribute("Armor_HasTank");
        else
            v76 = false;
        end;

        local v77;

        if v76 then
            v74 = v74 or os.clock();
            local v78 = 5.5 * (LocalPlayer:GetAttribute("Armor_Snorkle") and 2.5 or 1) - (os.clock() - v74);
            v77 = math.max(v78, 0) + 0.001;
        else
            v77 = 0;
            v74 = nil;
        end;

        local v79 = v77 > 0 and math.floor(v77) + 0.001 or 0;

        if v79 == v75 then
            v79 = v75;
        else
            u4:InsertStat("Oxygen", v79);
            u43();
        end;

        task.wait(0.1);
        v75 = v79;
    end;

    u4:InsertStat("Oxygen", 0);
end);
v1("Setup", "7\15\159EH\20\15\221\215\196 8\21P\138\228\240{<\1", "\19lD\174\172\234a\158\1\1649#\232\148ld\210\1336\247", function(p80, p81) -- Line: 669
    -- upvalues: u56 (copy), u14 (copy), Armor (copy), u67 (copy)
    if p80 ~= nil then
        u56(p80);
    end;

    if p81 ~= nil then
        for i, v in pairs(p81) do
            if i == "Head" or (i == "Chest" or i == "Legs") then
                u14[i].Bullet = v.Bullet;
                u14[i].Melee = v.Melee;
            else
                local v82 = Armor:FindFirstChild(i .. "Bars");

                if v82 then
                    u67(v82, v);
                else
                    print("BAR CONTAINER NOT FOUND FOR " .. i);
                end;
            end;
        end;
    end;
end);
v1("Setup", "7\15\159EH\20\15\221\215\196 8\21P\138\228\240{<\1", "\184\238d\208\1\146N*X\227\237\179\5\1\213o\127u\146x", function(p83, p84) -- Line: 688
    -- upvalues: u13 (copy), u43 (copy)
    table.insert(u13, p83);
    u43();
end);
Blur.Size = 0;
Blur.Enabled = false;
u16 = 255;
u22();
Lighting:GetAttributeChangedSignal("BloodMoon"):Connect(u22);
SunriseTint.Changed:Connect(u22);
SunsetTint.Changed:Connect(u22);
local u85 = {
    ["Salvaged Flycopter"] = true,
    ["AH-6 LittleBird"] = true,
    ["MH-6 LittleBird"] = true,
    ["Wooden Boat"] = true,
    ["Military Boat"] = true
};
local VehicleHealth = Main:WaitForChild("VehicleHealth");
local CameraController = script_Parent:WaitForChild("CameraController");
local u86 = {};

local function updateVehicleHealth(p87: userdata) -- Line: 710
    -- upvalues: VehicleHealth (copy), TweenUtil (copy)
    local v88 = p87:GetAttribute("Health") or 0;
    local v89 = p87:GetAttribute("MaxHealth") or 0;
    local v90 = v89 <= 0 and 0 or math.clamp(v88 / v89, 0, 1);
    local Bar = VehicleHealth.Bar;
    TweenUtil:Tween(Bar.Fill, "Size", UDim2.new(v90, 0, 1, 0), 0.4);
    local StatLabel = Bar.StatLabel;
    local math_ceil_ret = math.ceil(v88);
    StatLabel.Text = tostring(math_ceil_ret);
end;

local Inventory = Main:WaitForChild("Inventory");
local u91 = { Inventory:WaitForChild("Inv"), Inventory:WaitForChild("ActionMenu") };

local function u96(p92: boolean) -- Line: 727
    -- upvalues: u91 (copy)
    local v93 = p92 and 0.045 or 0;

    for _, v in u91 do
        local v94 = v:GetAttribute("VehicleLift") or 0;

        if v94 ~= v93 then
            local Position = v.Position;
            v.Position = UDim2.new(Position.X.Scale, Position.X.Offset, Position.Y.Scale - (v93 - v94), Position.Y.Offset);
            local v95;

            if v93 == 0 then
                v95 = nil;
            else
                v95 = v93;
            end;

            v:SetAttribute("VehicleLift", v95);
        end;
    end;
end;

local function watchSeatedVehicle() -- Line: 746
    -- upvalues: u86 (copy), Humanoid (copy), u85 (copy), updateVehicleHealth (copy), CameraController (copy), VehicleHealth (copy), u96 (copy)
    for _, v in u86 do
        v:Disconnect();
    end;

    table.clear(u86);
    local SeatPart = Humanoid.SeatPart;

    if SeatPart then
        SeatPart = SeatPart.Parent;
    end;

    if SeatPart and (u85[SeatPart.Name] and SeatPart:GetAttribute("MaxHealth")) then
        local function update() -- Line: 754
            -- upvalues: updateVehicleHealth (ref), SeatPart (copy)
            updateVehicleHealth(SeatPart);
        end;

        local AttributeChangedSignal = SeatPart:GetAttributeChangedSignal("Health");
        table.insert(u86, AttributeChangedSignal:Connect(update));
        local AttributeChangedSignal2 = SeatPart:GetAttributeChangedSignal("MaxHealth");
        table.insert(u86, AttributeChangedSignal2:Connect(update));
        updateVehicleHealth(SeatPart);
    end;

    local v97;

    if #u86 > 0 then
        v97 = CameraController:GetAttribute("UI") ~= false;
    else
        v97 = false;
    end;

    VehicleHealth.Visible = v97;
    u96(v97);
end;

Humanoid:GetPropertyChangedSignal("SeatPart"):Connect(watchSeatedVehicle);
CameraController:GetAttributeChangedSignal("UI"):Connect(function() -- Line: 739, Name: updateVisible
    -- upvalues: u86 (copy), CameraController (copy), VehicleHealth (copy), u96 (copy)
    local v98;

    if #u86 > 0 then
        v98 = CameraController:GetAttribute("UI") ~= false;
    else
        v98 = false;
    end;

    VehicleHealth.Visible = v98;
    u96(v98);
end);
watchSeatedVehicle();
v1(
    "Fire",
    "7\15\159EH\20\15\221\215\196 8\21P\138\228\240{<\1",
    "\19lD\174\172\234a\158\1\1649#\232\148ld\210\1336\247"
);

while true do
    local v99 = false;

    if tick() - v11 >= 0.2 then
        v11 = tick();
        local v100 = u13[1];

        if v100 then
            table.remove(u13, 1);
            u4:InsertStat(v100[1], v100[2]);
            v99 = true;
        end;
    end;

    for _, v in pairs(u4:GetPickups()) do
        if tick() - v[3] >= 5 then
            local u101 = Stats:FindFirstChild(v[1]);

            if u101 then
                delay(0.4, function() -- Line: 792
                    -- upvalues: u101 (copy)
                    u101:Destroy();
                end);
                u32(false, u101);
            end;

            u4:RemovePickup(v[1]);
            v99 = true;
        end;
    end;

    if tick() - v12 >= 0.06 then
        v12 = tick();

        for _, child in pairs(Stats:GetChildren()) do
            if not v5[child.Name] then
                local Attribute = child:GetAttribute("CurrentNum");
                local Attribute2 = child:GetAttribute("Reach");
                local Num = child.Num;

                if Attribute2 then
                    if Attribute ~= Attribute2 then
                        if Attribute2 - 0.4 <= Attribute then
                            child:SetAttribute("CurrentNum", Attribute2);
                            Num.Text = u25(Attribute2, child.Name);
                        else
                            local v102 = NumberUtil:Lerp(Attribute, Attribute2, 0.45);
                            child:SetAttribute("CurrentNum", v102);
                            Num.Text = u25(v102, child.Name);
                        end;
                    end;
                end;
            end;
        end;
    end;

    if v99 then
        u43();
    end;

    local Pickups = u4:GetPickups();

    if #Pickups <= 0 then
        wait(0.5);
    else
        local v103 = v12 + 0.06;

        if u13[1] then
            v103 = math.min(v103, v11 + 0.2);
        end;

        for _, v in pairs(Pickups) do
            v103 = math.min(v103, v[3] + 5);
        end;

        local task_wait = task.wait;
        local v104 = v103 - tick();
        task_wait((math.max(v104, 0)));
    end;
end;