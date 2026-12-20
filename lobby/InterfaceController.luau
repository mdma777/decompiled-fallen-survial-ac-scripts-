-- Players.Togglewidget0157.PlayerScripts.InterfaceController
-- Decompiled with Potassium's decompiler.

local Players = game:GetService("Players");
local ReplicatedStorage = game:GetService("ReplicatedStorage");
local StarterGui = game:GetService("StarterGui");
local LocalPlayer = Players.LocalPlayer;
local Remotes = ReplicatedStorage:WaitForChild("Remotes");
local Shared = ReplicatedStorage:WaitForChild("Modules"):WaitForChild("Shared");
local Client = ReplicatedStorage.Modules:WaitForChild("Client");
local SoundModule = require(Client:WaitForChild("SoundModule"));
local PlayerGui = LocalPlayer.PlayerGui;
local v1 = StarterGui:WaitForChild("MainMenu"):Clone();
local Loading = v1:WaitForChild("Loading");
local Main = v1:WaitForChild("Main");
Main.Visible = false;
v1.Parent = PlayerGui;
local ConfirmPrompt = Main:WaitForChild("ConfirmPrompt");
local NavBar = Main:WaitForChild("NavBar");
local ButtonList = NavBar:WaitForChild("ButtonList");
local Clans = ButtonList:WaitForChild("Clans");
local Inventory = ButtonList:WaitForChild("Inventory");
local Play = ButtonList:WaitForChild("Play");
local Settings = ButtonList:WaitForChild("Settings");
local Shop = ButtonList:WaitForChild("Shop");
local Rotate = Shop:WaitForChild("Limited"):WaitForChild("Frame"):WaitForChild("Rotate");
local Clans2 = Main:WaitForChild("Clans");
local Nav = Clans2:WaitForChild("Nav");
local Gift = Clans2:WaitForChild("Gift");
local CreateClan = Clans2:WaitForChild("CreateClan");
local GamepassClan = Clans2:WaitForChild("GamepassClan");
local FindClan = Clans2:WaitForChild("FindClan");
local YourClan = Clans2:WaitForChild("YourClan");
local Inventory2 = Main:WaitForChild("Inventory");
local Skins = Inventory2:WaitForChild("Skins");
local UIGridLayout = Skins:WaitForChild("UIGridLayout");
local Selected = Inventory2:WaitForChild("Selected");
local ServerList = Main:WaitForChild("ServerList");
local ScrollingFrame = ServerList:WaitForChild("Servers"):WaitForChild("ScrollingFrame");
local SelectedServer = ServerList:WaitForChild("SelectedServer");
local TutorialPrompt = ServerList:WaitForChild("TutorialPrompt");
local Category = ServerList:WaitForChild("Category");
local Filters = ServerList:WaitForChild("Filters");
local Settings2 = Main:WaitForChild("Settings");
local Reset = Settings2:WaitForChild("Reset");
local ChangeHotkey = Settings2:WaitForChild("ChangeHotkey");
local NavBar2 = Settings2:WaitForChild("NavBar");
local Daily = v1:WaitForChild("Daily");
local Shop2 = Main:WaitForChild("Shop");
local ShopNav = Shop2:WaitForChild("ShopNav");
local Caps = Shop2:WaitForChild("Caps");
local Case = Shop2:WaitForChild("Case");
local CaseFrames = Case:WaitForChild("CaseFrames");
local Featured = Shop2:WaitForChild("Featured");
local Gamepasses = Shop2:WaitForChild("Gamepasses");
local BuyCaps = Shop2:WaitForChild("BuyCaps");
local DailyReward = Shop2:WaitForChild("DailyReward");
local BundleContents = Shop2:WaitForChild("BundleContents");
local CaseContents = Shop2:WaitForChild("CaseContents");
local CrateScroller = Main:WaitForChild("CrateScroller");
local MedalFrame = Main:WaitForChild("MedalFrame");
local Claim = MedalFrame:WaitForChild("Claim");
local Close = MedalFrame:WaitForChild("Close");
local Requirement1 = MedalFrame:WaitForChild("Requirement1");
local Requirement2 = MedalFrame:WaitForChild("Requirement2");
local CharacterShopRerollFrame = Shop2:WaitForChild("CharacterShopRerollFrame");
local CharacterFrame = Main:WaitForChild("CharacterFrame");
local GroupAdvert = Main:WaitForChild("GroupAdvert");
shared.UIConstants = {
    PLAYER_GUI = PlayerGui,
    GUI_MAIN = v1,
    GUI_LOADING = Loading,
    FRAME_MAIN = Main,
    FRAME_CONFIRM = ConfirmPrompt,
    FRAME_NAVBAR = NavBar,
    NAV_BUTTONS = ButtonList,
    NAV_BUTTON_CLANS = Clans,
    NAV_BUTTON_INVENTORY = Inventory,
    NAV_BUTTON_PLAY = Play,
    NAV_BUTTON_SETTINGS = Settings,
    NAV_BUTTON_SHOP = Shop,
    NAV_BUTTON_SHOP_ROTATER = Rotate,
    FRAME_CLANS = Clans2,
    CLANS_NAV = Nav,
    CLANS_GIFT = Gift,
    CLANS_CREATE = CreateClan,
    CLANS_GAMEPASS = GamepassClan,
    CLANS_FIND = FindClan,
    CLANS_YOUR = YourClan,
    FRAME_INVENTORY = Inventory2,
    SCROLLFRAME_SKINS = Skins,
    SKINS_UIGRIDLAYOUT = UIGridLayout,
    FRAME_SKINS_SELECTED = Selected,
    FRAME_SERVERLIST = ServerList,
    SERVERLIST_SCROLLFRAME = ScrollingFrame,
    SERVERLIST_SELECTED = SelectedServer,
    SERVERLIST_TUTORIAL = TutorialPrompt,
    SERVERLIST_CATEGORY = Category,
    SERVERLIST_FILTERS = Filters,
    FRAME_SETTINGS = Settings2,
    SETTINGS_RESET = Reset,
    SETTINGS_CHANGEKEY = ChangeHotkey,
    SETTINGS_NAV = NavBar2,
    FRAME_DAILY = Daily,
    FRAME_SHOP = Shop2,
    SHOP_NAV = ShopNav,
    SHOP_CAPS = Caps,
    SHOP_CASE = Case,
    SHOP_CASESCROLL = CaseFrames,
    SHOP_FEATURED = Featured,
    SHOP_GAMEPASSES = Gamepasses,
    SHOP_BUYCAPS = BuyCaps,
    SHOP_DAILYREWARD = DailyReward,
    FRAME_BUNDLECONTENTS = BundleContents,
    SHOP_CASECONTENTS = CaseContents,
    FRAME_CRATESCROLLER = CrateScroller,
    FRAME_MEDAL = MedalFrame,
    MEDAL_CLAIM = Claim,
    MEDAL_CLOSE = Close,
    MEDAL_REQUIREMENT1 = Requirement1,
    MEDAL_REQUIREMENT2 = Requirement2,
    FRAME_CHARACTER_PANEL = CharacterShopRerollFrame,
    FRAME_CHARACTER = CharacterFrame,
    FRAME_GROUPADVERT = GroupAdvert
};
local shared_UIConstants = shared.UIConstants;
local UserInputService = game:GetService("UserInputService");
local GamepadService = game:GetService("GamepadService");
local GuiService = game:GetService("GuiService");

