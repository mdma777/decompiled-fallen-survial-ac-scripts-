-- ReplicatedStorage.Modules.Client.MinesweeperModule
-- Decompiled with Potassium's decompiler.

local ReplicatedStorage = game:GetService("ReplicatedStorage");
local RunService = game:GetService("RunService");
local TweenService = game:GetService("TweenService");
local UserInputService = game:GetService("UserInputService");
local GuiService = game:GetService("GuiService");
local ContentProvider = game:GetService("ContentProvider");
local Minesweeper = script:WaitForChild("Minesweeper");
local Sounds = script:WaitForChild("Sounds");
local u1 = ReplicatedStorage:FindFirstChild("Sounds") or ReplicatedStorage:FindFirstChild("LocalSounds");
local u2 = {
    Common = Color3.fromRGB(255, 255, 255),
    Rare = Color3.fromRGB(3, 160, 255),
    Epic = Color3.fromRGB(200, 40, 255),
    Legendary = Color3.fromRGB(255, 170, 0),
    Mythical = Color3.fromRGB(255, 25, 60)
};
local Color3_fromRGB_ret = Color3.fromRGB(255, 45, 45);
local Color3_fromRGB_ret2 = Color3.fromRGB(110, 255, 90);
local Color3_fromRGB_ret3 = Color3.fromRGB(105, 25, 25);
local Color3_fromRGB_ret4 = Color3.fromRGB(30, 85, 40);
local ColorSequence_new_ret = ColorSequence.new({
    ColorSequenceKeypoint.new(0, Color3.fromHSV(0, 0.85, 1)),
    ColorSequenceKeypoint.new(0.16666666666666666, Color3.fromHSV(0.16666666666666666, 0.85, 1)),
    ColorSequenceKeypoint.new(0.3333333333333333, Color3.fromHSV(0.3333333333333333, 0.85, 1)),
    ColorSequenceKeypoint.new(0.5, Color3.fromHSV(0.5, 0.85, 1)),
    ColorSequenceKeypoint.new(0.6666666666666666, Color3.fromHSV(0.6666666666666666, 0.85, 1)),
    ColorSequenceKeypoint.new(0.8333333333333334, Color3.fromHSV(0.8333333333333334, 0.85, 1)),
    ColorSequenceKeypoint.new(1, Color3.fromHSV(0, 0.85, 1))
});

local function RainbowAt(p3: number) -- Line: 72
    return Color3.fromHSV(p3 % 1, 0.85, 1);
end;

local u4 = {
    Background = Color3.new(0.596, 0.098, 0.098),
    SelectGradient = Color3.new(0.702, 0.278, 0.278),
    Stroke = Color3.new(0.945, 0.282, 0.282),
    UIGradient = ColorSequence.new({ ColorSequenceKeypoint.new(0, Color3.new(0.471, 0.149, 0.149)), ColorSequenceKeypoint.new(0.25, Color3.new(0.741, 0.459, 0.459)), ColorSequenceKeypoint.new(1, Color3.new(1, 1, 1)) })
};
local u5 = {
    Background = Color3.new(0.373, 0.596, 0.118),
    SelectGradient = Color3.new(0.537, 0.702, 0.271),
    Stroke = Color3.new(0.663, 0.945, 0.239),
    UIGradient = ColorSequence.new({ ColorSequenceKeypoint.new(0, Color3.new(0.467, 0.471, 0.157)), ColorSequenceKeypoint.new(0.25, Color3.new(0.737, 0.741, 0.431)), ColorSequenceKeypoint.new(1, Color3.new(1, 1, 1)) })
};
local ColorSequence_new_ret2 = ColorSequence.new(Color3.fromRGB(185, 185, 185), Color3.new(1, 1, 1));
local v6 = 1;
local u7 = {};
local u8 = { {
        Rarity = "Common",
        First = 1,
        Last = 4
    }, {
        Rarity = "Rare",
        First = 5,
        Last = 7
    }, {
        Rarity = "Epic",
        First = 8,
        Last = 10
    }, {
        Rarity = "Legendary",
        First = 11,
        Last = 12
    }, {
        Rarity = "Mythical",
        First = 13,
        Last = 13
    } };
local u9 = {};
local u10 = {
    Exclusive = "Legendary"
};
local u11 = false;
local u12 = {};
local u13 = { 0.35, 0.5, 0.7, 1.15 };

for i = 2, 16 do
    local v14 = 16 - (i - 1);
    u7[i] = v6 * 3 / v14;
    v6 = v6 * ((v14 - 3) / v14);
    local _ = i;
end;

function u9.GetTierIndex(p15: number) -- Line: 122
    -- upvalues: u8 (copy)
    for i, v in u8 do
        if v.First <= p15 and p15 <= v.Last then
            return i;
        end;
    end;

    return nil;
end;

local u16 = {};

