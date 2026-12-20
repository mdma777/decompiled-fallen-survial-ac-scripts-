-- ReplicatedFirst.MenuControllerOLD
-- Decompiled with Potassium's decompiler.

local Players = game:GetService("Players");
local ReplicatedStorage = game:GetService("ReplicatedStorage");
game:GetService("ContentProvider");
local LocalizationService = game:GetService("LocalizationService");
local PolicyService = game:GetService("PolicyService");
local StarterGui = game:GetService("StarterGui");
local MarketplaceService = game:GetService("MarketplaceService");
local TweenService = game:GetService("TweenService");
local SoundService = game:GetService("SoundService");
game:GetService("RunService");
game:GetService("Stats");
local Remotes = ReplicatedStorage:WaitForChild("Remotes");
local Modules = ReplicatedStorage:WaitForChild("Modules");
local Values = ReplicatedStorage:WaitForChild("Values");
local Shared = Modules:WaitForChild("Shared");
local Client = Modules:WaitForChild("Client");
local Sounds = ReplicatedStorage:WaitForChild("Sounds");
local Purchase = Remotes:WaitForChild("Purchase");
local ButtonClass = require(Client:WaitForChild("ButtonClass"));
local NumberUtil = require(Shared:WaitForChild("NumberUtil"));
local SkinsModule = require(Shared:WaitForChild("SkinsModule"));
local ShopModule = require(Shared:WaitForChild("ShopModule"));
local RegionModule = require(Shared:WaitForChild("RegionModule"));
local LocalPlayer = Players.LocalPlayer;
local PlayerGui = LocalPlayer:WaitForChild("PlayerGui");
local u1 = {};
local u2 = {};
local u3 = {};
local u4 = {};
local u5 = "1";
local u6 = nil;
local u7 = nil;
local u8 = nil;
local u9 = false;
local v10 = true;
local u11 = "Play";
local u12 = {};
local u13 = 0;
local u14 = nil;
local u15 = nil;
local u16 = nil;
local u17 = false;
local u18 = false;
local u19 = false;
local u20 = true;
local u21 = {
    ImageFrames = 667425168,
    VIP = 667913153,
    LegacyVIP = 6484559,
    Clans = 880073235,
    Jukebox = "17313803530"
};
local Color3_fromRGB_ret = Color3.fromRGB(109, 82, 0);
local Color3_fromRGB_ret2 = Color3.fromRGB(38, 38, 38);
local u22 = nil;
pcall(function() -- Line: 77
    -- upvalues: u22 (ref), MarketplaceService (copy), LocalPlayer (copy), u21 (copy)
    u22 = MarketplaceService:UserOwnsGamePassAsync(LocalPlayer.UserId, u21.VIP) or MarketplaceService:UserOwnsGamePassAsync(LocalPlayer.UserId, u21.LegacyVIP);
end);
local u23 = { {
        Image = "rbxassetid://14654996629",
        Amount = 20
    }, {
        Image = "rbxassetid://15315705117",
        Amount = 30
    }, {
        Image = "rbxassetid://15315704949",
        Amount = 35
    }, {
        Image = "rbxassetid://15315704763",
        Amount = 40
    }, {
        Image = "rbxassetid://15315704430",
        Amount = 50
    }, {
        Image = "rbxassetid://15315704192",
        Amount = 75
    }, {
        Image = "rbxassetid://15315703829",
        Amount = 125
    } };
local u24 = { {
        Username = "ChickenBagelz",
        UserId = 47983795,
        Role = "Lead Programmer"
    }, {
        Username = "neddleduck",
        UserId = 16681869,
        Role = "Programmer/UI"
    }, {
        Username = "georgey1",
        UserId = 15680821,
        Role = "3D Artist"
    }, {
        Username = "AsianAbrex",
        UserId = 25548179,
        Role = "3D Artist/UI"
    }, {
        Username = "Warm_Vibes",
        UserId = 363101315,
        Role = "3D Artist"
    }, {
        Username = "YTGonzo",
        UserId = 174212818,
        Role = "3D Artist"
    } };
local success, result = pcall(function() -- Line: 154
    return tostring(tostring):sub(13, 20) == string.rep("0", 8);
end);

if not success or result then
    while true do
        LocalPlayer:Kick("Fallen is only supported on 64-bit clients. Please download the official Roblox Launcher from https://www.roblox.com.");
        task.wait(1);
    end;
end;

local u25 = StarterGui:WaitForChild("Main"):Clone();
local Loading = u25:WaitForChild("Loading");
local NavBar = u25:WaitForChild("NavBar");
local ContentFrame = u25:WaitForChild("ContentFrame");
local CrateScroller = u25:WaitForChild("CrateScroller");
local Play = ContentFrame:WaitForChild("Play");
local Inventory = ContentFrame:WaitForChild("Inventory");
local Skins = Inventory:WaitForChild("Inventory"):WaitForChild("Skins");
local Sell = Inventory:WaitForChild("Sell");
local Shop = ContentFrame:WaitForChild("Shop");
local Caps = Shop:WaitForChild("Caps");
local CapShop = Shop:WaitForChild("CapShop");
local Bundles = Shop:WaitForChild("Bundles");
local Timer = Bundles:WaitForChild("WeeklyShop"):WaitForChild("Timer");
local Servers = Play:WaitForChild("Servers"):WaitForChild("Servers");
local Selected = Play:WaitForChild("Selected");
local ServerRegion = Play:WaitForChild("Filters"):WaitForChild("ServerRegion");
local Claim = ContentFrame:WaitForChild("Daily"):WaitForChild("Main"):WaitForChild("Bundles"):WaitForChild("Claim");
local VIP = ContentFrame.Daily.Main.Bundles:WaitForChild("VIP");
ContentFrame:WaitForChild("Settings");
u25.Enabled = false;
u25.Parent = PlayerGui;
StarterGui:SetCoreGuiEnabled(Enum.CoreGuiType.All, false);
local Size = Sell.Size;
Sell.Size = UDim2.new(0, 0, 0, 0);
Sell.Visible = false;

local function PlaySound(p26: string, p27: boolean) -- Line: 284
    -- upvalues: Sounds (copy), SoundService (copy)
    local v28 = Sounds[p26];

    if not p27 then
        v28.PlaybackSpeed = (p26 == "Hover" and 0.2 or (p26 == "WheelClick" and 0.35 or 0)) + math.random(95, 105) / 100;
    end;

    SoundService:PlayLocalSound(v28);
end;

local function CalculateTags(p29) -- Line: 292
    local v30 = p29[6] or {};
    local v31 = v30.IsTest == true;
    local v32 = (p29[1] or ""):lower():find("gun game");
    local v33 = (p29[1] or ""):lower():find("combat server");
    local v34 = (p29[1] or ""):lower():find("creative build");

    return `{v31 and "Testing" or (p29[7] == 0 and "Official" or "Community")} | {(v32 or (v33 or (v34 or (v30.GatherMult or 1) > 1))) and "Modded" or "Vanilla"} | {v32 and "Gun Game" or (v33 and "Combat Arenas" or (v34 and "Creative" or "Survival"))}`, v33 and 40 or (v30.Type == 1 and 20 or (v30.Type == 2 and 50 or 65));
end;