local function IsGamepadInput(p2) -- Line: 162
    return (p2 == Enum.UserInputType.Gamepad1 or (p2 == Enum.UserInputType.Gamepad2 or p2 == Enum.UserInputType.Gamepad3)) and true or p2 == Enum.UserInputType.Gamepad4;
end;

local function UpdateGamepadCursor(p3) -- Line: 169
    -- upvalues: GamepadService (copy), shared_UIConstants (copy)
    if (p3 == Enum.UserInputType.Gamepad1 or (p3 == Enum.UserInputType.Gamepad2 or p3 == Enum.UserInputType.Gamepad3)) and true or p3 == Enum.UserInputType.Gamepad4 then
        if not GamepadService.GamepadCursorEnabled then
            GamepadService:EnableGamepadCursor(shared_UIConstants.NAV_BUTTON_PLAY);
        end;
    elseif GamepadService.GamepadCursorEnabled then
        GamepadService:DisableGamepadCursor();
    end;
end;

local function StartsOnGamepad() -- Line: 181
    -- upvalues: UserInputService (copy), GuiService (copy)
    local LastInputType = UserInputService:GetLastInputType();

    return (LastInputType == Enum.UserInputType.Gamepad1 or (LastInputType == Enum.UserInputType.Gamepad2 or LastInputType == Enum.UserInputType.Gamepad3) or LastInputType == Enum.UserInputType.Gamepad4) and true or (GuiService:IsTenFootInterface() and true or UserInputService.PreferredInput == Enum.PreferredInput.Gamepad);