local function GetMineOdds(p17) -- Line: 135
    -- upvalues: u7 (copy), u16 (copy)
    local v18 = p17.Last - p17.First + 1;
    local v19 = {};

    for i = p17.First, p17.Last do
        table.insert(v19, u7[i + 1]);
        local _ = i;
    end;

    local Attribute = script:GetAttribute("MineOdds" .. p17.Rarity);

    if type(Attribute) ~= "string" then
        return v19;
    end;

    local v20 = {};
    local v21 = 0;

    for i in Attribute:gmatch("[^,%s]+") do
        local v22 = tonumber(i);

        if not v22 or v22 < 0 then
            v20 = nil;
            break;
        end;

        table.insert(v20, v22);
        v21 = v21 + v22;
    end;

    if v20 and (#v20 == v18 and v21 > 0) then
        return v20;
    end;

    if u16[p17.Rarity] ~= Attribute then
        u16[p17.Rarity] = Attribute;
        warn((`[MinesweeperModule] MineOdds{p17.Rarity} needs {v18} numbers separated by commas (got "{Attribute}") - using the real-board odds`));
    end;

    return v19;
end;

u9.GetMineOdds = GetMineOdds;

function u9.PickBombClick(p23: string, p24: userdata?) -- Line: 158
    -- upvalues: u10 (copy), u8 (copy), GetMineOdds (copy)
    local v25 = p24 or Random.new();
    local v26 = u10[p23] or p23;
    local v27 = nil;

    for _, v in u8 do
        if v.Rarity == v26 then
            v27 = v;
            break;
        end;
    end;

    local v28 = v27 or u8[1];

    if v28.Last >= 13 then
        return nil;
    end;

    local v29 = GetMineOdds(v28);
    local v30 = 0;

    for _, v in v29 do
        v30 = v30 + v;
    end;

    local v31 = v25:NextNumber() * v30;

    for i, v in v29 do
        v31 = v31 - v;

        if v31 <= 0 and v > 0 then
            return v28.First + i;
        end;
    end;

    return v28.Last + 1;
end;

local function TimeScale() -- Line: 181
    local Attribute = script:GetAttribute("TimeScale");

    return (type(Attribute) ~= "number" or Attribute <= 0) and 1 or Attribute;
end;

local function Wait(p32: number?) -- Line: 186
    local task_wait = task.wait;
    local Attribute = script:GetAttribute("TimeScale");

    return task_wait((p32 or 0) * ((type(Attribute) ~= "number" or Attribute <= 0) and 1 or Attribute));
end;

local function Delay(p33: number, p34: any, ...) -- Line: 190
    local task_delay = task.delay;
    local Attribute = script:GetAttribute("TimeScale");

    return task_delay(p33 * ((type(Attribute) ~= "number" or Attribute <= 0) and 1 or Attribute), p34, ...);
end;

local function TweenTo(p35: userdata, p36: number, p37: any, p38: any, p39: any) -- Line: 194
    -- upvalues: TweenService (copy)
    local TweenInfo_new = TweenInfo.new;
    local Attribute = script:GetAttribute("TimeScale");
    local v40 = TweenService:Create(p35, TweenInfo_new(p36 * ((type(Attribute) ~= "number" or Attribute <= 0) and 1 or Attribute), p38 or Enum.EasingStyle.Quart, p39 or Enum.EasingDirection.Out), p37);
    v40:Play();

    return v40;
end;

local function GetScale(p41: userdata) -- Line: 200
    local v42 = p41:FindFirstChildOfClass("UIScale");

    if not v42 then
        v42 = Instance.new("UIScale");
        v42.Parent = p41;
    end;

    return v42;
end;

local function Setting(p43: string, p44: string) -- Line: 209
    local Attribute = script:GetAttribute(p43);

    if type(Attribute) == "string" then
        return Attribute;
    end;

    return p44;
end;

function u9.Play(p45) -- Line: 216
    -- upvalues: u11 (ref), u9 (copy), u12 (copy)
    if u11 then
        warn("[MinesweeperModule] Play already running; dropping duplicate request");

        return false;
    end;

    u11 = true;
    local success, result = pcall(u9._Run, p45);
    u11 = false;

    if not success then
        warn("[MinesweeperModule] Play failed: " .. tostring(result));
    end;

    if u12.Connection then
        u12.Connection:Disconnect();
    end;

    if u12.Root then
        u12.Root:Destroy();
    end;

    table.clear(u12);

    return success;
end;

function u9._Run(u46) -- Line: 233
    -- upvalues: u2 (copy), u9 (copy), ContentProvider (copy), Minesweeper (copy), u12 (copy), u1 (copy), Sounds (copy), u8 (copy), ColorSequence_new_ret (copy), ColorSequence_new_ret2 (copy), TweenService (copy), Delay (copy), RunService (copy), Color3_fromRGB_ret4 (copy), Color3_fromRGB_ret3 (copy), Color3_fromRGB_ret2 (copy), Color3_fromRGB_ret (copy), u13 (copy), u5 (copy), u4 (copy), GuiService (copy), UserInputService (copy)
    local Attribute = script:GetAttribute("Style");
    local u47 = type(Attribute) ~= "string" and "Field" or Attribute;
    local Attribute2 = script:GetAttribute("Reveal");
    local u48 = type(Attribute2) ~= "string" and "Flip" or Attribute2;
    local Attribute3 = script:GetAttribute("EdgeFX");
    local u49 = type(Attribute3) ~= "string" and "Both" or Attribute3;
    local Attribute4 = script:GetAttribute("Layout");
    local v50 = type(Attribute4) ~= "string" and "Center" or Attribute4;
    local Random_new_ret = Random.new();
    local Rarity = u46.Rarity;
    local table_clone_ret = table.clone(u2);

    for i, v in u46.RarityColors or {} do
        table_clone_ret[i] = v;
    end;

    table_clone_ret.Common = u2.Common;
    local u51 = u9.PickBombClick(Rarity, Random_new_ret);

    if type(u46.Image) == "string" and u46.Image ~= "" then
        task.spawn(pcall, ContentProvider.PreloadAsync, ContentProvider, { u46.Image });
    end;

    local u52 = Minesweeper:Clone();
    u12.Root = u52;
    local Templates = u52:WaitForChild("Templates");
    Templates.Parent = nil;
    local Dim = u52.Dim;
    local Edges = u52.Edges;
    local Sparks = Edges.Sparks;
    local Flash = u52.Flash;
    local Board = u52.Board;
    local Panel = Board.Panel;
    local Grid = Board.Grid;
    local Ladder = Board.Ladder;
    local Counter = Board.Counter;
    local Fill = Board.Progress.Fill;
    local Status = Board.Status;
    local Auto = Board.Auto;
    local v53 = Board:FindFirstChildOfClass("UIScale");

    if not v53 then
        v53 = Instance.new("UIScale");
        v53.Parent = Board;
    end;

    local u54;

    if v50 == "Side" then
        u54 = UDim2.fromScale(0.68, 0.48);
    else
        u54 = Board.Position;
    end;

    local v55 = v50 == "Side" and 0.86 or 1;
    Board.Position = u54;
    local u56 = {};

    for _, v in { "Click", "Hover", "WheelClick", "Sparkle", "Drumroll" } do
        local v57 = u1 and u1:FindFirstChild(v);

        if v57 then
            u56[v] = v57:Clone();
            u56[v].Parent = u52;
        end;
    end;

    for _, child in Sounds:GetChildren() do
        u56[child.Name] = child:Clone();
        u56[child.Name].Parent = u52;
    end;

    local u58 = {};

    local function PlaySound(p59: string, p60: number?, p61: number?) -- Line: 283
        -- upvalues: u56 (copy)
        local v62 = u56[p59];

        if not v62 then
            return;
        end;

        if p60 then
            v62.PlaybackSpeed = p60;
        end;

        if p61 then
            v62.Volume = p61;
        end;

        v62.TimePosition = 0;
        v62:Play();
    end;

    for i = 1, 16 do
        local v63 = Templates.Tile:Clone();
        v63.Name = "Tile" .. i;
        v63.LayoutOrder = i;
        v63.Parent = Grid;
        local v64 = {
            Open = false,
            Mine = false,
            Button = v63,
            Index = i,
            Column = (i - 1) % 4,
            Row = (i - 1) // 4,
            Frame = v63.Detail.Frame,
            Face = v63.Detail.Face
        };
        local v65 = v63:FindFirstChildOfClass("UIScale");

        if not v65 then
            v65 = Instance.new("UIScale");
            v65.Parent = v63;
        end;

        v64.Scale = v65;
        u58[i] = v64;
        local v66 = v63:FindFirstChildOfClass("UIScale");

        if not v66 then
            v66 = Instance.new("UIScale");
            v66.Parent = v63;
        end;

        v66.Scale = 0;
        local _ = i;
    end;

    local u67 = {};

    for i, v in u8 do
        local v68 = Templates.LadderRow:Clone();
        v68.Name = v.Rarity;
        v68.LayoutOrder = #u8 - i;
        v68.Tier.Text = string.upper(v.Rarity);
        local Range = v68.Range;
        local v69;

        if v.First == v.Last then
            v69 = tostring(v.First);
        else
            v69 = v.First .. "-" .. v.Last;
        end;

        Range.Text = v69;
        local UIGradient = v68.Detail.UIGradient;
        local v70;

        if v.Rarity == "Mythical" then
            v70 = ColorSequence_new_ret;
        else
            v70 = ColorSequence.new(table_clone_ret[v.Rarity], table_clone_ret[v.Rarity]:Lerp(Color3.new(0, 0, 0), 0.45));
        end;

        UIGradient.Color = v70;
        local v71 = {};

        for i2 = 1, v.Last - v.First + 1 do
            local v72 = Templates.Pip:Clone();
            v72.LayoutOrder = i2;
            v72.Parent = v68.Pips;
            v71[i2] = v72;
            local _ = i2;
        end;

        v68.Parent = Ladder;
        u67[i] = {
            Frame = v68,
            Pips = v71
        };
    end;

    local u73 = false;

    if u47 == "Neon" then
        Panel.BackgroundColor3 = Color3.fromRGB(12, 12, 18);
        Panel.BackgroundTransparency = 0.12;
        Panel.UIGradient.Enabled = false;
        Panel.Grunge.Visible = false;
        Board.Glow.ImageTransparency = 1;
        u73 = true;

        for _, v in u58 do
            v.Frame.BackgroundColor3 = Color3.fromRGB(26, 26, 36);
            v.Frame.BackgroundTransparency = 0.05;
            v.Frame.UIGradient.Color = ColorSequence_new_ret2;
            v.Frame.Grunge.Visible = false;
            v.Frame.UICorner.CornerRadius = UDim.new(0.2, 0);
            v.Frame.Hover.UICorner.CornerRadius = UDim.new(0.2, 0);
            v.Frame.UIStroke.Color = Color3.fromRGB(90, 90, 110);
            v.Frame.UIStroke.Thickness = 2;
            v.Frame.UIStroke.Transparency = 0.1;
        end;
    elseif u47 == "Hazard" then
        Panel.BackgroundColor3 = Color3.fromRGB(40, 38, 34);
        Board.Panel.Accent.Visible = false;

        for _, v in { { "TapeTop", 0 }, { "TapeBottom", 1 } } do
            local Frame = Instance.new("Frame");
            Frame.Name = v[1];
            Frame.AnchorPoint = Vector2.new(0, v[2]);
            Frame.Position = UDim2.fromScale(0, v[2]);
            Frame.Size = UDim2.fromScale(1, 0.03);
            Frame.BackgroundColor3 = Color3.fromRGB(255, 196, 0);
            Frame.BorderSizePixel = 0;
            Frame.ClipsDescendants = true;
            Frame.ZIndex = 2;

            for i = 0, 40 do
                local Frame2 = Instance.new("Frame");
                Frame2.AnchorPoint = Vector2.new(0.5, 0.5);
                Frame2.Position = UDim2.fromScale(i / 40, 0.5);
                Frame2.Size = UDim2.new(0.012, 0, 3, 0);
                Frame2.Rotation = 35;
                Frame2.BackgroundColor3 = Color3.fromRGB(20, 20, 20);
                Frame2.BorderSizePixel = 0;
                Frame2.ZIndex = 2;
                Frame2.Parent = Frame;
                local _ = i;
            end;

            Frame.Parent = Panel;
        end;

        for _, v in u58 do
            v.Frame.BackgroundColor3 = Color3.fromRGB(150, 150, 158);
            v.Frame.UICorner.CornerRadius = UDim.new(0.06, 0);
            v.Frame.Hover.UICorner.CornerRadius = UDim.new(0.06, 0);
            v.Frame.UIStroke.Thickness = 3;
            v.Frame.UIStroke.Transparency = 0.1;
            local v74 = v;

            for _, v2 in { { 0.13, 0.13 }, { 0.87, 0.13 }, { 0.13, 0.87 }, { 0.87, 0.87 } } do
                local Frame = Instance.new("Frame");
                Frame.Name = "Rivet";
                Frame.AnchorPoint = Vector2.new(0.5, 0.5);
                Frame.Position = UDim2.fromScale(v2[1], v2[2]);
                Frame.Size = UDim2.fromScale(0.08, 0.08);
                Frame.BackgroundColor3 = Color3.fromRGB(45, 45, 50);
                Frame.ZIndex = 4;
                local UICorner = Instance.new("UICorner");
                UICorner.CornerRadius = UDim.new(1, 0);
                UICorner.Parent = Frame;
                Frame.Parent = v74.Frame;
            end;
        end;
    end;

    local u75 = 0;
    local u76 = 0;
    local u77 = nil;
    local u78 = false;
    local u79 = false;
    local u80 = false;
    local Common = table_clone_ret.Common;
    local u81 = 0;
    local u82 = 0;
    local u83 = 0;
    local u84 = nil;
    local u85 = 0;
    local u86 = 0;
    local u87 = nil;
    local u88 = false;
    local u89 = false;
    local Progress = Board.Progress;

    local function SetTierVisuals(p90, p91: number, p92: boolean?) -- Line: 420
        -- upvalues: Common (ref), u81 (ref), Board (copy), TweenService (ref), Fill (copy), u47 (copy), u73 (ref), u58 (copy)
        Common = p90;
        u81 = p91;
        local v93 = p92 and 0 or 0.35;
        local Accent = Board.Panel.Accent;
        local TweenInfo_new = TweenInfo.new;
        local Attribute5 = script:GetAttribute("TimeScale");
        TweenService:Create(Accent, TweenInfo_new(v93 * ((type(Attribute5) ~= "number" or Attribute5 <= 0) and 1 or Attribute5), Enum.EasingStyle.Quart, Enum.EasingDirection.Out), {
            BackgroundColor3 = p90
        }):Play();
        local TweenInfo_new2 = TweenInfo.new;
        local Attribute6 = script:GetAttribute("TimeScale");
        TweenService:Create(Fill, TweenInfo_new2(v93 * ((type(Attribute6) ~= "number" or Attribute6 <= 0) and 1 or Attribute6), Enum.EasingStyle.Quart, Enum.EasingDirection.Out), {
            BackgroundColor3 = p90
        }):Play();

        if u47 ~= "Neon" then
            local Glow = Board.Glow;
            local v94 = {
                ImageColor3 = p90,
                ImageTransparency = 1 - p91 * 0.45
            };
            local TweenInfo_new3 = TweenInfo.new;
            local Attribute7 = script:GetAttribute("TimeScale");
            TweenService:Create(Glow, TweenInfo_new3(v93 * ((type(Attribute7) ~= "number" or Attribute7 <= 0) and 1 or Attribute7), Enum.EasingStyle.Quart, Enum.EasingDirection.Out), v94):Play();
        end;

        if u73 then
            for _, v in u58 do
                if not v.Open then
                    local UIStroke = v.Frame.UIStroke;
                    local v95 = {
                        Color = p90:Lerp(Color3.fromRGB(90, 90, 110), 0.35)
                    };
                    local TweenInfo_new3 = TweenInfo.new;
                    local Attribute7 = script:GetAttribute("TimeScale");
                    TweenService:Create(UIStroke, TweenInfo_new3(v93 * ((type(Attribute7) ~= "number" or Attribute7 <= 0) and 1 or Attribute7), Enum.EasingStyle.Quart, Enum.EasingDirection.Out), v95):Play();
                end;
            end;
        end;
    end;

    local function Burst(p96: any, p97, u98: number, p99: number?) -- Line: 437
        -- upvalues: u52 (copy), Templates (copy), Delay (ref), TweenService (ref)
        local v100 = p96.Button.AbsolutePosition + p96.Button.AbsoluteSize / 2 - u52.AbsolutePosition;

        for i = 1, p99 or 1 do
            local u101 = Templates.Ring:Clone();
            u101.Position = UDim2.fromOffset(v100.X, v100.Y);
            u101.Size = UDim2.fromScale(0.02, 0.02);
            u101.UIStroke.Color = p97;
            u101.ZIndex = 30;
            u101.Parent = u52;
            local u102 = i * 0.12 + 0.45;
            Delay((i - 1) * 0.07, function() -- Line: 447
                -- upvalues: u101 (copy), u102 (copy), u98 (copy), i (copy), TweenService (ref)
                local v103 = {
                    Size = UDim2.fromScale(u98 * (1 - (i - 1) * 0.18), u98 * (1 - (i - 1) * 0.18))
                };
                local Quint = Enum.EasingStyle.Quint;
                local TweenInfo_new = TweenInfo.new;
                local Attribute5 = script:GetAttribute("TimeScale");
                TweenService:Create(u101, TweenInfo_new(u102 * ((type(Attribute5) ~= "number" or Attribute5 <= 0) and 1 or Attribute5), Quint or Enum.EasingStyle.Quart, Enum.EasingDirection.Out), v103):Play();
                local UIStroke = u101.UIStroke;
                local Quad = Enum.EasingStyle.Quad;
                local In = Enum.EasingDirection.In;
                local TweenInfo_new2 = TweenInfo.new;
                local Attribute6 = script:GetAttribute("TimeScale");
                TweenService:Create(UIStroke, TweenInfo_new2(u102 * ((type(Attribute6) ~= "number" or Attribute6 <= 0) and 1 or Attribute6), Quad or Enum.EasingStyle.Quart, In or Enum.EasingDirection.Out), {
                    Transparency = 1,
                    Thickness = 1
                }):Play();
            end);
            Delay(u102 + 0.3, u101.Destroy, u101);
            local _ = i;
        end;
    end;

    local function Sparkle(p104: any, p105, p106: number) -- Line: 455
        -- upvalues: u52 (copy), Templates (copy), Random_new_ret (copy), TweenService (ref), Delay (ref)
        local v107 = p104.Button.AbsolutePosition + p104.Button.AbsoluteSize / 2 - u52.AbsolutePosition;

        for i = 1, p106 do
            local v108 = Templates.Spark:Clone();
            v108.Position = UDim2.fromOffset(v107.X, v107.Y);
            v108.BackgroundColor3 = p105;
            v108.Rotation = Random_new_ret:NextNumber(0, 90);
            v108.ZIndex = 31;
            v108.Parent = u52;
            local v109 = Random_new_ret:NextNumber(0, 6.283185307179586);
            local v110 = Random_new_ret:NextNumber(0.6, 1.4) * p104.Button.AbsoluteSize.X;
            local v111 = v107 + Vector2.new(math.cos(v109), (math.sin(v109))) * v110;
            local v112 = Random_new_ret:NextNumber(0.35, 0.6);
            local v113 = {
                BackgroundTransparency = 1,
                Position = UDim2.fromOffset(v111.X, v111.Y),
                Rotation = v108.Rotation + 180
            };
            local Quad = Enum.EasingStyle.Quad;
            local TweenInfo_new = TweenInfo.new;
            local Attribute5 = script:GetAttribute("TimeScale");
            TweenService:Create(v108, TweenInfo_new(v112 * ((type(Attribute5) ~= "number" or Attribute5 <= 0) and 1 or Attribute5), Quad or Enum.EasingStyle.Quart, Enum.EasingDirection.Out), v113):Play();
            Delay(v112, v108.Destroy, v108);
            local _ = i;
        end;
    end;

    local u114 = 0;

    local function EdgeSparks(p115: number) -- Line: 475
        -- upvalues: u49 (copy), u81 (ref), u114 (ref), u82 (ref), u52 (copy), Random_new_ret (copy), Templates (copy), u84 (ref), Common (ref), Sparks (copy), TweenService (ref), Delay (ref)
        if u49 == "Glow" or u81 <= 0 then
            return;
        end;

        u114 = u114 + p115 * (u82 * 120 + 12) * math.min(u81 * 2, 1);
        local AbsoluteSize = u52.AbsoluteSize;

        while u114 >= 1 do
            u114 = u114 - 1;
            local v116 = Random_new_ret:NextInteger(1, 4);
            local v117 = Random_new_ret:NextNumber();
            local v118;

            if v116 == 1 then
                v118 = Vector2.new(v117, 0);
            elseif v116 == 2 then
                v118 = Vector2.new(v117, 1);
            elseif v116 == 3 then
                v118 = Vector2.new(0, v117);
            else
                v118 = Vector2.new(1, v117);
            end;

            local v119;

            if v116 == 1 then
                v119 = Vector2.new(0, 1);
            elseif v116 == 2 then
                v119 = Vector2.new(0, -1);
            elseif v116 == 3 then
                v119 = Vector2.new(1, 0);
            else
                v119 = Vector2.new(-1, 0);
            end;

            local v120 = Random_new_ret:NextNumber(0.04, u82 * 0.12 + 0.12);
            local v121 = Vector2.new(v119.Y, v119.X) * Random_new_ret:NextNumber(-0.05, 0.05);
            local v122 = v118 + v119 * v120 * (v116 <= 2 and 1 or AbsoluteSize.Y / AbsoluteSize.X) + v121;
            local v123 = Templates.Spark:Clone();
            v123.Position = UDim2.fromScale(v118.X, v118.Y);
            v123.Size = UDim2.fromScale(0.004 + 0.006 * Random_new_ret:NextNumber(), 0.004);
            local v124;

            if u84 then
                v124 = Color3.fromHSV((u84 + Random_new_ret:NextNumber() * 0.3) % 1, 0.85, 1);
            else
                v124 = Common;
            end;

            v123.BackgroundColor3 = v124;
            v123.BackgroundTransparency = Random_new_ret:NextNumber(0, 0.3);
            v123.Parent = Sparks;
            local v125 = Random_new_ret:NextNumber(0.5, 1.1);
            local v126 = {
                BackgroundTransparency = 1,
                Position = UDim2.fromScale(v122.X, v122.Y),
                Rotation = Random_new_ret:NextNumber(-180, 180)
            };
            local Sine = Enum.EasingStyle.Sine;
            local TweenInfo_new = TweenInfo.new;
            local Attribute5 = script:GetAttribute("TimeScale");
            TweenService:Create(v123, TweenInfo_new(v125 * ((type(Attribute5) ~= "number" or Attribute5 <= 0) and 1 or Attribute5), Sine or Enum.EasingStyle.Quart, Enum.EasingDirection.Out), v126):Play();
            Delay(v125, v123.Destroy, v123);
        end;
    end;

    local u127 = 0;
    local v136 = RunService.RenderStepped:Connect(function(p128) -- Line: 501
        -- upvalues: u127 (ref), u85 (ref), u84 (ref), Common (ref), Board (copy), Fill (copy), u47 (copy), Status (copy), u67 (copy), u8 (ref), u82 (ref), u49 (copy), u81 (ref), Edges (copy), EdgeSparks (copy), u88 (ref), u89 (ref), u79 (ref), u58 (copy), u87 (ref), u86 (ref), u83 (ref), u54 (copy), Random_new_ret (copy), u76 (ref), Progress (copy), u56 (copy)
        local Attribute5 = script:GetAttribute("TimeScale");
        local v129 = p128 / ((type(Attribute5) ~= "number" or Attribute5 <= 0) and 1 or Attribute5);
        u127 = u127 + v129;
        u85 = (u85 + v129 * 0.35) % 1;

        if u84 then
            u84 = u85;
            Common = Color3.fromHSV(u85 % 1, 0.85, 1);
            Board.Panel.Accent.BackgroundColor3 = Common;
            Fill.BackgroundColor3 = Common;

            if u47 ~= "Neon" then
                Board.Glow.ImageColor3 = Common;
            end;
        end;

        if string.find(Status.Text, "MYTHICAL", 1, true) then
            Status.TextColor3 = Color3.fromHSV(u85 % 1, 0.85, 1);
        end;

        u67[#u8].Frame.Detail.UIGradient.Offset = Vector2.new(math.sin(u127 * 1.5) * 0.3, 0);
        local v130 = math.sin(u127 * (u82 * 7 + 2)) * 0.08 * (u82 + 0.4);
        local v131;

        if u49 == "Sparks" then
            v131 = u81 * 0.35;
        else
            v131 = u81;
        end;

        for _, v in {
            Edges.Top,
            Edges.Bottom,
            Edges.Left,
            Edges.Right
        } do
            v.BackgroundColor3 = Common;
            v.BackgroundTransparency = 1 - math.clamp(v131 + v130 * v131, 0, 1);
        end;

        EdgeSparks(v129);
        local v132 = u82 ^ 2 * 3 + (not u88 and 0 or u82 * 1.8 + 1.2) + (u89 and 1.5 or 0);
        local v133 = (not u88 or u79) and 0 or (math.sin(u127 * 6) * 0.5 + 0.5) * 0.13;

        for _, v in u58 do
            if v.Open or v.Button == (u87 and u87.Button) then
                v.Button.Detail.Rotation = 0;
            else
                v.Button.Detail.Rotation = v132 <= 0.05 and 0 or math.noise(v.Index * 7.31, u127 * 9) * v132;

                if v133 > 0 or u86 > 0 then
                    v.Frame.Hover.BackgroundTransparency = 1 - v133;
                end;
            end;
        end;

        u86 = v133;

        if u83 > 0.2 then
            Board.Position = u54 + UDim2.fromOffset(Random_new_ret:NextNumber(-1, 1) * u83, Random_new_ret:NextNumber(-1, 1) * u83);
            Board.Rotation = Random_new_ret:NextNumber(-1, 1) * u83 * 0.12;
            u83 = u83 * math.exp(-v129 * 7);
        elseif u83 > 0 then
            u83 = 0;
            Board.Position = u54;
            Board.Rotation = 0;
        end;

        if not u79 then
            local v134 = math.sin(u127 * (u82 * 6 + 3 + (u88 and 5 or 0))) * 0.5 + 0.5;
            local v135 = u76 <= 0 and 0 or u82 * 0.45 + 0.15 + (u88 and 0.3 or 0);
            Fill.BackgroundTransparency = v134 * v135 * 0.55;
            Progress.UIStroke.Color = Common;
            Progress.UIStroke.Transparency = 1 - v134 * v135;
        end;

        local Heartbeat = u56.Heartbeat;

        if Heartbeat then
            Heartbeat.Volume = u79 and 0 or u82 * 0.9;
            Heartbeat.PlaybackSpeed = u82 * 0.8 + 0.9;
        end;
    end);
    u12.Connection = v136;

    local function ShowFace(p137: any, p138: string, p139) -- Line: 569
        local Face = p137.Face;

        if p138 ~= "Safe" then
            if p138 == "Mine" then
                Face.Mine.Visible = true;
            end;

            return;
        end;

        Face.Safe.BackgroundColor3 = p139;
        Face.Safe.UIStroke.Color = p139:Lerp(Color3.new(1, 1, 1), 0.5);
        Face.Safe.Visible = true;
        p137.Frame.BackgroundColor3 = p137.Frame.BackgroundColor3:Lerp(Color3.new(0, 0, 0), 0.35);
    end;

    local function RevealAnimated(p140: any, p141: string, p142) -- Line: 581
        -- upvalues: u48 (copy), ShowFace (copy), TweenService (ref), u52 (copy), Templates (copy), Delay (ref), Random_new_ret (copy), Sparkle (copy)
        local Detail = p140.Button.Detail;

        if u48 == "Pop" then
            ShowFace(p140, p141, p142);
            local Face = p140.Face;
            local v143 = Face:FindFirstChildOfClass("UIScale");

            if not v143 then
                v143 = Instance.new("UIScale");
                v143.Parent = Face;
            end;

            v143.Scale = 0.2;
            local Back = Enum.EasingStyle.Back;
            local TweenInfo_new = TweenInfo.new;
            local Attribute5 = script:GetAttribute("TimeScale");
            TweenService:Create(v143, TweenInfo_new(((type(Attribute5) ~= "number" or Attribute5 <= 0) and 1 or Attribute5) * 0.35, Back or Enum.EasingStyle.Quart, Enum.EasingDirection.Out), {
                Scale = 1
            }):Play();
            p140.Scale.Scale = 1.18;
            local Scale = p140.Scale;
            local Back2 = Enum.EasingStyle.Back;
            local TweenInfo_new2 = TweenInfo.new;
            local Attribute6 = script:GetAttribute("TimeScale");
            TweenService:Create(Scale, TweenInfo_new2(((type(Attribute6) ~= "number" or Attribute6 <= 0) and 1 or Attribute6) * 0.3, Back2 or Enum.EasingStyle.Quart, Enum.EasingDirection.Out), {
                Scale = 1
            }):Play();

            if p142 then
                local v144 = p140.Button.AbsolutePosition + p140.Button.AbsoluteSize / 2 - u52.AbsolutePosition;

                for i = 1, 1 do
                    local u145 = Templates.Ring:Clone();
                    u145.Position = UDim2.fromOffset(v144.X, v144.Y);
                    u145.Size = UDim2.fromScale(0.02, 0.02);
                    u145.UIStroke.Color = p142;
                    u145.ZIndex = 30;
                    u145.Parent = u52;
                    local u146 = i * 0.12 + 0.45;
                    local u147 = 0.09;
                    Delay((i - 1) * 0.07, function() -- Line: 447
                        -- upvalues: u145 (copy), u146 (copy), u147 (copy), i (copy), TweenService (ref)
                        local v148 = {
                            Size = UDim2.fromScale(u147 * (1 - (i - 1) * 0.18), u147 * (1 - (i - 1) * 0.18))
                        };
                        local Quint = Enum.EasingStyle.Quint;
                        local TweenInfo_new3 = TweenInfo.new;
                        local Attribute7 = script:GetAttribute("TimeScale");
                        TweenService:Create(u145, TweenInfo_new3(u146 * ((type(Attribute7) ~= "number" or Attribute7 <= 0) and 1 or Attribute7), Quint or Enum.EasingStyle.Quart, Enum.EasingDirection.Out), v148):Play();
                        local UIStroke = u145.UIStroke;
                        local Quad = Enum.EasingStyle.Quad;
                        local In = Enum.EasingDirection.In;
                        local TweenInfo_new4 = TweenInfo.new;
                        local Attribute8 = script:GetAttribute("TimeScale");
                        TweenService:Create(UIStroke, TweenInfo_new4(u146 * ((type(Attribute8) ~= "number" or Attribute8 <= 0) and 1 or Attribute8), Quad or Enum.EasingStyle.Quart, In or Enum.EasingDirection.Out), {
                            Transparency = 1,
                            Thickness = 1
                        }):Play();
                    end);
                    Delay(u146 + 0.3, u145.Destroy, u145);
                    local _ = i;
                end;
            end;
        elseif u48 == "Lift" then
            local u149 = p140.Frame:Clone();
            u149.Name = "Lid";
            u149.ZIndex = 12;

            for _, descendant in u149:GetDescendants() do
                if descendant:IsA("GuiObject") then
                    descendant.ZIndex = 12;
                end;
            end;

            u149.Parent = Detail;
            ShowFace(p140, p141, p142);
            local u150 = Random_new_ret:NextNumber() < 0.5 and -1 or 1;
            local v151 = {
                Position = UDim2.fromScale(0.5, 0.35),
                Size = UDim2.fromScale(1.12, 1.12)
            };
            local Quad = Enum.EasingStyle.Quad;
            local TweenInfo_new = TweenInfo.new;
            local Attribute5 = script:GetAttribute("TimeScale");
            TweenService:Create(u149, TweenInfo_new(((type(Attribute5) ~= "number" or Attribute5 <= 0) and 1 or Attribute5) * 0.18, Quad or Enum.EasingStyle.Quart, Enum.EasingDirection.Out), v151):Play();
            Delay(0.16, function() -- Line: 603
                -- upvalues: u149 (copy), u150 (copy), TweenService (ref)
                local v152 = {
                    BackgroundTransparency = 1,
                    Position = UDim2.fromScale(u150 * 0.35 + 0.5, 1.4),
                    Rotation = u150 * 35
                };
                local Quad2 = Enum.EasingStyle.Quad;
                local In = Enum.EasingDirection.In;
                local TweenInfo_new2 = TweenInfo.new;
                local Attribute6 = script:GetAttribute("TimeScale");
                TweenService:Create(u149, TweenInfo_new2(((type(Attribute6) ~= "number" or Attribute6 <= 0) and 1 or Attribute6) * 0.32, Quad2 or Enum.EasingStyle.Quart, In or Enum.EasingDirection.Out), v152):Play();

                for _, descendant in u149:GetDescendants() do
                    if descendant:IsA("UIStroke") then
                        local TweenInfo_new3 = TweenInfo.new;
                        local Attribute7 = script:GetAttribute("TimeScale");
                        TweenService:Create(descendant, TweenInfo_new3(((type(Attribute7) ~= "number" or Attribute7 <= 0) and 1 or Attribute7) * 0.25, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), {
                            Transparency = 1
                        }):Play();
                    end;

                    if descendant:IsA("ImageLabel") then
                        local TweenInfo_new3 = TweenInfo.new;
                        local Attribute7 = script:GetAttribute("TimeScale");
                        TweenService:Create(descendant, TweenInfo_new3(((type(Attribute7) ~= "number" or Attribute7 <= 0) and 1 or Attribute7) * 0.25, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), {
                            ImageTransparency = 1
                        }):Play();
                    end;
                end;
            end);
            Delay(0.6, u149.Destroy, u149);

            if p142 then
                Delay(0.12, Sparkle, p140, p142, 12);
            end;
        else
            local v153 = {
                Size = UDim2.fromScale(0, 1)
            };
            local Sine = Enum.EasingStyle.Sine;
            local In = Enum.EasingDirection.In;
            local TweenInfo_new = TweenInfo.new;
            local Attribute5 = script:GetAttribute("TimeScale");
            local v154 = TweenService:Create(Detail, TweenInfo_new(((type(Attribute5) ~= "number" or Attribute5 <= 0) and 1 or Attribute5) * 0.09, Sine or Enum.EasingStyle.Quart, In or Enum.EasingDirection.Out), v153);
            v154:Play();
            v154.Completed:Wait();
            ShowFace(p140, p141, p142);
            local v155 = {
                Size = UDim2.fromScale(1, 1)
            };
            local Back = Enum.EasingStyle.Back;
            local TweenInfo_new2 = TweenInfo.new;
            local Attribute6 = script:GetAttribute("TimeScale");
            TweenService:Create(Detail, TweenInfo_new2(((type(Attribute6) ~= "number" or Attribute6 <= 0) and 1 or Attribute6) * 0.16, Back or Enum.EasingStyle.Quart, Enum.EasingDirection.Out), v155):Play();

            if p142 then
                Delay(0.1, Sparkle, p140, p142, 10);
            end;
        end;
    end;

    local function UpdateLadder() -- Line: 621
        -- upvalues: u67 (copy), u8 (ref), u77 (ref), TweenService (ref), u76 (ref)
        for i, v in u67 do
            local v156 = u8[i];
            local v157 = i == u77;
            local v158;

            if u77 == nil then
                v158 = false;
            else
                v158 = i < u77;
            end;

            local Frame = v.Frame;
            local Detail = Frame.Detail;
            local TweenInfo_new = TweenInfo.new;
            local Attribute5 = script:GetAttribute("TimeScale");
            TweenService:Create(Detail, TweenInfo_new(((type(Attribute5) ~= "number" or Attribute5 <= 0) and 1 or Attribute5) * 0.3, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), {
                BackgroundTransparency = v157 and 0.4 or (v158 and 0.65 or 0.85)
            }):Play();
            local UIStroke = Frame.Detail.UIStroke;
            local TweenInfo_new2 = TweenInfo.new;
            local Attribute6 = script:GetAttribute("TimeScale");
            TweenService:Create(UIStroke, TweenInfo_new2(((type(Attribute6) ~= "number" or Attribute6 <= 0) and 1 or Attribute6) * 0.3, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), {
                Transparency = v157 and 0 or 0.75
            }):Play();
            local Tier = Frame.Tier;
            local TweenInfo_new3 = TweenInfo.new;
            local Attribute7 = script:GetAttribute("TimeScale");
            TweenService:Create(Tier, TweenInfo_new3(((type(Attribute7) ~= "number" or Attribute7 <= 0) and 1 or Attribute7) * 0.3, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), {
                TextTransparency = (v157 or v158) and 0 or 0.35
            }):Play();

            for i2, v2 in v.Pips do
                local v159 = {
                    BackgroundTransparency = u76 >= v156.First + i2 - 1 and 0 or 0.75
                };
                local TweenInfo_new4 = TweenInfo.new;
                local Attribute8 = script:GetAttribute("TimeScale");
                TweenService:Create(v2, TweenInfo_new4(((type(Attribute8) ~= "number" or Attribute8 <= 0) and 1 or Attribute8) * 0.25, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), v159):Play();
            end;
        end;
    end;

    local function SetTier(p160: number?) -- Line: 637
        -- upvalues: u77 (ref), u8 (ref), u85 (ref), table_clone_ret (copy), u76 (ref), u82 (ref), u84 (ref), SetTierVisuals (copy), u88 (ref), UpdateLadder (copy), Counter (copy), Fill (copy), TweenService (ref), u67 (copy), Status (copy), u56 (copy), u81 (ref), Delay (ref), u79 (ref), u46 (copy)
        local v161 = p160 ~= u77;
        u77 = p160;
        local v162;

        if p160 then
            v162 = u8[p160];
        else
            v162 = p160;
        end;

        local v163;

        if v162 then
            if v162.Rarity == "Mythical" then
                v163 = Color3.fromHSV(u85 % 1, 0.85, 1);
            else
                v163 = table_clone_ret[v162.Rarity];
            end;
        else
            v163 = table_clone_ret.Common;
        end;

        local v164 = not v162 and 0 or (u76 - v162.First + 1) / (v162.Last - v162.First + 1);
        u82 = math.clamp(u76 / 13, 0, 1);

        if v162 and v162.Rarity == "Mythical" then
            u84 = 0;
        end;

        SetTierVisuals(v163, (math.min(not v162 and 0 or 0.14 + p160 * 0.12 + v164 * 0.06, 0.95)));
        local v165;

        if p160 then
            v165 = u8[p160 + 1];
        else
            v165 = p160;
        end;

        local v166;

        if v165 == nil then
            v166 = false;
        else
            v166 = u76 == v165.First - 1;
        end;

        u88 = v166;
        UpdateLadder();
        Counter.Text = "SAFE " .. u76 .. " / " .. 13;
        local v167 = {
            Size = UDim2.fromScale(u76 / 13, 1)
        };
        local TweenInfo_new = TweenInfo.new;
        local Attribute5 = script:GetAttribute("TimeScale");
        TweenService:Create(Fill, TweenInfo_new(((type(Attribute5) ~= "number" or Attribute5 <= 0) and 1 or Attribute5) * 0.3, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), v167):Play();

        if v161 and v162 then
            local Frame = u67[p160].Frame;
            local v168 = Frame:FindFirstChildOfClass("UIScale");

            if not v168 then
                v168 = Instance.new("UIScale");
                v168.Parent = Frame;
            end;

            v168.Scale = 1.15;
            local Back = Enum.EasingStyle.Back;
            local TweenInfo_new2 = TweenInfo.new;
            local Attribute6 = script:GetAttribute("TimeScale");
            TweenService:Create(v168, TweenInfo_new2(((type(Attribute6) ~= "number" or Attribute6 <= 0) and 1 or Attribute6) * 0.4, Back or Enum.EasingStyle.Quart, Enum.EasingDirection.Out), {
                Scale = 1
            }):Play();
            Status.Text = string.upper(v162.Rarity) .. " REACHED!";
            Status.TextColor3 = v163;

            if p160 > 1 then
                local v169 = 0.9 + p160 * 0.08;
                local Sparkle2 = u56.Sparkle;

                if Sparkle2 then
                    if v169 then
                        Sparkle2.PlaybackSpeed = v169;
                    end;

                    Sparkle2.Volume = 0.35;
                    Sparkle2.TimePosition = 0;
                    Sparkle2:Play();
                end;

                local u170 = u81;
                u81 = math.min(u170 + 0.35, 1);
                Delay(0.25, function() -- Line: 665
                    -- upvalues: u79 (ref), u81 (ref), u170 (copy)
                    if not u79 then
                        u81 = u170;
                    end;
                end);
            end;

            if u46.OnTierChanged then
                task.spawn(u46.OnTierChanged, v162.Rarity, v163);
            end;
        end;
    end;

    local function Unveil(p171: any, u172: boolean) -- Line: 674
        -- upvalues: u58 (copy), Random_new_ret (copy), Delay (ref), RevealAnimated (copy), Color3_fromRGB_ret4 (ref), Color3_fromRGB_ret3 (ref), Color3_fromRGB_ret2 (ref), u52 (copy), Templates (copy), TweenService (ref), Color3_fromRGB_ret (ref), u83 (ref), u56 (copy)
        local v173 = {};

        for _, v in u58 do
            if not v.Open then
                table.insert(v173, v);
            end;
        end;

        for i = #v173, 2, -1 do
            local v174 = Random_new_ret:NextInteger(1, i);
            local v175 = v173[i];
            v173[i] = v173[v174];
            v173[v174] = v175;
            local _ = i;
        end;

        for i = 1, math.min(3 - (u172 and 0 or 1), #v173) do
            v173[i].Mine = true;
            local _ = i;
        end;

        local v176 = 0;

        for _, v in v173 do
            local v177 = math.sqrt((v.Column - p171.Column) ^ 2 + (v.Row - p171.Row) ^ 2) * 0.11;
            v176 = math.max(v176, v177);
            Delay(v177, function() -- Line: 691
                -- upvalues: v (copy), RevealAnimated (ref), u172 (copy), Color3_fromRGB_ret4 (ref), Color3_fromRGB_ret3 (ref), Color3_fromRGB_ret2 (ref), u52 (ref), Templates (ref), Delay (ref), TweenService (ref), Color3_fromRGB_ret (ref), u83 (ref), u56 (ref)
                v.Open = true;

                if not v.Mine then
                    local Frame = v.Frame;
                    local TweenInfo_new = TweenInfo.new;
                    local Attribute5 = script:GetAttribute("TimeScale");
                    TweenService:Create(Frame, TweenInfo_new(((type(Attribute5) ~= "number" or Attribute5 <= 0) and 1 or Attribute5) * 0.3, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), {
                        BackgroundTransparency = 0.6
                    }):Play();

                    return;
                end;

                RevealAnimated(v, "Mine");
                local v178;

                if u172 then
                    v178 = Color3_fromRGB_ret4;
                else
                    v178 = Color3_fromRGB_ret3;
                end;

                v.Frame.BackgroundColor3 = v178;

                if u172 then
                    v.Face.Mine.Body.Light.BackgroundColor3 = Color3_fromRGB_ret2;
                    v.Frame.UIStroke.Color = Color3_fromRGB_ret2;
                    local v179 = v;
                    local v180 = Color3_fromRGB_ret2;
                    local v181 = v179.Button.AbsolutePosition + v179.Button.AbsoluteSize / 2 - u52.AbsolutePosition;

                    for i = 1, 1 do
                        local u182 = Templates.Ring:Clone();
                        u182.Position = UDim2.fromOffset(v181.X, v181.Y);
                        u182.Size = UDim2.fromScale(0.02, 0.02);
                        u182.UIStroke.Color = v180;
                        u182.ZIndex = 30;
                        u182.Parent = u52;
                        local u183 = i * 0.12 + 0.45;
                        local u184 = 0.08;
                        Delay((i - 1) * 0.07, function() -- Line: 447
                            -- upvalues: u182 (copy), u183 (copy), u184 (copy), i (copy), TweenService (ref)
                            local v185 = {
                                Size = UDim2.fromScale(u184 * (1 - (i - 1) * 0.18), u184 * (1 - (i - 1) * 0.18))
                            };
                            local Quint = Enum.EasingStyle.Quint;
                            local TweenInfo_new = TweenInfo.new;
                            local Attribute5 = script:GetAttribute("TimeScale");
                            TweenService:Create(u182, TweenInfo_new(u183 * ((type(Attribute5) ~= "number" or Attribute5 <= 0) and 1 or Attribute5), Quint or Enum.EasingStyle.Quart, Enum.EasingDirection.Out), v185):Play();
                            local UIStroke = u182.UIStroke;
                            local Quad = Enum.EasingStyle.Quad;
                            local In = Enum.EasingDirection.In;
                            local TweenInfo_new2 = TweenInfo.new;
                            local Attribute6 = script:GetAttribute("TimeScale");
                            TweenService:Create(UIStroke, TweenInfo_new2(u183 * ((type(Attribute6) ~= "number" or Attribute6 <= 0) and 1 or Attribute6), Quad or Enum.EasingStyle.Quart, In or Enum.EasingDirection.Out), {
                                Transparency = 1,
                                Thickness = 1
                            }):Play();
                        end);
                        Delay(u183 + 0.3, u182.Destroy, u182);
                        local _ = i;
                    end;
                else
                    v.Frame.UIStroke.Color = Color3_fromRGB_ret;
                    u83 = math.max(u83, 6);
                    local v186 = v;
                    local v187 = Color3_fromRGB_ret;
                    local v188 = v186.Button.AbsolutePosition + v186.Button.AbsoluteSize / 2 - u52.AbsolutePosition;

                    for i = 1, 1 do
                        local u189 = Templates.Ring:Clone();
                        u189.Position = UDim2.fromOffset(v188.X, v188.Y);
                        u189.Size = UDim2.fromScale(0.02, 0.02);
                        u189.UIStroke.Color = v187;
                        u189.ZIndex = 30;
                        u189.Parent = u52;
                        local u190 = i * 0.12 + 0.45;
                        local u191 = 0.08;
                        Delay((i - 1) * 0.07, function() -- Line: 447
                            -- upvalues: u189 (copy), u190 (copy), u191 (copy), i (copy), TweenService (ref)
                            local v192 = {
                                Size = UDim2.fromScale(u191 * (1 - (i - 1) * 0.18), u191 * (1 - (i - 1) * 0.18))
                            };
                            local Quint = Enum.EasingStyle.Quint;
                            local TweenInfo_new = TweenInfo.new;
                            local Attribute5 = script:GetAttribute("TimeScale");
                            TweenService:Create(u189, TweenInfo_new(u190 * ((type(Attribute5) ~= "number" or Attribute5 <= 0) and 1 or Attribute5), Quint or Enum.EasingStyle.Quart, Enum.EasingDirection.Out), v192):Play();
                            local UIStroke = u189.UIStroke;
                            local Quad = Enum.EasingStyle.Quad;
                            local In = Enum.EasingDirection.In;
                            local TweenInfo_new2 = TweenInfo.new;
                            local Attribute6 = script:GetAttribute("TimeScale");
                            TweenService:Create(UIStroke, TweenInfo_new2(u190 * ((type(Attribute6) ~= "number" or Attribute6 <= 0) and 1 or Attribute6), Quad or Enum.EasingStyle.Quart, In or Enum.EasingDirection.Out), {
                                Transparency = 1,
                                Thickness = 1
                            }):Play();
                        end);
                        Delay(u190 + 0.3, u189.Destroy, u189);
                        local _ = i;
                    end;
                end;

                local Click = u56.Click;

                if not Click then
                    return;
                end;

                Click.PlaybackSpeed = 0.8;
                Click.Volume = 0.5;
                Click.TimePosition = 0;
                Click:Play();
            end);
        end;

        local task_wait = task.wait;
        local Attribute5 = script:GetAttribute("TimeScale");
        task_wait((v176 + 0.6 or 0) * ((type(Attribute5) ~= "number" or Attribute5 <= 0) and 1 or Attribute5));
    end;

    local function Explode(p193) -- Line: 714
        -- upvalues: u79 (ref), Color3_fromRGB_ret (ref), TweenService (ref), Delay (ref), u56 (copy), Burst (copy), Sparkle (copy), Flash (copy), u83 (ref), Common (ref), u81 (ref), u77 (ref), u8 (ref), Status (copy), table_clone_ret (copy), Unveil (copy)
        u79 = true;
        p193.Mine = true;
        p193.Frame.BackgroundColor3 = Color3_fromRGB_ret;
        p193.Face.Mine.Visible = true;
        local Mine = p193.Face.Mine;
        local u194 = Mine:FindFirstChildOfClass("UIScale");

        if not u194 then
            u194 = Instance.new("UIScale");
            u194.Parent = Mine;
        end;

        u194.Scale = 0.2;
        local Back = Enum.EasingStyle.Back;
        local TweenInfo_new = TweenInfo.new;
        local Attribute5 = script:GetAttribute("TimeScale");
        TweenService:Create(u194, TweenInfo_new(((type(Attribute5) ~= "number" or Attribute5 <= 0) and 1 or Attribute5) * 0.25, Back or Enum.EasingStyle.Quart, Enum.EasingDirection.Out), {
            Scale = 1.25
        }):Play();
        Delay(0.25, function() -- Line: 722
            -- upvalues: u194 (copy), TweenService (ref)
            local TweenInfo_new2 = TweenInfo.new;
            local Attribute6 = script:GetAttribute("TimeScale");
            TweenService:Create(u194, TweenInfo_new2(((type(Attribute6) ~= "number" or Attribute6 <= 0) and 1 or Attribute6) * 0.2, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), {
                Scale = 1
            }):Play();
        end);
        local Explosion = u56.Explosion;

        if Explosion then
            Explosion.PlaybackSpeed = 1;
            Explosion.Volume = 0.6;
            Explosion.TimePosition = 0;
            Explosion:Play();
        end;

        if u56.Heartbeat then
            u56.Heartbeat:Stop();
        end;

        Burst(p193, Color3.new(1, 1, 1), 0.55, 3);
        Burst(p193, Color3.fromRGB(255, 150, 40), 0.4, 2);
        Sparkle(p193, Color3.fromRGB(255, 170, 60), 36);
        Flash.BackgroundTransparency = 0.25;
        local Quad = Enum.EasingStyle.Quad;
        local TweenInfo_new2 = TweenInfo.new;
        local Attribute6 = script:GetAttribute("TimeScale");
        TweenService:Create(Flash, TweenInfo_new2(((type(Attribute6) ~= "number" or Attribute6 <= 0) and 1 or Attribute6) * 0.5, Quad or Enum.EasingStyle.Quart, Enum.EasingDirection.Out), {
            BackgroundTransparency = 1
        }):Play();
        u83 = 28;
        local u195 = Common;
        local u196 = u81;
        Common = Color3_fromRGB_ret;
        u81 = 1;
        Delay(0.55, function() -- Line: 735
            -- upvalues: Common (ref), u195 (copy), u81 (ref), u196 (copy)
            Common = u195;
            u81 = u196;
        end);
        local v197 = u77 and u8[u77];
        Status.Text = "BOOM! " .. (not v197 and "COMMON" or string.upper(v197.Rarity)) .. " SECURED";
        local v198;

        if v197 then
            v198 = table_clone_ret[v197.Rarity];
        else
            v198 = table_clone_ret.Common;
        end;

        Status.TextColor3 = v198;
        local task_wait = task.wait;
        local Attribute7 = script:GetAttribute("TimeScale");
        task_wait(0.6 * ((type(Attribute7) ~= "number" or Attribute7 <= 0) and 1 or Attribute7));
        Unveil(p193, false);
    end;

    local function Clear(p199) -- Line: 746
        -- upvalues: u79 (ref), u56 (copy), Status (copy), Flash (copy), TweenService (ref), u81 (ref), u85 (ref), u52 (copy), Templates (copy), Delay (ref), Unveil (copy)
        u79 = true;

        if u56.Heartbeat then
            u56.Heartbeat:Stop();
        end;

        Status.Text = "BOARD CLEARED!";
        Flash.BackgroundColor3 = Color3.new(1, 1, 1);
        Flash.BackgroundTransparency = 0.35;
        local Quad = Enum.EasingStyle.Quad;
        local TweenInfo_new = TweenInfo.new;
        local Attribute5 = script:GetAttribute("TimeScale");
        TweenService:Create(Flash, TweenInfo_new(((type(Attribute5) ~= "number" or Attribute5 <= 0) and 1 or Attribute5) * 0.8, Quad or Enum.EasingStyle.Quart, Enum.EasingDirection.Out), {
            BackgroundTransparency = 1
        }):Play();
        local Sparkle2 = u56.Sparkle;

        if Sparkle2 then
            Sparkle2.PlaybackSpeed = 1;
            Sparkle2.Volume = 0.6;
            Sparkle2.TimePosition = 0;
            Sparkle2:Play();
        end;

        u81 = 1;
        local Color3_fromHSV_ret = Color3.fromHSV((u85 + 0) % 1, 0.85, 1);
        local v200 = p199.Button.AbsolutePosition + p199.Button.AbsoluteSize / 2 - u52.AbsolutePosition;

        for i = 1, 1 do
            local u201 = Templates.Ring:Clone();
            u201.Position = UDim2.fromOffset(v200.X, v200.Y);
            u201.Size = UDim2.fromScale(0.02, 0.02);
            u201.UIStroke.Color = Color3_fromHSV_ret;
            u201.ZIndex = 30;
            u201.Parent = u52;
            local u202 = i * 0.12 + 0.45;
            local u203 = 0.7;
            Delay((i - 1) * 0.07, function() -- Line: 447
                -- upvalues: u201 (copy), u202 (copy), u203 (copy), i (copy), TweenService (ref)
                local v204 = {
                    Size = UDim2.fromScale(u203 * (1 - (i - 1) * 0.18), u203 * (1 - (i - 1) * 0.18))
                };
                local Quint = Enum.EasingStyle.Quint;
                local TweenInfo_new2 = TweenInfo.new;
                local Attribute6 = script:GetAttribute("TimeScale");
                TweenService:Create(u201, TweenInfo_new2(u202 * ((type(Attribute6) ~= "number" or Attribute6 <= 0) and 1 or Attribute6), Quint or Enum.EasingStyle.Quart, Enum.EasingDirection.Out), v204):Play();
                local UIStroke = u201.UIStroke;
                local Quad2 = Enum.EasingStyle.Quad;
                local In = Enum.EasingDirection.In;
                local TweenInfo_new3 = TweenInfo.new;
                local Attribute7 = script:GetAttribute("TimeScale");
                TweenService:Create(UIStroke, TweenInfo_new3(u202 * ((type(Attribute7) ~= "number" or Attribute7 <= 0) and 1 or Attribute7), Quad2 or Enum.EasingStyle.Quart, In or Enum.EasingDirection.Out), {
                    Transparency = 1,
                    Thickness = 1
                }):Play();
            end);
            Delay(u202 + 0.3, u201.Destroy, u201);
            local _ = i;
        end;

        local Color3_fromHSV_ret2 = Color3.fromHSV((u85 + 0.3333333333333333) % 1, 0.85, 1);
        local v205 = p199.Button.AbsolutePosition + p199.Button.AbsoluteSize / 2 - u52.AbsolutePosition;

        for i = 1, 1 do
            local u206 = Templates.Ring:Clone();
            u206.Position = UDim2.fromOffset(v205.X, v205.Y);
            u206.Size = UDim2.fromScale(0.02, 0.02);
            u206.UIStroke.Color = Color3_fromHSV_ret2;
            u206.ZIndex = 30;
            u206.Parent = u52;
            local u207 = i * 0.12 + 0.45;
            local u208 = 0.58;
            Delay((i - 1) * 0.07, function() -- Line: 447
                -- upvalues: u206 (copy), u207 (copy), u208 (copy), i (copy), TweenService (ref)
                local v209 = {
                    Size = UDim2.fromScale(u208 * (1 - (i - 1) * 0.18), u208 * (1 - (i - 1) * 0.18))
                };
                local Quint = Enum.EasingStyle.Quint;
                local TweenInfo_new2 = TweenInfo.new;
                local Attribute6 = script:GetAttribute("TimeScale");
                TweenService:Create(u206, TweenInfo_new2(u207 * ((type(Attribute6) ~= "number" or Attribute6 <= 0) and 1 or Attribute6), Quint or Enum.EasingStyle.Quart, Enum.EasingDirection.Out), v209):Play();
                local UIStroke = u206.UIStroke;
                local Quad2 = Enum.EasingStyle.Quad;
                local In = Enum.EasingDirection.In;
                local TweenInfo_new3 = TweenInfo.new;
                local Attribute7 = script:GetAttribute("TimeScale");
                TweenService:Create(UIStroke, TweenInfo_new3(u207 * ((type(Attribute7) ~= "number" or Attribute7 <= 0) and 1 or Attribute7), Quad2 or Enum.EasingStyle.Quart, In or Enum.EasingDirection.Out), {
                    Transparency = 1,
                    Thickness = 1
                }):Play();
            end);
            Delay(u207 + 0.3, u206.Destroy, u206);
            local _ = i;
        end;

        local Color3_fromHSV_ret3 = Color3.fromHSV((u85 + 0.6666666666666666) % 1, 0.85, 1);
        local v210 = p199.Button.AbsolutePosition + p199.Button.AbsoluteSize / 2 - u52.AbsolutePosition;

        for i = 1, 1 do
            local u211 = Templates.Ring:Clone();
            u211.Position = UDim2.fromOffset(v210.X, v210.Y);
            u211.Size = UDim2.fromScale(0.02, 0.02);
            u211.UIStroke.Color = Color3_fromHSV_ret3;
            u211.ZIndex = 30;
            u211.Parent = u52;
            local u212 = i * 0.12 + 0.45;
            local u213 = 0.45999999999999996;
            Delay((i - 1) * 0.07, function() -- Line: 447
                -- upvalues: u211 (copy), u212 (copy), u213 (copy), i (copy), TweenService (ref)
                local v214 = {
                    Size = UDim2.fromScale(u213 * (1 - (i - 1) * 0.18), u213 * (1 - (i - 1) * 0.18))
                };
                local Quint = Enum.EasingStyle.Quint;
                local TweenInfo_new2 = TweenInfo.new;
                local Attribute6 = script:GetAttribute("TimeScale");
                TweenService:Create(u211, TweenInfo_new2(u212 * ((type(Attribute6) ~= "number" or Attribute6 <= 0) and 1 or Attribute6), Quint or Enum.EasingStyle.Quart, Enum.EasingDirection.Out), v214):Play();
                local UIStroke = u211.UIStroke;
                local Quad2 = Enum.EasingStyle.Quad;
                local In = Enum.EasingDirection.In;
                local TweenInfo_new3 = TweenInfo.new;
                local Attribute7 = script:GetAttribute("TimeScale");
                TweenService:Create(UIStroke, TweenInfo_new3(u212 * ((type(Attribute7) ~= "number" or Attribute7 <= 0) and 1 or Attribute7), Quad2 or Enum.EasingStyle.Quart, In or Enum.EasingDirection.Out), {
                    Transparency = 1,
                    Thickness = 1
                }):Play();
            end);
            Delay(u212 + 0.3, u211.Destroy, u211);
            local _ = i;
        end;

        local task_wait = task.wait;
        local Attribute6 = script:GetAttribute("TimeScale");
        task_wait(0.5 * ((type(Attribute6) ~= "number" or Attribute6 <= 0) and 1 or Attribute6));
        Unveil(p199, true);
        Status.Text = "MYTHICAL SECURED!";
        local v215 = Status;
        local v216 = v215:FindFirstChildOfClass("UIScale");

        if not v216 then
            v216 = Instance.new("UIScale");
            v216.Parent = v215;
        end;

        for i = 1, 3 do
            v216.Scale = 1.3;
            local Back = Enum.EasingStyle.Back;
            local TweenInfo_new2 = TweenInfo.new;
            local Attribute7 = script:GetAttribute("TimeScale");
            TweenService:Create(v216, TweenInfo_new2(((type(Attribute7) ~= "number" or Attribute7 <= 0) and 1 or Attribute7) * 0.5, Back or Enum.EasingStyle.Quart, Enum.EasingDirection.Out), {
                Scale = 1
            }):Play();
            local task_wait2 = task.wait;
            local Attribute8 = script:GetAttribute("TimeScale");
            task_wait2(0.8 * ((type(Attribute8) ~= "number" or Attribute8 <= 0) and 1 or Attribute8));
            local _ = i;
        end;
    end;

    local function Pick(p217) -- Line: 771
        -- upvalues: u78 (ref), u79 (ref), u75 (ref), u87 (ref), TweenService (ref), u56 (copy), u88 (ref), u77 (ref), u82 (ref), u13 (ref), u89 (ref), u51 (copy), Explode (copy), u76 (ref), u8 (ref), u85 (ref), table_clone_ret (copy), RevealAnimated (copy), ColorSequence_new_ret (ref), SetTier (copy), Status (copy), Clear (copy)
        if u78 or (u79 or p217.Open) then
            return;
        end;

        u78 = true;
        u75 = u75 + 1;
        p217.Open = true;
        u87 = nil;
        local Hover = p217.Frame.Hover;
        local TweenInfo_new = TweenInfo.new;
        local Attribute5 = script:GetAttribute("TimeScale");
        TweenService:Create(Hover, TweenInfo_new(((type(Attribute5) ~= "number" or Attribute5 <= 0) and 1 or Attribute5) * 0.1, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), {
            BackgroundTransparency = 1
        }):Play();
        local Click = u56.Click;

        if Click then
            Click.PlaybackSpeed = 1;
            Click.Volume = 0.5;
            Click.TimePosition = 0;
            Click:Play();
        end;

        local Scale = p217.Scale;
        local Quad = Enum.EasingStyle.Quad;
        local TweenInfo_new2 = TweenInfo.new;
        local Attribute6 = script:GetAttribute("TimeScale");
        TweenService:Create(Scale, TweenInfo_new2(((type(Attribute6) ~= "number" or Attribute6 <= 0) and 1 or Attribute6) * 0.08, Quad or Enum.EasingStyle.Quart, Enum.EasingDirection.Out), {
            Scale = 0.9
        }):Play();
        local v218;

        if u88 then
            v218 = u77;
        else
            v218 = nil;
        end;

        local v219 = u82 ^ 1.4 * 0.55 + 0.08 + (v218 and (u13[v218] or 0) or 0);
        local Drumroll = u56.Drumroll;

        if v218 then
            u89 = true;

            if Drumroll then
                Drumroll.Volume = 0;
                Drumroll.TimePosition = 0;
                Drumroll:Play();
                local Quad2 = Enum.EasingStyle.Quad;
                local In = Enum.EasingDirection.In;
                local TweenInfo_new3 = TweenInfo.new;
                local Attribute7 = script:GetAttribute("TimeScale");
                TweenService:Create(Drumroll, TweenInfo_new3(v219 * ((type(Attribute7) ~= "number" or Attribute7 <= 0) and 1 or Attribute7), Quad2 or Enum.EasingStyle.Quart, In or Enum.EasingDirection.Out), {
                    Volume = 1.2
                }):Play();
            end;
        end;

        local task_wait = task.wait;
        local Attribute7 = script:GetAttribute("TimeScale");
        task_wait((v219 or 0) * ((type(Attribute7) ~= "number" or Attribute7 <= 0) and 1 or Attribute7));
        u89 = false;

        if v218 and Drumroll then
            local TweenInfo_new3 = TweenInfo.new;
            local Attribute8 = script:GetAttribute("TimeScale");
            local v220 = TweenService:Create(Drumroll, TweenInfo_new3(((type(Attribute8) ~= "number" or Attribute8 <= 0) and 1 or Attribute8) * 0.3, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), {
                Volume = 0
            });
            v220:Play();
            v220.Completed:Connect(function() -- Line: 797
                -- upvalues: Drumroll (copy)
                Drumroll:Stop();
            end);
        end;

        local Scale2 = p217.Scale;
        local Back = Enum.EasingStyle.Back;
        local TweenInfo_new3 = TweenInfo.new;
        local Attribute8 = script:GetAttribute("TimeScale");
        TweenService:Create(Scale2, TweenInfo_new3(((type(Attribute8) ~= "number" or Attribute8 <= 0) and 1 or Attribute8) * 0.12, Back or Enum.EasingStyle.Quart, Enum.EasingDirection.Out), {
            Scale = 1
        }):Play();

        if u75 == u51 then
            Explode(p217);
        else
            u76 = u76 + 1;
            local v221 = u76;
            local v222 = nil;

            for i, v in u8 do
                if v.First <= v221 and v221 <= v.Last then
                    v222 = i;
                    break;
                end;
            end;

            local v223 = v222 ~= u77;
            local v224 = u8[v222].Rarity == "Mythical";
            local v225;

            if v224 then
                v225 = Color3.fromHSV(u85 % 1, 0.85, 1);
            else
                v225 = table_clone_ret[u8[v222].Rarity];
            end;

            RevealAnimated(p217, "Safe", v225);

            if v224 then
                p217.Face.Safe.BackgroundColor3 = Color3.new(1, 1, 1);
                p217.Face.Safe.UIGradient.Color = ColorSequence_new_ret;
                p217.Face.Safe.UIStroke.Color = Color3.new(1, 1, 1);
            end;

            local v226 = u76 * 0.045 + 1;
            local WheelClick = u56.WheelClick;

            if WheelClick then
                if v226 then
                    WheelClick.PlaybackSpeed = v226;
                end;

                WheelClick.Volume = 0.45;
                WheelClick.TimePosition = 0;
                WheelClick:Play();
            end;

            SetTier(v222);

            if u76 >= 13 then
                local v227 = Status;
                local v228 = v227:FindFirstChildOfClass("UIScale");

                if not v228 then
                    v228 = Instance.new("UIScale");
                    v228.Parent = v227;
                end;

                v228.Scale = 1.35;
                local Back2 = Enum.EasingStyle.Back;
                local TweenInfo_new4 = TweenInfo.new;
                local Attribute9 = script:GetAttribute("TimeScale");
                TweenService:Create(v228, TweenInfo_new4(((type(Attribute9) ~= "number" or Attribute9 <= 0) and 1 or Attribute9) * 0.6, Back2 or Enum.EasingStyle.Quart, Enum.EasingDirection.Out), {
                    Scale = 1
                }):Play();
                local task_wait2 = task.wait;
                local Attribute10 = script:GetAttribute("TimeScale");
                task_wait2(1.6 * ((type(Attribute10) ~= "number" or Attribute10 <= 0) and 1 or Attribute10));
                Clear(p217);
            elseif not v223 then
                local v229 = u8[v222 + 1];
                Status.Text = v229.First - u76 .. " MORE FOR " .. string.upper(v229.Rarity);
                Status.TextColor3 = table_clone_ret[v229.Rarity]:Lerp(Color3.new(1, 1, 1), 0.4);
            end;
        end;

        u78 = false;
    end;

    for _, v in u58 do
        local Button = v.Button;
        Button.MouseEnter:Connect(function() -- Line: 838
            -- upvalues: v (copy), u79 (ref), u87 (ref), u56 (copy), TweenService (ref)
            if v.Open or u79 then
                return;
            end;

            u87 = v;
            local Hover = u56.Hover;

            if Hover then
                Hover.PlaybackSpeed = 1;
                Hover.Volume = 0.3;
                Hover.TimePosition = 0;
                Hover:Play();
            end;

            local Hover2 = v.Frame.Hover;
            local TweenInfo_new = TweenInfo.new;
            local Attribute5 = script:GetAttribute("TimeScale");
            TweenService:Create(Hover2, TweenInfo_new(((type(Attribute5) ~= "number" or Attribute5 <= 0) and 1 or Attribute5) * 0.12, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), {
                BackgroundTransparency = 0.88
            }):Play();
            local Scale = v.Scale;
            local TweenInfo_new2 = TweenInfo.new;
            local Attribute6 = script:GetAttribute("TimeScale");
            TweenService:Create(Scale, TweenInfo_new2(((type(Attribute6) ~= "number" or Attribute6 <= 0) and 1 or Attribute6) * 0.12, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), {
                Scale = 1.05
            }):Play();
        end);
        Button.MouseLeave:Connect(function() -- Line: 845
            -- upvalues: u87 (ref), v (copy), TweenService (ref)
            if u87 == v then
                u87 = nil;
            end;

            if v.Open then
                return;
            end;

            local Hover = v.Frame.Hover;
            local TweenInfo_new = TweenInfo.new;
            local Attribute5 = script:GetAttribute("TimeScale");
            TweenService:Create(Hover, TweenInfo_new(((type(Attribute5) ~= "number" or Attribute5 <= 0) and 1 or Attribute5) * 0.15, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), {
                BackgroundTransparency = 1
            }):Play();
            local Scale = v.Scale;
            local TweenInfo_new2 = TweenInfo.new;
            local Attribute6 = script:GetAttribute("TimeScale");
            TweenService:Create(Scale, TweenInfo_new2(((type(Attribute6) ~= "number" or Attribute6 <= 0) and 1 or Attribute6) * 0.15, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), {
                Scale = 1
            }):Play();
        end);
        Button.Activated:Connect(function() -- Line: 851
            -- upvalues: u80 (ref), Pick (copy), v (copy)
            if u80 then
                return;
            end;

            task.spawn(Pick, v);
        end);
    end;

    local u230 = Auto:FindFirstChildOfClass("UIScale");

    if not u230 then
        u230 = Instance.new("UIScale");
        u230.Parent = Auto;
    end;

    local function PaintAuto() -- Line: 859
        -- upvalues: Auto (copy), u80 (ref), u5 (ref), u4 (ref)
        local Frame = Auto.Detail.Frame;
        local v231;

        if u80 then
            v231 = u5;
        else
            v231 = u4;
        end;

        Frame.TextLabel.Text = u80 and "STOP AUTO" or "AUTO PICK";
        Frame.BackgroundColor3 = v231.Background;
        Frame.Select.UIGradient.Color = ColorSequence.new(v231.SelectGradient);
        Frame.UIGradient.Color = v231.UIGradient;
        Frame.Effect.Color = v231.Stroke;
    end;

    local Frame = Auto.Detail.Frame;
    local v232;

    if u80 then
        v232 = u5;
    else
        v232 = u4;
    end;

    Frame.TextLabel.Text = u80 and "STOP AUTO" or "AUTO PICK";
    Frame.BackgroundColor3 = v232.Background;
    Frame.Select.UIGradient.Color = ColorSequence.new(v232.SelectGradient);
    Frame.UIGradient.Color = v232.UIGradient;
    Frame.Effect.Color = v232.Stroke;
    Auto.MouseEnter:Connect(function() -- Line: 869
        -- upvalues: u79 (ref), u56 (copy), u230 (copy), TweenService (ref)
        if u79 then
            return;
        end;

        local Hover = u56.Hover;

        if Hover then
            Hover.PlaybackSpeed = 1;
            Hover.Volume = 0.3;
            Hover.TimePosition = 0;
            Hover:Play();
        end;

        local TweenInfo_new = TweenInfo.new;
        local Attribute5 = script:GetAttribute("TimeScale");
        TweenService:Create(u230, TweenInfo_new(((type(Attribute5) ~= "number" or Attribute5 <= 0) and 1 or Attribute5) * 0.12, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), {
            Scale = 1.05
        }):Play();
    end);
    Auto.MouseLeave:Connect(function() -- Line: 874
        -- upvalues: u230 (copy), TweenService (ref)
        local TweenInfo_new = TweenInfo.new;
        local Attribute5 = script:GetAttribute("TimeScale");
        TweenService:Create(u230, TweenInfo_new(((type(Attribute5) ~= "number" or Attribute5 <= 0) and 1 or Attribute5) * 0.15, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), {
            Scale = 1
        }):Play();
    end);
    Auto.Activated:Connect(function() -- Line: 877
        -- upvalues: u79 (ref), u80 (ref), u56 (copy), u230 (copy), TweenService (ref), Auto (copy), u5 (ref), u4 (ref), u52 (copy), u78 (ref), u58 (copy), Pick (copy), Random_new_ret (copy)
        if u79 then
            return;
        end;

        u80 = not u80;
        local Click = u56.Click;

        if Click then
            Click.PlaybackSpeed = 1;
            Click.Volume = 0.5;
            Click.TimePosition = 0;
            Click:Play();
        end;

        u230.Scale = 0.9;
        local Back = Enum.EasingStyle.Back;
        local TweenInfo_new = TweenInfo.new;
        local Attribute5 = script:GetAttribute("TimeScale");
        TweenService:Create(u230, TweenInfo_new(((type(Attribute5) ~= "number" or Attribute5 <= 0) and 1 or Attribute5) * 0.25, Back or Enum.EasingStyle.Quart, Enum.EasingDirection.Out), {
            Scale = 1
        }):Play();
        local Frame2 = Auto.Detail.Frame;
        local v233;

        if u80 then
            v233 = u5;
        else
            v233 = u4;
        end;

        Frame2.TextLabel.Text = u80 and "STOP AUTO" or "AUTO PICK";
        Frame2.BackgroundColor3 = v233.Background;
        Frame2.Select.UIGradient.Color = ColorSequence.new(v233.SelectGradient);
        Frame2.UIGradient.Color = v233.UIGradient;
        Frame2.Effect.Color = v233.Stroke;

        if not u80 then
            return;
        end;

        task.spawn(function() -- Line: 885
            -- upvalues: u80 (ref), u79 (ref), u52 (ref), u78 (ref), u58 (ref), Pick (ref), Random_new_ret (ref)
            while u80 and (not u79 and u52.Parent) do
                if not u78 then
                    local v234 = {};

                    for _, v in u58 do
                        if not v.Open then
                            table.insert(v234, v);
                        end;
                    end;

                    if #v234 == 0 then
                        break;
                    end;

                    Pick(v234[Random_new_ret:NextInteger(1, #v234)]);
                end;

                local task_wait = task.wait;
                local Attribute6 = script:GetAttribute("TimeScale");
                task_wait(0.15 * ((type(Attribute6) ~= "number" or Attribute6 <= 0) and 1 or Attribute6));
            end;
        end);
    end);
    u52.Parent = u46.Parent;
    u52.Visible = true;
    v53.Scale = 0.6;
    Board.Position = u54 + UDim2.fromScale(0, 0.06);
    local v235 = {
        BackgroundTransparency = v50 == "Side" and 0.75 or 0.45
    };
    local TweenInfo_new = TweenInfo.new;
    local Attribute5 = script:GetAttribute("TimeScale");
    TweenService:Create(Dim, TweenInfo_new(((type(Attribute5) ~= "number" or Attribute5 <= 0) and 1 or Attribute5) * 0.4, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), v235):Play();
    local Back = Enum.EasingStyle.Back;
    local TweenInfo_new2 = TweenInfo.new;
    local Attribute6 = script:GetAttribute("TimeScale");
    TweenService:Create(v53, TweenInfo_new2(((type(Attribute6) ~= "number" or Attribute6 <= 0) and 1 or Attribute6) * 0.45, Back or Enum.EasingStyle.Quart, Enum.EasingDirection.Out), {
        Scale = v55
    }):Play();
    local Back2 = Enum.EasingStyle.Back;
    local TweenInfo_new3 = TweenInfo.new;
    local Attribute7 = script:GetAttribute("TimeScale");
    TweenService:Create(Board, TweenInfo_new3(((type(Attribute7) ~= "number" or Attribute7 <= 0) and 1 or Attribute7) * 0.45, Back2 or Enum.EasingStyle.Quart, Enum.EasingDirection.Out), {
        Position = u54
    }):Play();
    SetTierVisuals(table_clone_ret.Common, 0, true);
    Board.Glow.ImageTransparency = 1;
    UpdateLadder();

    if u56.Heartbeat then
        u56.Heartbeat.Volume = 0;
        u56.Heartbeat:Play();
    end;

    local task_wait = task.wait;
    local Attribute8 = script:GetAttribute("TimeScale");
    task_wait(0.2 * ((type(Attribute8) ~= "number" or Attribute8 <= 0) and 1 or Attribute8));

    for _, v in u58 do
        Delay((v.Column + v.Row) * 0.04, function() -- Line: 917
            -- upvalues: v (copy), TweenService (ref)
            local Scale = v.Scale;
            local Back3 = Enum.EasingStyle.Back;
            local TweenInfo_new4 = TweenInfo.new;
            local Attribute9 = script:GetAttribute("TimeScale");
            TweenService:Create(Scale, TweenInfo_new4(((type(Attribute9) ~= "number" or Attribute9 <= 0) and 1 or Attribute9) * 0.3, Back3 or Enum.EasingStyle.Quart, Enum.EasingDirection.Out), {
                Scale = 1
            }):Play();
        end);
    end;

    local SelectedObject = GuiService.SelectedObject;

    if UserInputService.GamepadEnabled then
        Delay(0.4, function() -- Line: 923
            -- upvalues: u79 (ref), GuiService (ref), u58 (copy)
            if not u79 then
                GuiService.SelectedObject = u58[6].Button;
            end;
        end);
    end;

    repeat
        local task_wait2 = task.wait;
        local Attribute9 = script:GetAttribute("TimeScale");
        task_wait2(0 * ((type(Attribute9) ~= "number" or Attribute9 <= 0) and 1 or Attribute9));
    until u79 and not u78;

    if GuiService.SelectedObject and GuiService.SelectedObject:IsDescendantOf(u52) then
        GuiService.SelectedObject = SelectedObject;
    end;

    u80 = false;
    local task_wait2 = task.wait;
    local Attribute9 = script:GetAttribute("TimeScale");
    task_wait2(0.6 * ((type(Attribute9) ~= "number" or Attribute9 <= 0) and 1 or Attribute9));
    local v236 = {
        Scale = v55 * 0.75
    };
    local Quart = Enum.EasingStyle.Quart;
    local In = Enum.EasingDirection.In;
    local TweenInfo_new4 = TweenInfo.new;
    local Attribute10 = script:GetAttribute("TimeScale");
    TweenService:Create(v53, TweenInfo_new4(((type(Attribute10) ~= "number" or Attribute10 <= 0) and 1 or Attribute10) * 0.35, Quart or Enum.EasingStyle.Quart, In or Enum.EasingDirection.Out), v236):Play();

    for _, descendant in Board:GetDescendants() do
        if descendant:IsA("TextLabel") then
            local TweenInfo_new5 = TweenInfo.new;
            local Attribute11 = script:GetAttribute("TimeScale");
            TweenService:Create(descendant, TweenInfo_new5(((type(Attribute11) ~= "number" or Attribute11 <= 0) and 1 or Attribute11) * 0.3, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), {
                TextTransparency = 1
            }):Play();
        end;

        if descendant:IsA("ImageLabel") then
            local TweenInfo_new5 = TweenInfo.new;
            local Attribute11 = script:GetAttribute("TimeScale");
            TweenService:Create(descendant, TweenInfo_new5(((type(Attribute11) ~= "number" or Attribute11 <= 0) and 1 or Attribute11) * 0.3, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), {
                ImageTransparency = 1
            }):Play();
        end;

        if descendant:IsA("Frame") then
            local TweenInfo_new5 = TweenInfo.new;
            local Attribute11 = script:GetAttribute("TimeScale");
            TweenService:Create(descendant, TweenInfo_new5(((type(Attribute11) ~= "number" or Attribute11 <= 0) and 1 or Attribute11) * 0.3, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), {
                BackgroundTransparency = 1
            }):Play();
        end;

        if descendant:IsA("UIStroke") then
            local TweenInfo_new5 = TweenInfo.new;
            local Attribute11 = script:GetAttribute("TimeScale");
            TweenService:Create(descendant, TweenInfo_new5(((type(Attribute11) ~= "number" or Attribute11 <= 0) and 1 or Attribute11) * 0.3, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), {
                Transparency = 1
            }):Play();
        end;
    end;

    local task_wait3 = task.wait;
    local Attribute11 = script:GetAttribute("TimeScale");
    task_wait3(0.35 * ((type(Attribute11) ~= "number" or Attribute11 <= 0) and 1 or Attribute11));
    Board.Visible = false;
    local TweenInfo_new5 = TweenInfo.new;
    local Attribute12 = script:GetAttribute("TimeScale");
    TweenService:Create(Dim, TweenInfo_new5(((type(Attribute12) ~= "number" or Attribute12 <= 0) and 1 or Attribute12) * 0.3, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), {
        BackgroundTransparency = 0.35
    }):Play();
    u9._ShowCard(u52, u46, table_clone_ret, PlaySound, function(p237) -- Line: 947
        -- upvalues: u81 (ref)
        u81 = p237;
    end);
    u79 = true;
    u81 = 0;
    local TweenInfo_new6 = TweenInfo.new;
    local Attribute13 = script:GetAttribute("TimeScale");
    TweenService:Create(Dim, TweenInfo_new6(((type(Attribute13) ~= "number" or Attribute13 <= 0) and 1 or Attribute13) * 0.4, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), {
        BackgroundTransparency = 1
    }):Play();
    local task_wait4 = task.wait;
    local Attribute14 = script:GetAttribute("TimeScale");
    task_wait4(0.45 * ((type(Attribute14) ~= "number" or Attribute14 <= 0) and 1 or Attribute14));
    v136:Disconnect();
    u52:Destroy();
    table.clear(u12);
end;

function u9._ShowCard(p238, p239, p240, p241, p242) -- Line: 961
    -- upvalues: u10 (copy), TweenService (copy), Minesweeper (copy), Delay (copy), UserInputService (copy)
    local Skin = p239.Skin;
    local Templates = p239.Templates;
    local Rarity = p239.Rarity;
    local v243;

    if Templates then
        v243 = Templates:FindFirstChild("Template" .. tostring(Rarity));
    else
        v243 = Templates;
    end;

    if not v243 then
        return;
    end;

    local v244, v245 = unpack(string.split(Skin, "/"));
    local v246 = v243:Clone();
    v246.Name = "MinesCard";
    v246.AnchorPoint = Vector2.new(0.5, 0.5);
    v246.Position = UDim2.fromScale(0.5, 0.5);
    v246.Size = UDim2.new(1, 0, 0.5, 0);
    v246.ZIndex = 40;
    local UIAspectRatioConstraint = Instance.new("UIAspectRatioConstraint");
    UIAspectRatioConstraint.AspectRatio = v243.Size.X.Scale * Templates.Size.X.Scale / (v243.Size.Y.Scale * Templates.Size.Y.Scale);
    UIAspectRatioConstraint.DominantAxis = Enum.DominantAxis.Height;
    UIAspectRatioConstraint.Parent = v246;
    v246.Frame.ItemName.Text = v244;
    v246.Frame.SkinName.Text = v245 or "";
    v246.Frame.ItemImage.Image = p239.Image or v246.Frame.ItemImage.Image;
    local v247 = 0;

    for _, v in not p239.OwnedSkins and {} or p239.OwnedSkins() do
        if v == Skin then
            v247 = v247 + 1;

            if v247 > 1 then
                break;
            end;
        end;
    end;

    if v246:FindFirstChild("New") then
        v246.New.Visible = v247 <= 1;
    end;

    local v248 = v246:FindFirstChildOfClass("UIScale");

    if not v248 then
        v248 = Instance.new("UIScale");
        v248.Parent = v246;
    end;

    v248.Scale = 0;
    v246.Parent = p238;
    v246.Visible = true;
    local v249 = p240[u10[Rarity] or Rarity] or p240.Common;
    local Back = Enum.EasingStyle.Back;
    local TweenInfo_new = TweenInfo.new;
    local Attribute = script:GetAttribute("TimeScale");
    TweenService:Create(v248, TweenInfo_new(((type(Attribute) ~= "number" or Attribute <= 0) and 1 or Attribute) * 0.45, Back or Enum.EasingStyle.Quart, Enum.EasingDirection.Out), {
        Scale = 1
    }):Play();
    p241("Sparkle", 1, 0.5);
    p242(0.6);
    local v250 = v246.AbsolutePosition + v246.AbsoluteSize / 2 - p238.AbsolutePosition;

    for i = 1, 3 do
        local u251 = Minesweeper.Templates.Ring:Clone();
        u251.Position = UDim2.fromOffset(v250.X, v250.Y);
        u251.Size = UDim2.fromScale(0.05, 0.05);
        local UIStroke = u251.UIStroke;
        local v252;

        if (u10[Rarity] or Rarity) == "Mythical" then
            v252 = Color3.fromHSV(i / 3 % 1, 0.85, 1);
        else
            v252 = v249;
        end;

        UIStroke.Color = v252;
        u251.ZIndex = 39;
        u251.Parent = p238;
        Delay(i * 0.1, function() -- Line: 1006
            -- upvalues: u251 (copy), TweenService (ref)
            local v253 = {
                Size = UDim2.fromScale(0.6, 0.6)
            };
            local Quint = Enum.EasingStyle.Quint;
            local TweenInfo_new2 = TweenInfo.new;
            local Attribute2 = script:GetAttribute("TimeScale");
            TweenService:Create(u251, TweenInfo_new2(((type(Attribute2) ~= "number" or Attribute2 <= 0) and 1 or Attribute2) * 0.8, Quint or Enum.EasingStyle.Quart, Enum.EasingDirection.Out), v253):Play();
            local UIStroke2 = u251.UIStroke;
            local TweenInfo_new3 = TweenInfo.new;
            local Attribute3 = script:GetAttribute("TimeScale");
            TweenService:Create(UIStroke2, TweenInfo_new3(((type(Attribute3) ~= "number" or Attribute3 <= 0) and 1 or Attribute3) * 0.8, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), {
                Transparency = 1
            }):Play();
        end);
        Delay(1.2, u251.Destroy, u251);
        local _ = i;
    end;

    local v254 = p238.Board.Status:Clone();
    v254.Name = "Continue";
    v254.Text = "Press anything to continue...";
    v254.TextColor3 = Color3.new(1, 1, 1);
    v254.TextTransparency = 1;
    v254.UIStroke.Transparency = 0.65;
    v254.Position = UDim2.fromScale(0.5, 0.86);
    v254.Size = UDim2.fromScale(0.5, 0.045);
    v254.ZIndex = 41;
    v254.Parent = p238;
    local task_wait = task.wait;
    local Attribute2 = script:GetAttribute("TimeScale");
    task_wait(1 * ((type(Attribute2) ~= "number" or Attribute2 <= 0) and 1 or Attribute2));
    local TweenInfo_new2 = TweenInfo.new;
    local Attribute3 = script:GetAttribute("TimeScale");
    TweenService:Create(v254, TweenInfo_new2(((type(Attribute3) ~= "number" or Attribute3 <= 0) and 1 or Attribute3) * 0.3, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), {
        TextTransparency = 0
    }):Play();
    local v255;

    repeat
        v255 = UserInputService.InputBegan:Wait();
    until v255.UserInputType ~= Enum.UserInputType.MouseMovement and v255.UserInputType ~= Enum.UserInputType.Focus;

    v254:Destroy();
    p242(0);
    local v256 = {
        Position = UDim2.fromScale(0.5, -0.6)
    };
    local Quart = Enum.EasingStyle.Quart;
    local In = Enum.EasingDirection.In;
    local TweenInfo_new3 = TweenInfo.new;
    local Attribute4 = script:GetAttribute("TimeScale");
    TweenService:Create(v246, TweenInfo_new3(((type(Attribute4) ~= "number" or Attribute4 <= 0) and 1 or Attribute4) * 0.8, Quart or Enum.EasingStyle.Quart, In or Enum.EasingDirection.Out), v256):Play();
    local task_wait2 = task.wait;
    local Attribute5 = script:GetAttribute("TimeScale");
    task_wait2(0.8 * ((type(Attribute5) ~= "number" or Attribute5 <= 0) and 1 or Attribute5));
    v246:Destroy();
end;

penis = "you\'re trying to see if you can cheat the odds but then you realize it\'s rigged before the animation even begins and what you click doesn\'t matter :(( - Chicken";

return u9;