local function SelectServer(p35: string, p36: boolean) -- Line: 303
    -- upvalues: u5 (ref), Servers (copy), u3 (copy), u1 (ref), CalculateTags (copy), Selected (copy), u22 (ref)
    if u5 == p35 then
        if not p36 then
            return;
        end;
    else
        local v37 = u3[Servers:FindFirstChild("Server" .. u5)];

        if v37 and v37:IsToggled() then
            task.defer(v37.ToggleButton, v37, false);
        end;

        u5 = p35;
    end;

    local v38 = u1[p35];

    if not v38 then
        return;
    end;

    local v39 = u3[Servers:FindFirstChild("Server" .. p35)];

    if v39 and not v39:IsToggled() then
        task.defer(v39.ToggleButton, v39, true, p36);
    end;

    local v40, v41 = CalculateTags(v38);
    local v42 = v38[5];
    Selected.Title.Text = v38[1];
    Selected.Desc.Text = v38[2];
    Selected.Players.Text = `{v38[4]}/{v41}`;
    Selected.ServerImage.Image = `rbxassetid://{v38[8]}`;
    Selected.ServerTags.Text = v40;

    if v42 and not u22 then
        Selected.Connect.Visible = false;
        Selected.RequiresVIP.Visible = true;

        return;
    end;

    Selected.Connect.Visible = true;
    Selected.RequiresVIP.Visible = false;
end;

local function UpdateServerList() -- Line: 337
    -- upvalues: u1 (ref), Servers (copy), CalculateTags (copy), u3 (copy), Color3_fromRGB_ret (copy), Color3_fromRGB_ret2 (copy), u5 (ref), SelectServer (copy)
    for i, v in pairs(u1) do
        local v43 = Servers:FindFirstChild("Server" .. i);

        if v43 then
            local v44, v45 = CalculateTags(v);
            local v46 = v[5];
            local v47 = v[1];
            v43.ServerName.RichText = v46;
            local ServerName = v43.ServerName;

            if v46 then
                v47 = "<font color=\"rgb(229,195,0)\">[VIP ONLY]</font>" .. v47:sub(6) or v47;
            end;

            ServerName.Text = v47;
            v43.PlayerCount.Region.Text = v[3];
            v43.PlayerCount.Text = `{v[4]}/{v45}`;
            v43.ServerTags.Text = v44;
            v43.PlayerCount.Region.Text = v[12] or v[3];
            v43.DebugServerId.Text = `{i}`;
            local v48 = u3[v43];

            if v48 then
                if v46 and not v48.SetVIP then
                    v48.SetVIP = true;
                    v48:UpdateBaseColor(Color3_fromRGB_ret);
                    v43.BackgroundColor3 = Color3_fromRGB_ret;
                elseif not v46 and v48.SetVIP then
                    v48.SetVIP = false;
                    v48:UpdateBaseColor(Color3_fromRGB_ret2);
                    v43.BackgroundColor3 = Color3_fromRGB_ret2;
                end;
            end;

            if i == u5 then
                SelectServer(i, true);
            end;
        end;
    end;
end;