end;

local LastInputType = UserInputService:GetLastInputType();

if ((LastInputType == Enum.UserInputType.Gamepad1 or (LastInputType == Enum.UserInputType.Gamepad2 or LastInputType == Enum.UserInputType.Gamepad3)) and true or LastInputType == Enum.UserInputType.Gamepad4) and true or (GuiService:IsTenFootInterface() and true or UserInputService.PreferredInput == Enum.PreferredInput.Gamepad) then
    local Gamepad1 = Enum.UserInputType.Gamepad1;

    if (Gamepad1 == Enum.UserInputType.Gamepad1 or (Gamepad1 == Enum.UserInputType.Gamepad2 or Gamepad1 == Enum.UserInputType.Gamepad3)) and true or Gamepad1 == Enum.UserInputType.Gamepad4 then
        if not GamepadService.GamepadCursorEnabled then
            GamepadService:EnableGamepadCursor(shared_UIConstants.NAV_BUTTON_PLAY);
        end;
    elseif GamepadService.GamepadCursorEnabled then
        GamepadService:DisableGamepadCursor();
    end;
else
    local LastInputType2 = UserInputService:GetLastInputType();

    if (LastInputType2 == Enum.UserInputType.Gamepad1 or (LastInputType2 == Enum.UserInputType.Gamepad2 or LastInputType2 == Enum.UserInputType.Gamepad3)) and true or LastInputType2 == Enum.UserInputType.Gamepad4 then
        if not GamepadService.GamepadCursorEnabled then
            GamepadService:EnableGamepadCursor(shared_UIConstants.NAV_BUTTON_PLAY);
        end;
    elseif GamepadService.GamepadCursorEnabled then
        GamepadService:DisableGamepadCursor();
    end;
end;

UserInputService.LastInputTypeChanged:Connect(UpdateGamepadCursor);
local SoundService = game:GetService("SoundService");
local SettingsModule = require(Shared:WaitForChild("SettingsModule"));

local function ApplyVolumes() -- Line: 201
    -- upvalues: SettingsModule (copy), SoundService (copy)
    if not SettingsModule.Settings then
        return;
    end;

    local v4 = SettingsModule.GetSetting("Sound", "Master Volume") or 1;
    local General = SoundService:FindFirstChild("General");
    local Music = SoundService:FindFirstChild("Music");

    if General then
        General.Volume = (SettingsModule.GetSetting("Sound", "SFX Volume") or 1) * v4;
    end;

    if Music then
        Music.Volume = (SettingsModule.GetSetting("Sound", "Music Volume") or 1) * v4;
    end;
end;

ReplicatedStorage:GetAttributeChangedSignal("Settings"):Connect(function() -- Line: 208
    -- upvalues: ReplicatedStorage (copy), ApplyVolumes (copy)
    if not ReplicatedStorage:GetAttribute("Settings") then
        return;
    end;

    ApplyVolumes();
    ReplicatedStorage:SetAttribute("Settings", nil);
end);
task.spawn(function() -- Line: 213
    -- upvalues: SettingsModule (copy), ApplyVolumes (copy)
    while not SettingsModule.Settings do
        task.wait(0.5);
    end;

    ApplyVolumes();
end);
local u5 = false;
local task_delay_ret = task.delay(15, function() -- Line: 225, Name: ShowMenu
    -- upvalues: u5 (ref), Main (copy)
    if u5 then
        return;
    end;

    u5 = true;
    Main.Visible = true;
end);

repeat
    task.wait();
until shared.PlayerData;

if coroutine.status(task_delay_ret) == "suspended" then
    task.cancel(task_delay_ret);
end;

require(Shared:WaitForChild("SkinsModule"));
local script_NavBarUIModule = require(script.NavBarUIModule);
script_NavBarUIModule.Load();
shared_UIConstants.NAV_BUTTON_CLANS.MouseButton1Click:Connect(function() -- Line: 256
    -- upvalues: SoundModule (copy), script_NavBarUIModule (copy), shared_UIConstants (copy)
    SoundModule.PlaySound("Click");
    script_NavBarUIModule.ChangeFrame(shared_UIConstants.FRAME_CLANS);
end);
shared_UIConstants.NAV_BUTTON_CLANS.MouseEnter:Connect(function() -- Line: 260
    -- upvalues: SoundModule (copy), script_NavBarUIModule (copy), shared_UIConstants (copy)
    SoundModule.PlaySound("Hover");
    script_NavBarUIModule.Enter(shared_UIConstants.NAV_BUTTON_CLANS);
end);
shared_UIConstants.NAV_BUTTON_CLANS.MouseLeave:Connect(function() -- Line: 264
    -- upvalues: script_NavBarUIModule (copy), shared_UIConstants (copy)
    script_NavBarUIModule.Leave(shared_UIConstants.NAV_BUTTON_CLANS);
end);
shared_UIConstants.NAV_BUTTON_INVENTORY.MouseButton1Click:Connect(function() -- Line: 268
    -- upvalues: SoundModule (copy), script_NavBarUIModule (copy), shared_UIConstants (copy)
    SoundModule.PlaySound("Click");
    script_NavBarUIModule.ChangeFrame(shared_UIConstants.FRAME_INVENTORY);
end);
shared_UIConstants.NAV_BUTTON_INVENTORY.MouseEnter:Connect(function() -- Line: 272
    -- upvalues: SoundModule (copy), script_NavBarUIModule (copy), shared_UIConstants (copy)
    SoundModule.PlaySound("Hover");
    script_NavBarUIModule.Enter(shared_UIConstants.NAV_BUTTON_INVENTORY);
end);
shared_UIConstants.NAV_BUTTON_INVENTORY.MouseLeave:Connect(function() -- Line: 276
    -- upvalues: script_NavBarUIModule (copy), shared_UIConstants (copy)
    script_NavBarUIModule.Leave(shared_UIConstants.NAV_BUTTON_INVENTORY);
end);
shared_UIConstants.NAV_BUTTON_PLAY.MouseButton1Click:Connect(function() -- Line: 280
    -- upvalues: SoundModule (copy), script_NavBarUIModule (copy), shared_UIConstants (copy)
    SoundModule.PlaySound("Click");
    script_NavBarUIModule.ChangeFrame(shared_UIConstants.FRAME_SERVERLIST);
end);
shared_UIConstants.NAV_BUTTON_PLAY.MouseEnter:Connect(function() -- Line: 284
    -- upvalues: SoundModule (copy), script_NavBarUIModule (copy), shared_UIConstants (copy)
    SoundModule.PlaySound("Hover");
    script_NavBarUIModule.Enter(shared_UIConstants.NAV_BUTTON_PLAY);
end);
shared_UIConstants.NAV_BUTTON_PLAY.MouseLeave:Connect(function() -- Line: 288
    -- upvalues: script_NavBarUIModule (copy), shared_UIConstants (copy)
    script_NavBarUIModule.Leave(shared_UIConstants.NAV_BUTTON_PLAY);
end);
shared_UIConstants.NAV_BUTTON_SETTINGS.MouseButton1Click:Connect(function() -- Line: 292
    -- upvalues: SoundModule (copy), script_NavBarUIModule (copy), shared_UIConstants (copy)
    SoundModule.PlaySound("Click");
    script_NavBarUIModule.ChangeFrame(shared_UIConstants.FRAME_SETTINGS);
end);
shared_UIConstants.NAV_BUTTON_SETTINGS.MouseEnter:Connect(function() -- Line: 296
    -- upvalues: SoundModule (copy), script_NavBarUIModule (copy), shared_UIConstants (copy)
    SoundModule.PlaySound("Hover");
    script_NavBarUIModule.Enter(shared_UIConstants.NAV_BUTTON_SETTINGS);
end);
shared_UIConstants.NAV_BUTTON_SETTINGS.MouseLeave:Connect(function() -- Line: 300
    -- upvalues: script_NavBarUIModule (copy), shared_UIConstants (copy)
    script_NavBarUIModule.Leave(shared_UIConstants.NAV_BUTTON_SETTINGS);
end);
shared_UIConstants.NAV_BUTTON_SHOP.MouseButton1Click:Connect(function() -- Line: 304
    -- upvalues: SoundModule (copy), script_NavBarUIModule (copy), shared_UIConstants (copy)
    SoundModule.PlaySound("Click");
    script_NavBarUIModule.ChangeFrame(shared_UIConstants.FRAME_SHOP);
end);
shared_UIConstants.NAV_BUTTON_SHOP.MouseEnter:Connect(function() -- Line: 308
    -- upvalues: SoundModule (copy), script_NavBarUIModule (copy), shared_UIConstants (copy)
    SoundModule.PlaySound("Hover");
    script_NavBarUIModule.Enter(shared_UIConstants.NAV_BUTTON_SHOP);
end);
shared_UIConstants.NAV_BUTTON_SHOP.MouseLeave:Connect(function() -- Line: 312
    -- upvalues: script_NavBarUIModule (copy), shared_UIConstants (copy)
    script_NavBarUIModule.Leave(shared_UIConstants.NAV_BUTTON_SHOP);
end);