local function RefreshServerList() -- Line: 369
    -- upvalues: u6 (ref), u3 (copy), u1 (ref), u16 (ref), Play (copy), Servers (copy), ButtonClass (copy), Sounds (copy), SoundService (copy), SelectServer (copy), UpdateServerList (copy)
    if u6 then
        task.cancel(u6);
    end;

    for i, v in pairs(u3) do
        v:Destroy();

        if i.Parent then
            i:Destroy();
        end;
    end;

    local v49 = {};

    for i, v in pairs(u1) do
        if v[3] == u16 and (not table.find(v49, i) and v) then
            table.insert(v49, i);
        end;
    end;

    Play.Servers.Fetching.Visible = #v49 <= 0;
    table.sort(v49, function(p50, p51) -- Line: 384
        -- upvalues: u1 (ref)
        local v52 = u1[p51];
        local v53;

        if u1[p50][6].IsTest == true then
            v53 = true;
        elseif tonumber(p50) < tonumber(p51) then
            v53 = v52[6].IsTest ~= true;
        else
            v53 = false;
        end;

        return v53;
    end);
    local v54 = math.max(#v49 - 1, 0) * 0.14 + 0.13;
    local math_max_ret = math.max(v54, 1);
    Servers.CanvasSize = UDim2.new(0, 0, math_max_ret * 0.963 - 0.001, 0);
    local u55 = {};
    local v56 = -1;

    for _, v in pairs(v49) do
        v56 = v56 + 1;
        local v57 = Servers.ServerTemplate:Clone();
        v57.Position = UDim2.new(1.5, 0, (v56 * 0.14 + 0.065) / math_max_ret, 0);
        v57.Size = UDim2.new(0.975, 0, 0.13 / math_max_ret, 0);
        v57.Name = "Server" .. v;
        v57.Parent = Servers;
        v57.Visible = true;
        local v58 = ButtonClass.new(v57, "BackgroundColor3", function() -- Line: 401
            -- upvalues: Sounds (ref), SoundService (ref), SelectServer (ref), v (copy)
            local Click = Sounds.Click;
            Click.PlaybackSpeed = 0 + math.random(95, 105) / 100;
            SoundService:PlayLocalSound(Click);
            SelectServer(v);
        end, 1.5, Color3.fromRGB(0, 89, 255));
        v57.MouseEnter:Connect(function() -- Line: 405
            -- upvalues: Sounds (ref), SoundService (ref)
            local Hover = Sounds.Hover;
            Hover.PlaybackSpeed = 0.2 + math.random(95, 105) / 100;
            SoundService:PlayLocalSound(Hover);
        end);
        v58.ClickSize = 0.9;
        u3[v57] = v58;
        table.insert(u55, v57);
    end;

    u6 = task.spawn(function() -- Line: 412
        -- upvalues: u55 (copy)
        for _, v in pairs(u55) do
            if v.Parent then
                v:TweenPosition(UDim2.new(0.5, 0, v.Position.Y.Scale, 0), Enum.EasingDirection.Out, Enum.EasingStyle.Quart, 0.7, true);
                task.wait(0.1);
            end;
        end;
    end);
    UpdateServerList();
end;

local function ToggleMenuCategory(p59: string, p60: boolean) -- Line: 423
    -- upvalues: CapShop (copy), Bundles (copy), u11 (ref), u4 (copy), ContentFrame (copy)
    if p59 == "Shop" then
        CapShop.Visible = false;
        Bundles.Visible = true;
    end;

    if u11 == p59 then
        if not p60 then
            return;
        end;
    else
        local v61 = u4[u11];

        if v61 and v61:IsToggled() then
            task.defer(v61.ToggleButton, v61, false);
        end;

        u11 = p59;
    end;

    local v62 = u4[p59];

    if v62 and not v62:IsToggled() then
        task.defer(v62.ToggleButton, v62, true, p60);
    end;

    for _, child in pairs(ContentFrame:GetChildren()) do
        child.Visible = child.Name == p59;
    end;
end;

local function UpdateDailyClaimed() -- Line: 446
    -- upvalues: u2 (ref), Values (copy), NumberUtil (copy), Bundles (copy), u23 (copy), ContentFrame (copy), u22 (ref)
    if not (u2 and u2.DailyInfo) then
        return;
    end;

    local Attribute = Values:GetAttribute("ServerOS");
    local v63 = Attribute - u2.DailyInfo.LastDaily < 86400;
    local DailyStreak = u2.DailyInfo.DailyStreak;
    local v64 = v63 and Attribute - u2.DailyInfo.LastDaily or 0;
    local v65 = NumberUtil:FormatTime(86400 - v64, "Hours", "Seconds", false);
    local Daily = Bundles.Bundles.Scroll.Daily;
    local Claimed = Daily.Claimed;
    local ImageLabel = Daily:WaitForChild("ImageLabel");
    local DayText = Daily.DayText;
    local v66 = false;

    if v63 and v64 <= 0 then
        Claimed.Visible = false;
    elseif v63 then
        Claimed.Visible = true;
        v66 = true;
    end;

    ImageLabel.Image = u23[math.clamp(DailyStreak - (v66 and 1 or 0), 1, 7)].Image;
    DayText.Text = "Day " .. math.clamp(DailyStreak - (v66 and 1 or 0), 1, 7);
    ContentFrame.Daily.Main.WeeklyShop.Timer.Text = v64 > 0 and v65 and v65 or "NOW!";

    for _, child in pairs(ContentFrame.Daily.Main.Bundles:GetChildren()) do
        if string.find(child.Name, "Daily") then
            local string_sub_ret = string.sub(child.Name, 6, 6);
            local v67 = tonumber(string_sub_ret);
            child.Claimed.Visible = v67 < DailyStreak;
            child.Amount.Label.Text = u23[v67].Amount * (u22 and 2 or 1);
        end;
    end;

    ContentFrame.Daily:WaitForChild("Caps"):WaitForChild("CapLabel").Text = NumberUtil:FormatNumber(u2.BottleCaps);
end;

local function ClaimDaily() -- Line: 490
    -- upvalues: Values (copy), u2 (ref), Remotes (copy), Sounds (copy), SoundService (copy), ToggleMenuCategory (copy)
    if Values:GetAttribute("ServerOS") - u2.DailyInfo.LastDaily < 86400 then
        return;
    end;

    Remotes.DailyClaim:FireServer();
    local Purchase2 = Sounds.Purchase;
    Purchase2.PlaybackSpeed = 0 + math.random(95, 105) / 100;
    SoundService:PlayLocalSound(Purchase2);
    ToggleMenuCategory("Shop");
end;

local function UpdateBundleVisibility() -- Line: 501
    -- upvalues: u2 (ref), Bundles (copy)
    local Bundles2 = u2.Bundles;

    if not Bundles2 then
        return;
    end;

    Bundles.Bundles.BundleScrollFrame.BundleFrosty.Owned.Visible = table.find(Bundles2, "Frosty") ~= nil;
    Bundles.Bundles.BundleScrollFrame.BundleIndustrial.Owned.Visible = table.find(Bundles2, "Industrial") ~= nil;
    Bundles.Bundles.BundleScrollFrame["BundleOH Deer"].Owned.Visible = table.find(Bundles2, "OH Deer") ~= nil;
    Bundles.Bundles.BundleScrollFrame.BundleSnow.Owned.Visible = table.find(Bundles2, "Snow") ~= nil;
    Bundles.Bundles.BundleScrollFrame.BundleValentine.Owned.Visible = table.find(Bundles2, "Valentine") ~= nil;
    Bundles.Bundles.BundleScrollFrame.BundleWoodland.Owned.Visible = table.find(Bundles2, "Woodland") ~= nil;
    Bundles.Bundles.BundleScrollFrame.BundleBunny.Owned.Visible = table.find(Bundles2, "Crimson Bunny") ~= nil;
    Bundles.Bundles.BundleScrollFrame.BundleRecycle.Owned.Visible = table.find(Bundles2, "Recycle") ~= nil;
    Bundles.Bundles.BundleScrollFrame["BundleHot Rod"].Owned.Visible = table.find(Bundles2, "Hot Rod") ~= nil;
    Bundles.Bundles.BundleScrollFrame.BundleStellark.Owned.Visible = table.find(Bundles2, "Stellark") ~= nil;
    Bundles.Bundles.BundleScrollFrame.BundleTempest.Owned.Visible = table.find(Bundles2, "Tempest") ~= nil;
    Bundles.Bundles.BundleScrollFrame.BundleNutcracker.Owned.Visible = table.find(Bundles2, "Nutcracker") ~= nil;
    Bundles.Bundles.BundleScrollFrame["BundleBlack Ice"].Owned.Visible = table.find(Bundles2, "Black Ice") ~= nil;
end;

local function UpdateInventory() -- Line: 520
    -- upvalues: u7 (ref), u12 (copy), u2 (ref), Skins (copy), SkinsModule (copy), ShopModule (copy), ButtonClass (copy), u18 (ref), Sell (copy), Sounds (copy), SoundService (copy), NumberUtil (copy), Size (ref), u8 (ref)
    if u7 then
        task.cancel(u7);
    end;

    for i, v in pairs(u12) do
        if v then
            v:Destroy();
        end;

        if i.Parent then
            i:Destroy();
        end;
    end;

    local Skins2 = u2.Skins;

    if not Skins2 then
        return;
    end;

    table.sort(Skins2);
    local v68 = math.ceil(#Skins2 / 8) - 1;
    local v69 = math.max(v68, 0) * 0.38 + 0.34;
    local math_max_ret = math.max(v69, 1);
    Skins.CanvasSize = UDim2.new(0, 0, math_max_ret * 0.963 - 0.001, 0);
    local u70 = -1;
    local u71 = SkinsModule:FetchRarities();
    local u72 = SkinsModule:FetchSkins();
    print(Skins2);
    u7 = task.spawn(function() -- Line: 542
        -- upvalues: u71 (copy), u72 (copy), Skins2 (copy), u70 (ref), Skins (ref), math_max_ret (copy), ShopModule (ref), u12 (ref), ButtonClass (ref), u18 (ref), Sell (ref), Sounds (ref), SoundService (ref), NumberUtil (ref), Size (ref), u8 (ref)
        local v73 = 0;

        for _, v in pairs(u71) do
            local v74 = v;

            for _, v2 in pairs(u72[v]) do
                local u75 = v2[1];
                local u76 = v2[2];
                local v77 = v2[3];
                local u78 = u75 .. "/" .. u76;
                local table_find_ret = table.find(Skins2, u78);

                if table_find_ret then
                    local v79 = -1;

                    while true do
                        v79 = v79 + 1;

                        if Skins2[table_find_ret + v79] ~= u78 then
                            break;
                        end;

                        u70 = u70 + 1;
                        local v80 = Skins["Template" .. v74]:Clone();
                        v80.ItemName.Text = u75;
                        v80.SkinName.Text = u76;
                        v80.ItemImage.Image = v77;
                        v80.Size = UDim2.new(0.115, 0, 0.34 / math_max_ret, 0);
                        v80.Position = UDim2.new(u70 % 8 * 0.124 + 0.06, 0, (math.floor(u70 / 8) * 0.38 + 0.17) / math_max_ret, 0);
                        v80.Name = "Skin" .. u78;
                        v80.Parent = Skins;
                        v80.Visible = true;
                        local u81 = ShopModule.RaritySells.Amounts[v74];

                        if u81 then
                            u12[v80] = ButtonClass.new(v80, "BackgroundColor3", function() -- Line: 571
                                -- upvalues: u18 (ref), Sell (ref), Sounds (ref), SoundService (ref), u78 (copy), NumberUtil (ref), u81 (copy), u75 (copy), u76 (copy), Size (ref), u8 (ref)
                                if u18 or Sell.Visible then
                                    return;
                                end;

                                local Click = Sounds.Click;
                                Click.PlaybackSpeed = 0 + math.random(95, 105) / 100;
                                SoundService:PlayLocalSound(Click);
                                selectedSkin = u78;
                                u18 = true;
                                Sell.Visible = true;
                                Sell.SellAmount.Text = "+" .. NumberUtil:FormatNumber(u81);
                                Sell.SkinName.Text = `{u75} | {u76}`;
                                Sell:TweenSize(Size, "Out", "Quart", 0.4, true);

                                if u8 then
                                    task.cancel(u8);
                                end;

                                u8 = task.spawn(function() -- Line: 583
                                    -- upvalues: Sell (ref)
                                    for i = 2, 0, -1 do
                                        Sell.Yes.Text = "Yes" .. (i == 0 and "" or ` ({i})`);

                                        if i == 0 then
                                            break;
                                        end;

                                        task.wait(1);
                                        local _ = i;
                                    end;
                                end);
                            end, 0.8, 0.6);
                            v80.MouseEnter:Connect(function() -- Line: 591
                                -- upvalues: Sounds (ref), SoundService (ref)
                                local Hover = Sounds.Hover;
                                Hover.PlaybackSpeed = 0.2 + math.random(95, 105) / 100;
                                SoundService:PlayLocalSound(Hover);
                            end);
                        else
                            u12[v80] = false;
                        end;

                        v73 = v73 + 1;

                        if v73 % 3 == 0 then
                            task.wait();
                        end;
                    end;
                end;
            end;
        end;
    end);
end;

local function CreateWheelSpinner(u82: string, p83: string, p84: number, u85: boolean) -- Line: 605
    -- upvalues: ShopModule (copy), u14 (ref), CrateScroller (copy), SkinsModule (copy), u15 (ref), TweenService (copy), Sounds (copy), SoundService (copy), NumberUtil (copy)
    local v86 = ShopModule[p83];

    if not v86 then
        return;
    end;

    local Items = v86.Items;
    local Spinner = v86.Spinner;
    local v87 = Items[p84];

    if not v87 then
        return;
    end;

    local math_random_ret = math.random(1, v87[3]);
    local v88 = 0;
    local u89 = nil;

    for i, v in pairs(Spinner) do
        if v == p84 then
            v88 = v88 + 1;

            if v88 >= math_random_ret then
                u89 = i;
                break;
            end;
        end;
    end;

    if not u89 then
        return;
    end;

    if u14 then
        task.cancel(u14);
    end;

    for _, child in pairs(CrateScroller.Frame:GetChildren()) do
        if child.Name:sub(1, 4) == "Skin" and child:IsA("ImageButton") then
            child:Destroy();
        end;
    end;

    local VisibleSkin = CrateScroller:FindFirstChild("VisibleSkin");

    if VisibleSkin then
        VisibleSkin:Destroy();
    end;

    u14 = task.spawn(function() -- Line: 636
        -- upvalues: u89 (ref), Spinner (copy), u82 (copy), Items (copy), SkinsModule (ref), CrateScroller (ref), u85 (copy), u15 (ref), TweenService (ref), Sounds (ref), SoundService (ref), NumberUtil (ref)
        local Random_new_ret = Random.new();
        local v90 = Random_new_ret:NextInteger(45, 50);
        local v91 = u89 - (v90 - 5);
        local v92 = -1;
        local v93 = {};
        local v94 = nil;
        local v95 = nil;

        for i = 1, v90 do
            v91 = v91 + 1;
            v92 = v92 + 1;
            local v96 = v91 <= 0 and #Spinner + v91;

            if not v96 then
                if #Spinner < v91 then
                    v96 = v91 - #Spinner or v91;
                else
                    v96 = v91;
                end;
            end;

            local v97 = u82;
            local v98 = v96 == u89;

            if not v98 then
                local v99 = Items[Spinner[v96]][2];
                v97 = v99[Random_new_ret:NextInteger(1, #v99)];
            end;

            local v100, v101 = unpack(string.split(v97, "/"));
            local SkinInfo = SkinsModule:GetSkinInfo(v97);
            local Image = SkinInfo.Image;
            local v102 = CrateScroller.Frame["Template" .. SkinInfo.Rarity]:Clone();
            v102.ItemName.Text = v100;
            v102.SkinName.Text = v101;
            v102.ItemImage.Image = Image;
            v102.Name = "Skin" .. v92 + 1;
            local v103 = v92 * 0.117 + 0.032;
            v102.Position = UDim2.new(v103, 0, 0.5, 0);
            v102.Parent = CrateScroller.Frame;
            v102.Visible = true;
            v93[v102] = v103;
            local v104;

            if v98 then
                v94 = v103 - 0.5 + Random_new_ret:NextNumber(-0.055, 0.055);
                v95 = v102;
                v104 = i;
            else
                v104 = i;
            end;
        end;

        CrateScroller.Frame.JoinedGroup.Visible = u85 == true;
        CrateScroller.Frame.Visible = true;
        CrateScroller.Visible = true;

        if u15 then
            u15:Disconnect();
        end;

        local u105 = 0;
        u15 = CrateScroller.Frame.Skip.Activated:Connect(function() -- Line: 680
            -- upvalues: u105 (ref), CrateScroller (ref)
            u105 = math.max(u105, 0.9);
            CrateScroller.Frame.Skip.Visible = false;
        end);
        CrateScroller.Frame.Skip.Visible = true;
        task.wait(0.25);
        local v106 = 0;
        local v107 = 0.0585;

        while true do
            local v108 = u105 + task.wait() / 5;
            u105 = math.min(v108, 1);

            if u105 >= 0.9 then
                CrateScroller.Frame.Skip.Visible = false;
            end;

            local v109 = v94 * TweenService:GetValue(u105, Enum.EasingStyle.Cubic, Enum.EasingDirection.Out);

            if v106 then
                v107 = v107 - (v109 - v106);

                if v107 < 0 then
                    while v107 < 0 do
                        v107 = v107 + 0.117;
                    end;

                    local WheelClick = Sounds.WheelClick;
                    WheelClick.PlaybackSpeed = 0.35 + math.random(95, 105) / 100;
                    SoundService:PlayLocalSound(WheelClick);
                end;
            end;

            v106 = v109;

            for i, v in pairs(v93) do
                local v110 = v - v109;
                i.Position = UDim2.new(v110, 0, 0.5, 0);

                if v110 <= -0.1 then
                    i:Destroy();
                    v93[i] = nil;
                end;
            end;

            if u105 >= 1 then
                task.wait(0.3);
                SoundService:PlayLocalSound(Sounds.Sparkle);
                v95.Name = "VisibleSkin";
                v95.BackgroundTransparency = 0;
                v95.ZIndex = 2;
                v95:TweenSizeAndPosition(NumberUtil:MultUDim2ByNum(v95.Size, 2), UDim2.new(0.5, 0, 0.5, 0), "Out", "Quart", 0.5, true);
                v95.Parent = CrateScroller;
                task.wait(2.5);
                v95:TweenPosition(UDim2.new(0.5, 0, -0.4, 0), "In", "Quart", 1, true);
                task.wait(0.25);
                CrateScroller.Frame.Visible = false;
                task.wait(0.75);
                CrateScroller.Visible = false;

                return;
            end;
        end;
    end);
end;

local function ToggleRegionSelection(p111: boolean) -- Line: 732
    -- upvalues: u17 (ref), ServerRegion (copy)
    u17 = p111;
    ServerRegion.Direction.Text = p111 and "V" or "<";

    for _, child in pairs(ServerRegion:GetChildren()) do
        if child:IsA("TextButton") then
            child.Visible = p111;
        end;
    end;
end;

local function CloseSell() -- Line: 741
    -- upvalues: Sounds (copy), SoundService (copy), u18 (ref), Sell (copy)
    local Click = Sounds.Click;
    Click.PlaybackSpeed = 0 + math.random(95, 105) / 100;
    SoundService:PlayLocalSound(Click);
    selectedSkin = nil;
    u18 = false;
    Sell:TweenSize(UDim2.new(), "In", "Quart", 0.4, true);
    task.wait(0.4);
    Sell.Visible = false;
end;

ButtonClass.new(Selected.Connect, "BackgroundColor3", function() -- Line: 751
    -- upvalues: Loading (copy), Sounds (copy), SoundService (copy), Remotes (copy), u5 (ref)
    if Loading.Enabled then
        return;
    end;

    local Click = Sounds.Click;
    Click.PlaybackSpeed = 0 + math.random(95, 105) / 100;
    SoundService:PlayLocalSound(Click);
    Loading.Load.Text = "Establishing connection..";
    Loading.LoadExtra.Text = "";
    Loading.LeaveQueue.Visible = false;
    Loading.Enabled = true;
    local v112 = Remotes.Connect:InvokeServer("Connect", u5);

    if v112 and type(v112) ~= "string" then
        return;
    end;

    Loading.Load.Text = "CONNECTION FAILED - " .. (v112 or "NULL EXCEPTION");
    task.wait(3);
    Loading.Enabled = false;
end, 1.3, 1.5);
Selected.Connect.MouseEnter:Connect(function() -- Line: 766
    -- upvalues: Sounds (copy), SoundService (copy)
    local Hover = Sounds.Hover;
    Hover.PlaybackSpeed = 0.2 + math.random(95, 105) / 100;
    SoundService:PlayLocalSound(Hover);
end);
ButtonClass.new(Selected.RequiresVIP, "BackgroundColor3", function() -- Line: 770
    -- upvalues: Loading (copy), Sounds (copy), SoundService (copy), MarketplaceService (copy), LocalPlayer (copy), u21 (copy)
    if Loading.Enabled then
        return;
    end;

    local Click = Sounds.Click;
    Click.PlaybackSpeed = 0 + math.random(95, 105) / 100;
    SoundService:PlayLocalSound(Click);
    MarketplaceService:PromptGamePassPurchase(LocalPlayer, u21.VIP);
end, 1.3, 1.5);
Selected.RequiresVIP.MouseEnter:Connect(function() -- Line: 775
    -- upvalues: Sounds (copy), SoundService (copy)
    local Hover = Sounds.Hover;
    Hover.PlaybackSpeed = 0.2 + math.random(95, 105) / 100;
    SoundService:PlayLocalSound(Hover);
end);

for _, child in pairs(CapShop:WaitForChild("Skins"):GetChildren()) do
    ButtonClass.new(child, "BackgroundColor3", function() -- Line: 780
        -- upvalues: Sounds (copy), SoundService (copy), child (copy), MarketplaceService (copy), LocalPlayer (copy)
        local Click = Sounds.Click;
        Click.PlaybackSpeed = 0 + math.random(95, 105) / 100;
        SoundService:PlayLocalSound(Click);
        MarketplaceService:PromptProductPurchase(LocalPlayer, (child:GetAttribute("ProductId")));
    end, 0.8, 0.6);
    child.MouseEnter:Connect(function() -- Line: 785
        -- upvalues: Sounds (copy), SoundService (copy)
        local Hover = Sounds.Hover;
        Hover.PlaybackSpeed = 0.2 + math.random(95, 105) / 100;
        SoundService:PlayLocalSound(Hover);
    end);
end;

ButtonClass.new(CapShop.X, "BackgroundColor3", function() -- Line: 790
    -- upvalues: Sounds (copy), SoundService (copy), CapShop (copy), Bundles (copy)
    local Click = Sounds.Click;
    Click.PlaybackSpeed = 0 + math.random(95, 105) / 100;
    SoundService:PlayLocalSound(Click);
    CapShop.Visible = false;
    Bundles.Visible = true;
end, 0.8, 0.6);
CapShop.X.MouseEnter:Connect(function() -- Line: 795
    -- upvalues: Sounds (copy), SoundService (copy)
    local Hover = Sounds.Hover;
    Hover.PlaybackSpeed = 0.2 + math.random(95, 105) / 100;
    SoundService:PlayLocalSound(Hover);
end);

for _, v in pairs({ "Play", "Inventory", "Clans", "Settings", "Shop" }) do
    local v113 = NavBar:FindFirstChild(v);

    if v113 then
        local TextColor3 = v113.TextColor3;
        v113.TextColor3 = NumberUtil:MultColor3ByNum(TextColor3, 0.5);
        u4[v] = ButtonClass.new(v113, "TextColor3", function() -- Line: 804
            -- upvalues: CrateScroller (copy), Sounds (copy), SoundService (copy), ToggleMenuCategory (copy), v (copy)
            if CrateScroller.Frame.Visible then
                return;
            end;

            local Click = Sounds.Click;
            Click.PlaybackSpeed = 0 + math.random(95, 105) / 100;
            SoundService:PlayLocalSound(Click);
            ToggleMenuCategory(v);
        end, 1.5, TextColor3);
        v113.MouseEnter:Connect(function() -- Line: 809
            -- upvalues: Sounds (copy), SoundService (copy)
            local Hover = Sounds.Hover;
            Hover.PlaybackSpeed = 0.2 + math.random(95, 105) / 100;
            SoundService:PlayLocalSound(Hover);
        end);
    end;
end;

for _, v in pairs({ Bundles:WaitForChild("Bundles"), Bundles.Bundles.Scroll, Bundles.Bundles.BundleScrollFrame }) do
    for _, child in pairs(v:GetChildren()) do
        if child:IsA("ImageButton") then
            local Name = child.Name;
            local u114 = Name:sub(1, 5) == "Crate";
            local u115 = Name:sub(1, 6) == "Bundle";
            ButtonClass.new(child, "BackgroundColor3", function() -- Line: 820
                -- upvalues: CrateScroller (copy), u25 (copy), u2 (ref), Name (copy), Sounds (copy), SoundService (copy), CapShop (copy), Bundles (copy), MarketplaceService (copy), LocalPlayer (copy), u21 (copy), ToggleMenuCategory (copy), u115 (copy), child (copy), u114 (copy), u13 (ref), Purchase (copy)
                if CrateScroller.Frame.Visible or u25.FollowRewards.Visible then
                    return;
                end;

                local Bundles2 = u2.Bundles;

                if Name == "BuyCaps" then
                    local Click = Sounds.Click;
                    Click.PlaybackSpeed = 0 + math.random(95, 105) / 100;
                    SoundService:PlayLocalSound(Click);
                    CapShop.Visible = true;
                    Bundles.Visible = false;

                    return;
                end;

                if Name == "ImageFrames" or Name == "VIP" then
                    local Click = Sounds.Click;
                    Click.PlaybackSpeed = 0 + math.random(95, 105) / 100;
                    SoundService:PlayLocalSound(Click);
                    MarketplaceService:PromptGamePassPurchase(LocalPlayer, u21[Name]);

                    return;
                end;

                if Name == "Daily" then
                    local Click = Sounds.Click;
                    Click.PlaybackSpeed = 0 + math.random(95, 105) / 100;
                    SoundService:PlayLocalSound(Click);
                    ToggleMenuCategory("Daily");

                    return;
                end;

                if Name == "Jukebox" then
                    local Click = Sounds.Click;
                    Click.PlaybackSpeed = 0 + math.random(95, 105) / 100;
                    SoundService:PlayLocalSound(Click);
                    MarketplaceService:PromptPurchase(LocalPlayer, (tonumber(u21[Name])));

                    return;
                end;

                if not u115 then
                    if u114 or Name:sub(1, 6) == "Weekly" then
                        if tick() - u13 < 1 or u25:FindFirstChild("ShowSkin") then
                            return;
                        end;

                        local Click = Sounds.Click;
                        Click.PlaybackSpeed = 0 + math.random(95, 105) / 100;
                        SoundService:PlayLocalSound(Click);
                        u13 = tick();
                        Purchase:FireServer(Name:sub(u114 and 6 or 1));
                    end;

                    return;
                end;

                if Bundles2 and table.find(Bundles2, Name:sub(7)) then
                    return;
                end;

                local Click = Sounds.Click;
                Click.PlaybackSpeed = 0 + math.random(95, 105) / 100;
                SoundService:PlayLocalSound(Click);
                MarketplaceService:PromptProductPurchase(LocalPlayer, (child:GetAttribute("ProductId")));
            end, 0.7, 0.5);
            child.MouseEnter:Connect(function() -- Line: 848
                -- upvalues: Sounds (copy), SoundService (copy), u114 (copy), child (copy), u115 (copy)
                local Hover = Sounds.Hover;
                Hover.PlaybackSpeed = 0.2 + math.random(95, 105) / 100;
                SoundService:PlayLocalSound(Hover);

                if not u114 then
                    return;
                end;

                child.Odds.Visible = true;
            end);
            child.MouseLeave:Connect(function() -- Line: 857
                -- upvalues: u114 (copy), child (copy), u115 (copy)
                if not u114 then
                    return;
                end;

                child.Odds.Visible = false;
            end);
        end;
    end;
end;

for _, child in pairs(ServerRegion:GetChildren()) do
    if child:IsA("TextButton") then
        child.Activated:Connect(function() -- Line: 870
            -- upvalues: Sounds (copy), SoundService (copy), ServerRegion (copy), child (copy), u16 (ref), ToggleRegionSelection (copy), RefreshServerList (copy)
            local Click = Sounds.Click;
            Click.PlaybackSpeed = 0 + math.random(95, 105) / 100;
            SoundService:PlayLocalSound(Click);
            ServerRegion.Text = child.Text;
            u16 = child.Name;
            ToggleRegionSelection(false);
            RefreshServerList();
        end);
        child.MouseEnter:Connect(function() -- Line: 877
            -- upvalues: Sounds (copy), SoundService (copy)
            local Hover = Sounds.Hover;
            Hover.PlaybackSpeed = 0.2 + math.random(95, 105) / 100;
            SoundService:PlayLocalSound(Hover);
        end);
    end;
end;

ServerRegion.Activated:Connect(function() -- Line: 881
    -- upvalues: Sounds (copy), SoundService (copy), ToggleRegionSelection (copy), u17 (ref)
    local Click = Sounds.Click;
    Click.PlaybackSpeed = 0 + math.random(95, 105) / 100;
    SoundService:PlayLocalSound(Click);
    ToggleRegionSelection(not u17);
end);
ServerRegion.MouseEnter:Connect(function() -- Line: 885
    -- upvalues: Sounds (copy), SoundService (copy)
    local Hover = Sounds.Hover;
    Hover.PlaybackSpeed = 0.2 + math.random(95, 105) / 100;
    SoundService:PlayLocalSound(Hover);
end);
ButtonClass.new(Sell.No, "BackgroundColor3", function() -- Line: 889
    -- upvalues: u18 (ref), Sounds (copy), SoundService (copy), Sell (copy)
    if not u18 then
        return;
    end;

    local Click = Sounds.Click;
    Click.PlaybackSpeed = 0 + math.random(95, 105) / 100;
    SoundService:PlayLocalSound(Click);
    selectedSkin = nil;
    u18 = false;
    Sell:TweenSize(UDim2.new(), "In", "Quart", 0.4, true);
    task.wait(0.4);
    Sell.Visible = false;
end, 0.8, 0.6);
Sell.No.MouseEnter:Connect(function() -- Line: 893
    -- upvalues: Sounds (copy), SoundService (copy)
    local Hover = Sounds.Hover;
    Hover.PlaybackSpeed = 0.2 + math.random(95, 105) / 100;
    SoundService:PlayLocalSound(Hover);
end);
ButtonClass.new(Sell.Yes, "BackgroundColor3", function() -- Line: 896
    -- upvalues: u18 (ref), Sell (copy), Purchase (copy), Sounds (copy), SoundService (copy)
    if not (u18 and (Sell.Yes.Text == "Yes" and selectedSkin)) then
        return;
    end;

    Purchase:FireServer("RaritySells", selectedSkin);
    local Click = Sounds.Click;
    Click.PlaybackSpeed = 0 + math.random(95, 105) / 100;
    SoundService:PlayLocalSound(Click);
    selectedSkin = nil;
    u18 = false;
    Sell:TweenSize(UDim2.new(), "In", "Quart", 0.4, true);
    task.wait(0.4);
    Sell.Visible = false;
end, 0.8, 0.6);
Sell.Yes.MouseEnter:Connect(function() -- Line: 901
    -- upvalues: Sounds (copy), SoundService (copy)
    local Hover = Sounds.Hover;
    Hover.PlaybackSpeed = 0.2 + math.random(95, 105) / 100;
    SoundService:PlayLocalSound(Hover);
end);
Sell.No.MouseEnter:Connect(function() -- Line: 904
    -- upvalues: Sounds (copy), SoundService (copy)
    local Hover = Sounds.Hover;
    Hover.PlaybackSpeed = 0.2 + math.random(95, 105) / 100;
    SoundService:PlayLocalSound(Hover);
end);
Claim.Activated:Connect(function() -- Line: 908
    -- upvalues: Values (copy), u2 (ref), Remotes (copy), Sounds (copy), SoundService (copy), ToggleMenuCategory (copy)
    if Values:GetAttribute("ServerOS") - u2.DailyInfo.LastDaily < 86400 then
        return;
    end;

    Remotes.DailyClaim:FireServer();
    local Purchase2 = Sounds.Purchase;
    Purchase2.PlaybackSpeed = 0 + math.random(95, 105) / 100;
    SoundService:PlayLocalSound(Purchase2);
    ToggleMenuCategory("Shop");
end);
Claim.MouseEnter:Connect(function() -- Line: 911
    -- upvalues: Sounds (copy), SoundService (copy)
    local Hover = Sounds.Hover;
    Hover.PlaybackSpeed = 0.2 + math.random(95, 105) / 100;
    SoundService:PlayLocalSound(Hover);
end);
VIP.Activated:Connect(function() -- Line: 915
    -- upvalues: Sounds (copy), SoundService (copy), MarketplaceService (copy), LocalPlayer (copy), u21 (copy)
    local Click = Sounds.Click;
    Click.PlaybackSpeed = 0 + math.random(95, 105) / 100;
    SoundService:PlayLocalSound(Click);
    MarketplaceService:PromptGamePassPurchase(LocalPlayer, u21.VIP);
end);
VIP.MouseEnter:Connect(function() -- Line: 919
    -- upvalues: Sounds (copy), SoundService (copy)
    local Hover = Sounds.Hover;
    Hover.PlaybackSpeed = 0.2 + math.random(95, 105) / 100;
    SoundService:PlayLocalSound(Hover);
end);
Loading:WaitForChild("VIP").Activated:Connect(function() -- Line: 923
    -- upvalues: Sounds (copy), SoundService (copy), MarketplaceService (copy), LocalPlayer (copy), u21 (copy)
    local Click = Sounds.Click;
    Click.PlaybackSpeed = 0 + math.random(95, 105) / 100;
    SoundService:PlayLocalSound(Click);
    MarketplaceService:PromptGamePassPurchase(LocalPlayer, u21.VIP);
end);
Loading.VIP.MouseEnter:Connect(function() -- Line: 927
    -- upvalues: Sounds (copy), SoundService (copy)
    local Hover = Sounds.Hover;
    Hover.PlaybackSpeed = 0.2 + math.random(95, 105) / 100;
    SoundService:PlayLocalSound(Hover);
end);
u25:WaitForChild("OpenRewards").Activated:Connect(function() -- Line: 931
    -- upvalues: Sounds (copy), SoundService (copy), u25 (copy)
    local Click = Sounds.Click;
    Click.PlaybackSpeed = 0 + math.random(95, 105) / 100;
    SoundService:PlayLocalSound(Click);
    u25.FollowRewards.Visible = not u25.FollowRewards.Visible;
end);
u25.OpenRewards.MouseEnter:Connect(function() -- Line: 935
    -- upvalues: Sounds (copy), SoundService (copy)
    local Hover = Sounds.Hover;
    Hover.PlaybackSpeed = 0.2 + math.random(95, 105) / 100;
    SoundService:PlayLocalSound(Hover);
end);
u25:WaitForChild("FollowRewards").Close.Activated:Connect(function() -- Line: 938
    -- upvalues: Sounds (copy), SoundService (copy), u25 (copy)
    local Click = Sounds.Click;
    Click.PlaybackSpeed = 0 + math.random(95, 105) / 100;
    SoundService:PlayLocalSound(Click);
    u25.FollowRewards.Visible = false;
end);
u25.FollowRewards.Close.MouseEnter:Connect(function() -- Line: 942
    -- upvalues: Sounds (copy), SoundService (copy)
    local Hover = Sounds.Hover;
    Hover.PlaybackSpeed = 0.2 + math.random(95, 105) / 100;
    SoundService:PlayLocalSound(Hover);
end);
task.defer(function() -- Line: 947
    -- upvalues: PolicyService (copy), LocalPlayer (copy), Bundles (copy)
    while true do
        while true do
            local success2, result2 = pcall(function() -- Line: 949
                -- upvalues: PolicyService (ref), LocalPlayer (ref)
                return PolicyService:GetPolicyInfoForPlayerAsync(LocalPlayer);
            end);

            if not success2 then
                break;
            end;

            local v116 = not result2.ArePaidRandomItemsRestricted;
            print("CAN USE CRATES", v116);

            for _, child in Bundles.Bundles.Scroll:GetChildren() do
                if child.Name:sub(1, 5) == "Crate" and child:IsA("ImageButton") then
                    child.Visible = v116;
                end;
            end;

            task.wait(300);
        end;

        task.wait(1);
    end;
end);
u25.FollowRewards.Visible = false;
u25.OpenRewards.Visible = false;
u25.FollowRewards.Refresh.Activated:Connect(function() -- Line: 968
    -- upvalues: u19 (ref), Sounds (copy), SoundService (copy), Remotes (copy), u25 (copy), u24 (copy)
    if u19 then
        return;
    end;

    local Click = Sounds.Click;
    Click.PlaybackSpeed = 0 + math.random(95, 105) / 100;
    SoundService:PlayLocalSound(Click);
    u19 = true;
    local v117 = Remotes.Fetch:InvokeServer("FollowFetch");

    if not v117 then
        task.wait(1);
        u19 = false;

        return;
    end;

    for _, v in pairs(v117) do
        local v118 = u25.FollowRewards.Frame:FindFirstChild("Player" .. v);

        if v118 then
            local v119 = v;
            local v120 = "";

            for _, v2 in pairs(u24) do
                if v2.UserId == v119 then
                    v120 = v2.Username;
                    break;
                end;
            end;

            v118.ClaimInfo.Text = `Follow <font color="rgb(0,166,255)">@{v120}</font> (CLAIMED CAPS)`;
            v118:SetAttribute("Claimed", true);
        end;
    end;

    local v121 = 0;

    for _, child in pairs(u25.FollowRewards.Frame:GetChildren()) do
        if child:GetAttribute("Claimed") then
            v121 = v121 + 1;
        end;
    end;

    u25.FollowRewards.Refresh.Visible = v121 < #u24;
    local os_clock_ret = os.clock();

    while true do
        task.wait();
        local v122 = 15 - (os.clock() - os_clock_ret);
        local math_ceil_ret = math.ceil(v122);
        local math_max_ret = math.max(math_ceil_ret, 0);

        if math_max_ret <= 0 then
            break;
        end;

        u25.FollowRewards.Refresh.Text = `CLICK HERE AFTER FOLLOWING TO CLAIM REWARD ({math_max_ret})`;
    end;

    u25.FollowRewards.Refresh.Text = "CLICK HERE AFTER FOLLOWING TO CLAIM REWARD";
    u19 = false;
end);
u25.FollowRewards.Refresh.MouseEnter:Connect(function() -- Line: 1006
    -- upvalues: Sounds (copy), SoundService (copy)
    local Hover = Sounds.Hover;
    Hover.PlaybackSpeed = 0.2 + math.random(95, 105) / 100;
    SoundService:PlayLocalSound(Hover);
end);
task.defer(function() -- Line: 1009
    -- upvalues: u2 (ref), u24 (copy), u25 (copy), Players (copy)
    while type(u2) ~= "table" or not u2.Bundles do
        task.wait();
    end;

    print("updating following list");
    local v123 = nil;
    local v124 = 0;

    for i, v in pairs(u24) do
        local u125;

        if i == 1 then
            u125 = u25.FollowRewards.Frame.P;
            v123 = u125:Clone();
        else
            u125 = v123:Clone();
            u125.Parent = u25.FollowRewards.Frame;
        end;

        u125.Name = `Player{v.UserId}`;
        u125.Role.Text = v.Role;
        local v126 = table.find(u2.Bundles, (`DevFollow{v.UserId}`)) ~= nil;
        u125.ClaimInfo.Text = v126 and `Follow <font color="rgb(0,166,255)">@{v.Username}</font> (CLAIMED CAPS)` or `Follow <font color="rgb(0,166,255)">@{v.Username}</font> to receive <font color="rgb(255,217,0)">100 Bottle Caps</font>!`;
        u125:SetAttribute("Claimed", v126);

        if v126 then
            v124 = v124 + 1;
        end;

        task.defer(function() -- Line: 1033
            -- upvalues: Players (ref), v (copy), u125 (ref)
            for i2 = 1, 3 do
                local success2, result2 = pcall(function() -- Line: 1035
                    -- upvalues: Players (ref), v (ref)
                    return Players:GetUserThumbnailAsync(v.UserId, Enum.ThumbnailType.AvatarThumbnail, Enum.ThumbnailSize.Size352x352);
                end);

                if success2 and result2 then
                    u125.Avatar.Image = result2 or "";

                    return;
                end;

                task.wait(5);
                local _ = i2;
            end;
        end);
    end;

    if v123 then
        v123:Destroy();
    end;

    u25.FollowRewards.Refresh.Visible = v124 < #u24;
end);
Remotes:WaitForChild("UpdateServers").OnClientEvent:Connect(function(p127, ...) -- Line: 1056
    -- upvalues: u1 (ref), u20 (ref), RefreshServerList (copy), UpdateServerList (copy)
    if p127 ~= "All" then
        if p127 == "Update" then
            local v128 = false;

            for i, v in pairs((...)) do
                if v then
                    local v129;

                    if type(i) == "number" then
                        v129 = tostring(i);
                    else
                        v129 = i;
                    end;

                    local v130 = u1[v129];
                    u1[v129] = v;
                    print("update", v129, v, v130);

                    if v130 and not v or v and not v130 then
                        v128 = v129;
                    end;
                end;
            end;

            if v128 then
                warn("DID REFRESH", v128);
                RefreshServerList();

                return;
            end;

            UpdateServerList();
        end;

        return;
    end;

    warn("REFRESH REQUESTED");
    u1 = ...;
    u20 = false;
    RefreshServerList();
end);
Remotes:WaitForChild("Update").OnClientEvent:Connect(function(p131, ...) -- Line: 1087
    -- upvalues: u2 (ref), Caps (copy), NumberUtil (copy), UpdateInventory (copy), CreateWheelSpinner (copy), UpdateBundleVisibility (copy), SkinsModule (copy), CrateScroller (copy), u25 (copy), Sounds (copy), SoundService (copy)
    if p131 == "Caps" then
        local v132 = ...;
        u2.BottleCaps = v132;
        Caps:WaitForChild("CapLabel").Text = NumberUtil:FormatNumber(v132);

        return;
    end;

    if p131 == "Skins" then
        local v133, v134, v135, v136, v137 = ...;
        u2.Skins = v133;
        UpdateInventory();

        if not v134 then
            return;
        end;

        CreateWheelSpinner(v134, v135, v136, v137);

        return;
    end;

    if p131 == "Bundles" then
        u2.Bundles = ...;
        UpdateBundleVisibility();

        return;
    end;

    if p131 == "DailyInfo" then
        local v138, v139 = ...;
        u2.DailyInfo.DailyStreak = v138;
        u2.DailyInfo.LastDaily = v139;

        return;
    end;

    if p131 ~= "ShowSkin" then
        if p131 == "PlaySound" then
            local v140 = ...;
            local v141 = Sounds[v140];
            v141.PlaybackSpeed = (v140 == "Hover" and 0.2 or (v140 == "WheelClick" and 0.35 or 0)) + math.random(95, 105) / 100;
            SoundService:PlayLocalSound(v141);
        end;

        return;
    end;

    local v142 = ...;
    local SkinInfo = SkinsModule:GetSkinInfo(v142);

    if not SkinInfo then
        return;
    end;

    local v143 = CrateScroller.Frame:FindFirstChild("Template" .. SkinInfo.Rarity);

    if not v143 then
        return;
    end;

    local v144, v145 = unpack(string.split(v142, "/"));
    local v146 = v143:Clone();
    v146.Position = UDim2.new(0.5, 0, -0.4, 0);
    v146.Size = NumberUtil:MultUDim2ByNum(v146.Size, 2);
    v146.ZIndex = 10;
    v146.BackgroundTransparency = 0;
    v146.ItemName.Text = v144;
    v146.SkinName.Text = v145;
    v146.ItemImage.Image = SkinInfo.Image;
    v146.Name = "ShowSkin";
    local v147 = script.NewSkin:Clone();
    v147.Parent = v146;
    v147.Visible = true;
    v146.Parent = u25;
    v146.Visible = true;
    SoundService:PlayLocalSound(Sounds.Sparkle);
    v146:TweenPosition(UDim2.new(0.5, 0, 0.5, 0), "Out", "Quart", 0.5, true);
    task.wait(3);
    v146:TweenPosition(UDim2.new(0.5, 0, -0.4, 0), "In", "Quart", 0.75, true);
    task.wait(0.75);
    v146:Destroy();
end);
local u148 = nil;
Remotes:WaitForChild("TeleportStatus").OnClientEvent:Connect(function(p149, p150, p151) -- Line: 1141
    -- upvalues: Loading (copy), u148 (ref), u9 (ref)
    if p150 == "Hide" then
        Loading.Enabled = false;

        return;
    end;

    if p149 then
        Loading.Load.Text = (p150 and "CONNECTION FAILED - " or "") .. p149;
    end;

    if p151 == false then
        local v152 = u148 or "";
        Loading.LoadExtra.Text = v152;
        Loading.LeaveQueue.Visible = v152 ~= "";
    else
        local v153 = p151 or "";
        Loading.LoadExtra.Text = v153;
        Loading.LeaveQueue.Visible = v153 ~= "";

        if v153 ~= "" then
            u148 = v153;
        end;
    end;

    if p150 and not u9 then
        u9 = true;
        task.wait(3);
        Loading.Enabled = false;
        u9 = false;
    end;
end);
local u154 = false;
ButtonClass.new(Loading.LeaveQueue, "BackgroundColor3", function() -- Line: 1169
    -- upvalues: u154 (ref), Sounds (copy), SoundService (copy), Remotes (copy)
    if u154 then
        return;
    end;

    u154 = true;
    local Click = Sounds.Click;
    Click.PlaybackSpeed = 0 + math.random(95, 105) / 100;
    SoundService:PlayLocalSound(Click);
    Remotes.Connect:InvokeServer("LeaveQueue");
    task.wait(1);
    u154 = false;
end, 0.8);
local success2, result2 = pcall(function() -- Line: 1192
    -- upvalues: LocalizationService (copy), LocalPlayer (copy)
    return LocalizationService:GetCountryRegionForPlayerAsync(LocalPlayer);
end);
local v155 = success2 and result2 and result2 or "US";

for i, v in pairs(RegionModule.Regions) do
    if table.find(v, v155) then
        u16 = RegionModule.CombinedRegions[i];
    end;
end;

u16 = u16 or "NA";
print(RegionModule, v155, u16);
RefreshServerList();
ToggleMenuCategory(u11, true);
u25.Enabled = true;
Sounds:WaitForChild("Music"):Play();
local EndOffer = ShopModule.Weekly1.EndOffer;
task.defer(function() -- Line: 1213
    -- upvalues: Values (copy), EndOffer (copy), NumberUtil (copy), Timer (copy), Bundles (copy)
    while true do
        local Attribute = Values:GetAttribute("ServerOS");
        local v156 = -os.difftime(Attribute, EndOffer);
        Timer.Text = NumberUtil:FormatTime(v156, "Hours", "Seconds", false);

        if v156 <= 0 then
            break;
        end;

        task.wait(1);
    end;

    for _, child in pairs(Bundles.Bundles:GetChildren()) do
        if child.Name:sub(1, 6) == "Weekly" then
            child.Visible = false;
        end;
    end;

    Bundles.WeeklyShop.Visible = false;
    Bundles.Bundles.FrameWeekly.Visible = false;
end);
task.defer(function() -- Line: 1234
    -- upvalues: u21 (copy), MarketplaceService (copy), LocalPlayer (copy), Bundles (copy), u22 (ref), UpdateServerList (copy), Remotes (copy), u2 (ref), Purchase (copy), u25 (copy)
    while true do
        local v157 = {
            VIP = false,
            LegacyVIP = false
        };

        for i, v in pairs(u21) do
            local success3, result3 = pcall(function() -- Line: 1241
                -- upvalues: v (copy), MarketplaceService (ref), LocalPlayer (ref)
                if type(v) == "string" then
                    return MarketplaceService:PlayerOwnsAsset(LocalPlayer, (tonumber(v)));
                end;

                return MarketplaceService:UserOwnsGamePassAsync(LocalPlayer.UserId, v);
            end);

            if success3 then
                local v158 = result3 == true;

                if i == "LegacyVIP" then
                    Bundles.Bundles.Scroll.VIP.LegacyOwned.Visible = v158;
                else
                    Bundles.Bundles.Scroll[i].Owned.Visible = v158;
                end;

                if v157[i] ~= nil then
                    v157[i] = v158;
                end;
            end;
        end;

        local v159 = v157.VIP or v157.LegacyVIP;

        if not u22 and v159 then
            print("VIP PURCHASED IN-GAME - UPDATING UI");
            UpdateServerList();
        end;

        u22 = v159;

        if u22 then
            Remotes.Update:FireServer();
        end;

        local Bundles2 = u2.Bundles;
        local v160 = true;

        if Bundles2 then
            if table.find(Bundles2, "JoinedGroup") then
                v160 = false;
            elseif LocalPlayer:IsInGroup(1154360) then
                Purchase:FireServer("OnlyCommon");
                v160 = false;
            end;
        end;

        u25.JoinGroup.Visible = v160;
        task.wait(10);
    end;
end);
task.defer(function() -- Line: 1286
    -- upvalues: UpdateDailyClaimed (copy)
    while true do
        UpdateDailyClaimed();
        task.wait(1);
    end;
end);

while true do
    local v161, v162 = Remotes.Fetch:InvokeServer("All");
    u1 = v161;
    u2 = v162;

    if u2 and v10 then
        Caps:FindFirstChild("CapLabel").Text = NumberUtil:FormatNumber(u2.BottleCaps);
        UpdateInventory();
        UpdateBundleVisibility();
        v10 = false;
    end;

    local v163 = false;

    for _, _ in pairs(u1) do
        v163 = true;
        break;
    end;

    if v163 and u20 then
        RefreshServerList();
        u20 = false;
    end;

    if not (u20 or v10) then
        return;
    end;

    task.wait(5);
    local v164 = false;

    for _, _ in pairs(u1) do
        v164 = true;
        break;
    end;

    if v164 and u20 then
        RefreshServerList();
        u20 = false;
    end;
end;