if not u5 then
    u5 = true;
    Main.Visible = true;
end;

local TweenService = game:GetService("TweenService");
local PopupTemplate = v1:WaitForChild("PopupTemplate");
local Parent = PopupTemplate.Parent;
local Position = PopupTemplate.Position;
local u6 = PopupTemplate.Size.Y.Scale + 0.008;
local u7 = u6 * 0.6;
local TextStrokeTransparency = PopupTemplate.TextStrokeTransparency;
local TweenInfo_new_ret = TweenInfo.new(0.45, Enum.EasingStyle.Quart, Enum.EasingDirection.Out);
local TweenInfo_new_ret2 = TweenInfo.new(0.4, Enum.EasingStyle.Back, Enum.EasingDirection.Out);
local TweenInfo_new_ret3 = TweenInfo.new(0.4, Enum.EasingStyle.Quad, Enum.EasingDirection.Out);
local u8 = {};

local function slotPosition(p9: number) -- Line: 345
    -- upvalues: Position (copy), u6 (copy)
    return UDim2.new(Position.X.Scale, Position.X.Offset, Position.Y.Scale - p9 * u6, Position.Y.Offset);
end;

local function reflow(p10: userdata?) -- Line: 356
    -- upvalues: u8 (copy), TweenService (copy), TweenInfo_new_ret (copy), Position (copy), u6 (copy)
    local v11 = #u8;

    for i, v in ipairs(u8) do
        if v ~= p10 then
            TweenService:Create(v, TweenInfo_new_ret, {
                Position = UDim2.new(Position.X.Scale, Position.X.Offset, Position.Y.Scale - (v11 - i) * u6, Position.Y.Offset)
            }):Play();
        end;
    end;
end;

local function removePopup(u12: userdata) -- Line: 366
    -- upvalues: u8 (copy), reflow (copy), TweenService (copy), TweenInfo_new_ret3 (copy)
    local table_find_ret = table.find(u8, u12);

    if not table_find_ret then
        return;
    end;

    table.remove(u8, table_find_ret);
    reflow();
    local v13 = TweenService:Create(u12, TweenInfo_new_ret3, {
        TextTransparency = 1,
        TextStrokeTransparency = 1
    });
    v13.Completed:Once(function() -- Line: 380
        -- upvalues: u12 (copy)
        u12:Destroy();
    end);
    v13:Play();
end;

Remotes:WaitForChild("Popup").OnClientEvent:Connect(function(p14: string, p15) -- Line: 386
    -- upvalues: PopupTemplate (copy), Position (copy), u6 (copy), u7 (copy), Parent (copy), u8 (copy), reflow (copy), TweenService (copy), TweenInfo_new_ret2 (copy), TextStrokeTransparency (copy), removePopup (copy)
    local u16 = PopupTemplate:Clone();
    u16.Text = p14;
    u16.TextColor3 = p15 or PopupTemplate.TextColor3;
    u16.TextTransparency = 1;
    u16.TextStrokeTransparency = 1;
    u16.Position = UDim2.new(Position.X.Scale, Position.X.Offset, Position.Y.Scale - 0 * u6, Position.Y.Offset) + UDim2.fromScale(0, u7);
    u16.Visible = true;
    u16.Parent = Parent;
    table.insert(u8, u16);
    reflow(u16);
    TweenService:Create(u16, TweenInfo_new_ret2, {
        TextTransparency = 0,
        Position = UDim2.new(Position.X.Scale, Position.X.Offset, Position.Y.Scale - 0 * u6, Position.Y.Offset),
        TextStrokeTransparency = TextStrokeTransparency
    }):Play();
    task.delay(10, function() -- Line: 407
        -- upvalues: u16 (copy), removePopup (ref)
        if u16.Parent then
            removePopup(u16);
        end;
    end);
end);