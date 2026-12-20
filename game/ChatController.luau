-- Players.Togglewidget0157.PlayerScripts.ChatController
-- Decompiled with Potassium's decompiler.

local Players = game:GetService("Players");
local workspace_CurrentCamera = workspace.CurrentCamera;
local ReplicatedStorage = game:GetService("ReplicatedStorage");
local UserInputService = game:GetService("UserInputService");
game:GetService("TweenService");
game:GetService("StarterGui");
game:GetService("SoundService");
local TextChatService = game:GetService("TextChatService");
local LocalPlayer = Players.LocalPlayer;
ReplicatedStorage:WaitForChild("Values");
local Modules = ReplicatedStorage:WaitForChild("Modules");
local SystemMessage = ReplicatedStorage:WaitForChild("ClientSignals"):WaitForChild("SystemMessage");
local CustomCommands = TextChatService:WaitForChild("CustomCommands");
script:WaitForChild("UpdateChannel");
local UpdateFontSize = script:WaitForChild("UpdateFontSize");
local ClearChat = CustomCommands:WaitForChild("ClearChat");
local Help = CustomCommands:WaitForChild("Help");
local Whisper = CustomCommands:WaitForChild("Whisper");
local TextChannels = TextChatService:WaitForChild("TextChannels");
TextChannels:WaitForChild("RBXGeneral");
local v1 = TextChannels:WaitForChild("WHISPER/" .. tostring(LocalPlayer.UserId), (1 / 0));
local PlayerGui = LocalPlayer:WaitForChild("PlayerGui");
local v2 = nil;
local u3 = nil;

while not (v2 and u3) do
    v2 = PlayerGui:FindFirstChild("Main");
    u3 = PlayerGui:FindFirstChild("CustomChat");

    if v2 and u3 then
        break;
    end;

    task.wait(0.2);
end;

local GiveBed = v2:WaitForChild("GiveBed");
v2:WaitForChild("RenameBed");

local function _() -- Line: 68
    -- upvalues: PlayerGui (copy)
    local Main = PlayerGui:FindFirstChild("Main");

    if Main then
        Main = Main:FindFirstChild("TeamInvite");
    end;

    local v4;

    if Main == nil then
        v4 = false;
    else
        v4 = Main.Visible;
    end;

    return v4;
end;

local ChatFrame = u3:WaitForChild("ChatFrame");
local MessagesFrame = ChatFrame:WaitForChild("MessagesFrame");
local TextboxFrame = ChatFrame:WaitForChild("TextboxFrame");
local TextBox = TextboxFrame:WaitForChild("TextBox");
local Channel = TextboxFrame:WaitForChild("Channel");
local Messages = MessagesFrame:WaitForChild("Messages");
local TemplateScrollFrame = MessagesFrame:WaitForChild("TemplateScrollFrame");
local t = Messages:WaitForChild("t");
local SettingsModule = require(Modules:WaitForChild("SettingsModule"));
local MobileModule = require(Modules:WaitForChild("MobileModule"));

if MobileModule.IsTouchDevice() then
    local v5 = MessagesFrame.Position.Y.Scale + MessagesFrame.Size.Y.Scale;
    MessagesFrame.Size = UDim2.fromScale(0.7, 0.65);
    MessagesFrame.Position = UDim2.fromScale(MessagesFrame.Position.X.Scale, v5 - 0.65);
    local v6 = ChatFrame:GetAttribute("BaseSize") or ChatFrame.Size;
    ChatFrame:SetAttribute("BaseSize", UDim2.new(0.85, 0, v6.Y.Scale, 0));
    local v7 = SettingsModule.GetSetting("General", "Chat Scale") or 1;
    ChatFrame.Size = UDim2.new(0.85 * v7, 0, v6.Y.Scale * v7, 0);

    for _, v in { t, TemplateScrollFrame:WaitForChild("t") } do
        v.Size = UDim2.new(v.Size.X.Scale, v.Size.X.Offset, 0.2, 0);
    end;

    script:GetAttributeChangedSignal("Typing"):Connect(function() -- Line: 143
        -- upvalues: Messages (copy)
        local v8 = script:GetAttribute("Typing") == true;
        Messages.Active = v8;
        Messages.ScrollingEnabled = v8;
    end);
    local v9 = script:GetAttribute("Typing") == true;
    Messages.Active = v9;
    Messages.ScrollingEnabled = v9;
end;

local GamepadService = game:GetService("GamepadService");
local RunService = game:GetService("RunService");
local GamepadIconModule = require(Modules:WaitForChild("GamepadIconModule"));
local PreferredInputController = LocalPlayer:WaitForChild("PlayerScripts"):WaitForChild("PreferredInputController");

local function _() -- Line: 155
    -- upvalues: PreferredInputController (copy)
    local v10 = PreferredInputController and PreferredInputController:GetAttribute("PreferredInput") == "Gamepad";

    return v10;
end;

local GamepadControls = ChatFrame:WaitForChild("GamepadControls");
local ToolTip = GamepadControls:WaitForChild("ToolTip");
local SendMessage = ToolTip:WaitForChild("SendMessage");
local CloseChat = ToolTip:WaitForChild("CloseChat");
GamepadIconModule.Register(SendMessage:FindFirstChildWhichIsA("ImageLabel"), "ButtonA");
GamepadIconModule.Register(CloseChat:FindFirstChildWhichIsA("ImageLabel"), "ButtonB");
GamepadControls.Visible = false;
local u11 = {
    Clan = true,
    Team = true,
    Global = true
};
local u12 = "Global";
local u13 = "Default";
local u14 = false;
local u15 = nil;
local os_clock_ret = os.clock();
local os_clock_ret2 = os.clock();
local u16 = false;
local u17 = {};
local u18 = {};
local u19 = nil;

if shared.YourTeam ~= nil then
    TextChannels:FindFirstChild("TEAM/" .. tostring(shared.YourTeam));
end;

if shared.ClanInfo ~= nil then
    TextChannels:FindFirstChild("CLAN/" .. shared.ClanInfo.ClanTag);
end;

local function _(p20: string) -- Line: 205
    -- upvalues: u11 (copy), ChatFrame (copy)
    local v21 = u11[p20];

    if v21 == nil then
        return;
    end;

    local v22 = ChatFrame:FindFirstChild("Button" .. p20);

    if not v22 then
        return;
    end;

    u11[p20] = not v21;
    v22.Text = u11[p20] and "X" or "";
end;

local function u24(p23: boolean) -- Line: 214
    -- upvalues: ChatFrame (copy)
    for _, child in ChatFrame:GetChildren() do
        if child.Name:find("Button") then
            child.Visible = p23;
        end;
    end;
end;

local function _() -- Line: 222
    -- upvalues: u12 (ref)
    u12 = u12 == "Global" and "Team" or (u12 == "Team" and "Clan" or (u12 == "Clan" and "Global" or "Global"));

    return u12;
end;

local function u27(p25: string) -- Line: 237
    -- upvalues: u3 (ref)
    local v26 = u3:GetAttribute("Color" .. (p25:find("RBXGeneral") and "Global" or (p25:find("CLAN/") and "Clan" or (p25:find("TEAM/") and "Team" or (p25:find("WHISPER/") and "Whisper" or p25))))):split(", ");

    return v26 and Color3.fromRGB(v26[1], v26[2], v26[3]) or Color3.fromRGB(153, 153, 153);
end;

local function u30() -- Line: 253
    -- upvalues: MobileModule (copy), t (copy), u17 (copy), TextBox (copy)
    local v28 = 1;

    for i = MobileModule.IsTouchDevice() and 60 or 18, 1, -1 do
        t.TextSize = i;

        if t.TextFits then
            v28 = i;
            break;
        end;

        task.wait();
        local _ = i;
    end;

    local v29 = 1;

    for _, v in u17 do
        v29 = v29 + 1;

        if v29 >= 5 then
            task.wait();
            v29 = 1;
        end;

        local Gui = v.Gui;

        if Gui then
            Gui.TextSize = v28;
        end;
    end;

    TextBox.TextSize = v28;
end;

local function u32() -- Line: 288
    -- upvalues: TemplateScrollFrame (copy), Messages (copy), u13 (ref), u17 (copy), u16 (ref)
    local AbsoluteSize = TemplateScrollFrame:FindFirstChild("t").AbsoluteSize;

    for _, child in Messages:GetChildren() do
        if child:IsA("TextLabel") and child.Name == "m" then
            child.Size = UDim2.new(0, AbsoluteSize.X, 0, AbsoluteSize.Y);
        end;
    end;

    if u13 == "Default" then
        Messages.CanvasSize = UDim2.new(0, 0, 1, 0);
        Messages.ScrollBarImageTransparency = 1;
        Messages.CanvasPosition = Vector2.new(0, 0);

        return;
    end;

    local Offset = Messages:FindFirstChild("UIListLayout").Padding.Offset;
    local v31 = #u17 * AbsoluteSize.Y + (#u17 * Offset - Offset);
    Messages.CanvasSize = UDim2.new(0, 0, 0, v31);
    Messages.ScrollBarImageTransparency = 0.6;

    if u16 then
        u16 = false;
        Messages.CanvasPosition = Vector2.new(0, v31);
    end;
end;

local function u33() -- Line: 316
    -- upvalues: u17 (copy), u13 (ref)
    for _, v in u17 do
        if v.Time and v.Gui then
            if u13 == "Default" then
                v.Gui.Visible = os.clock() - v.Time < 15;
            else
                v.Gui.Visible = true;
            end;
        end;
    end;
end;

local function u37() -- Line: 328
    -- upvalues: u17 (copy)
    local v34 = 1;

    for i = 25, 1, -1 do
        local v35 = u17[i];
        local v36;

        if v35 and v35.Gui then
            v35.Gui.LayoutOrder = v34;
            v34 = v34 + 1;
            v36 = i;
        else
            v36 = i;
        end;
    end;
end;

local function _() -- Line: 341
    -- upvalues: u33 (copy), u32 (copy), u37 (copy)
    u33();
    u32();
    u37();
end;

local function u39() -- Line: 350
    -- upvalues: u17 (copy)
    if #u17 >= 26 then
        for i = 26, #u17 do
            local v38 = u17[i];

            if v38 and v38.Gui ~= nil then
                v38.Gui:Destroy();
            end;

            table.remove(u17, i);
            local _ = i;
        end;
    end;
end;

local function u45(p40: string) -- Line: 362
    -- upvalues: u27 (copy), t (copy), Messages (copy), u17 (copy), u39 (copy), u33 (copy), u32 (copy), u37 (copy)
    local v41 = u27("System");
    local v42 = "<font color=\"rgb(" .. math.ceil(v41.R * 255) .. ", " .. math.ceil(v41.G * 255) .. ", " .. math.ceil(v41.B * 255) .. ")\"><b>";
    local v43 = t:Clone();
    v43.Name = "m";
    v43.Text = v42 .. "SYSTEM" .. "</b></font>: " .. p40;

    if not v43:FindFirstChild("ImageLabel") then
        return;
    end;

    v43.ImageLabel.Visible = false;
    v43.Visible = true;
    v43.Parent = Messages;
    local v44 = {
        Gui = v43,
        Time = os.clock()
    };
    table.insert(u17, 1, v44);
    u39();
    u33();
    u32();
    u37();
end;

local function u63(p46: userdata, p47: string) -- Line: 387
    -- upvalues: Players (copy), u27 (copy), u18 (copy), t (copy), LocalPlayer (copy), u15 (ref), Messages (copy), u17 (copy), u39 (copy), u33 (copy), u32 (copy), u37 (copy)
    if not p46.TextSource then
        return;
    end;

    if p46.Text:sub(1, 1) == "/" then
        return;
    end;

    if p46.Text:match("^%s*$") then
        return;
    end;

    p46.Text = p46.Text:sub(1, 120);
    local UserId = p46.TextSource.UserId;
    local PlayerByUserId = Players:GetPlayerByUserId(UserId);

    if not PlayerByUserId then
        warn("[ChatController] - Insert message failed, no sending player?");

        return;
    end;

    local v48 = "";

    if UserId then
        local v49 = not PlayerByUserId:GetAttribute("HideTag");
        v48 = PlayerByUserId:GetAttribute("Owner") and v49 and "<font color=\"rgb(0,157,255)\">[🛠️OWNER]</font> " or (PlayerByUserId:GetAttribute("Admin") and v49 and "<font color=\"rgb(255,102,0)\">[🔧ADMIN]</font> " or (PlayerByUserId:GetAttribute("Mod") and v49 and "<font color=\"rgb(255,84,84)\">[🔨MOD]</font> " or (PlayerByUserId:GetAttribute("VIP") and "<font color=\"rgb(255,200,0)\">[VIP]</font> " or v48)));

        if PlayerByUserId:GetAttribute("ClanTag") then
            local v50 = PlayerByUserId:GetAttribute("ClanColor") or Color3.new(1, 1, 1);
            v48 = `<font color="rgb({math.round(v50.R * 255)},{math.round(v50.G * 255)},{math.round(v50.B * 255)})">[{PlayerByUserId:GetAttribute("ClanTag")}]</font> ` .. v48;
        end;
    end;

    local v51;

    if PlayerByUserId.Team then
        v51 = PlayerByUserId.Team.TeamColor.Color;
    else
        v51 = u27(p46.TextChannel.Name);
    end;

    local v52 = "<font color=\"rgb(" .. math.ceil(v51.R * 255) .. ", " .. math.ceil(v51.G * 255) .. ", " .. math.ceil(v51.B * 255) .. ")\"><b>";
    local u53 = u18[PlayerByUserId.UserId];
    pcall(function() -- Line: 418
        -- upvalues: u53 (ref), Players (ref), PlayerByUserId (copy), u18 (ref)
        if u53 then
            u53 = u53.Thumbnail;

            return;
        end;

        u53 = Players:GetUserThumbnailAsync(PlayerByUserId.UserId, Enum.ThumbnailType.HeadShot, Enum.ThumbnailSize.Size48x48);
        u18[PlayerByUserId.UserId] = {
            Thumbnail = u53,
            Time = os.clock()
        };
    end);
    local v54 = t:Clone();
    local ImageLabel = v54:FindFirstChild("ImageLabel");

    if not ImageLabel then
        return;
    end;

    local UIStroke = ImageLabel:FindFirstChild("UIStroke");

    if UIStroke then
        local v55 = p46.TextChannel.Name:find("RBXGeneral");
        local Attribute = PlayerByUserId:GetAttribute("ClanColor");

        if v55 then
            if Attribute == nil then
                Attribute = v51;
            end;
        else
            Attribute = v51;
        end;

        UIStroke.Color = Attribute;
    end;

    ImageLabel.Image = (not u53 or typeof(u53) ~= "string") and "" or u53;
    ImageLabel.Visible = u53 and true or false;
    local v56, v57 = p46.TextChannel.Name:match("^WHISPER/(%-?%d+)_(%-?%d+)$");
    local v58;

    if v56 then
        local v59 = u27("WHISPER/");
        local v60;

        if tonumber(v56) == LocalPlayer.UserId then
            v60 = tonumber(v57);
        else
            v60 = tonumber(v56);
        end;

        local PlayerByUserId2 = Players:GetPlayerByUserId(v60);
        local v61;

        if UserId == LocalPlayer.UserId then
            if PlayerByUserId2 then
                v60 = PlayerByUserId2.DisplayName or v60;
            end;

            v61 = `To {v60}`;
        else
            v61 = `From {PlayerByUserId.DisplayName}`;
        end;

        v58 = `<font color="rgb({math.ceil(v59.R * 255)},{math.ceil(v59.G * 255)},{math.ceil(v59.B * 255)})"><b>[{v61}]</b></font> `;

        if UserId ~= LocalPlayer.UserId then
            u15 = {
                UserId = UserId,
                Name = PlayerByUserId.Name
            };
        end;
    else
        v58 = "";
    end;

    v54.Name = "m";
    v54.Text = v58 .. v48 .. v52 .. PlayerByUserId.DisplayName .. "</b></font>: " .. p46.Text;
    v54.Visible = true;
    v54.Parent = Messages;
    local v62 = {
        Gui = v54,
        Time = os.clock()
    };
    table.insert(u17, 1, v62);
    u39();
    u33();
    u32();
    u37();
end;

local function u65(p64: string) -- Line: 464
    -- upvalues: u27 (copy), u13 (ref), u16 (ref), u33 (copy), u32 (copy), u37 (copy), TextBox (copy), u24 (copy), TextboxFrame (copy), UserInputService (copy)
    script:SetAttribute("Typing", true);
    script:SetAttribute("Channel", p64);
    script:SetAttribute("ChannelColor", (u27(p64 == "Command" and "System" or p64)));
    u13 = "Expanded";
    u16 = true;
    u33();
    u32();
    u37();
    TextBox.Text = p64 == "Command" and "/" or "";
    task.wait();
    u24(true);
    TextboxFrame.Visible = true;
    TextBox:CaptureFocus();
    UserInputService.MouseBehavior = Enum.MouseBehavior.Default;
    UserInputService.MouseIconEnabled = true;
end;

local function _() -- Line: 483
    -- upvalues: u24 (copy), u13 (ref), TextboxFrame (copy), TextBox (copy), UserInputService (copy), u33 (copy), u32 (copy), u37 (copy)
    script:SetAttribute("Typing", false);
    u24(false);
    u13 = "Default";
    TextboxFrame.Visible = false;
    TextBox:ReleaseFocus();
    UserInputService.MouseBehavior = Enum.MouseBehavior.LockCenter;
    UserInputService.MouseIconEnabled = false;
    u33();
    u32();
    u37();
end;

local function _() -- Line: 494
    -- upvalues: u65 (copy), u12 (ref), PreferredInputController (copy), GamepadService (copy), GamepadControls (copy)
    u65(u12);
    local v66 = PreferredInputController and PreferredInputController:GetAttribute("PreferredInput") == "Gamepad";

    if v66 then
        pcall(function() -- Line: 497
            -- upvalues: GamepadService (ref)
            GamepadService:EnableGamepadCursor(nil);
        end);
        GamepadControls.Visible = true;
    end;
end;

local function _() -- Line: 502
    -- upvalues: u24 (copy), u13 (ref), TextboxFrame (copy), TextBox (copy), UserInputService (copy), u33 (copy), u32 (copy), u37 (copy), GamepadService (copy), GamepadControls (copy)
    script:SetAttribute("Typing", false);
    u24(false);
    u13 = "Default";
    TextboxFrame.Visible = false;
    TextBox:ReleaseFocus();
    UserInputService.MouseBehavior = Enum.MouseBehavior.LockCenter;
    UserInputService.MouseIconEnabled = false;
    u33();
    u32();
    u37();
    pcall(function() -- Line: 504
        -- upvalues: GamepadService (ref)
        GamepadService:DisableGamepadCursor();
    end);
    GamepadControls.Visible = false;
end;

local function u69(p67: userdata, p68: number) -- Line: 509
    for _, child in p67:GetChildren() do
        if child:IsA("TextSource") and child.UserId == p68 then
            return true;
        end;
    end;

    return false;
end;

local function u71(p70: string) -- Line: 519
    -- upvalues: TextChannels (copy), u69 (copy), LocalPlayer (copy)
    for _, child in TextChannels:GetChildren() do
        if child.Name:sub(1, #p70) == p70 and u69(child, LocalPlayer.UserId) then
            return child;
        end;
    end;

    return nil;
end;

local function _(p72: number, p73: number) -- Line: 548
    return `WHISPER/{math.min(p72, p73)}_{math.max(p72, p73)}`;
end;

local function u76() -- Line: 552
    -- upvalues: u13 (ref), TextBox (copy), u24 (copy), TextboxFrame (copy), UserInputService (copy), u33 (copy), u32 (copy), u37 (copy), GamepadService (copy), GamepadControls (copy), u14 (ref), TextChannels (copy), LocalPlayer (copy), u12 (ref), u71 (copy), u45 (copy)
    u13 = "Default";

    if TextBox.Text:match("^%s*$") then
        TextBox.Text = "";
        script:SetAttribute("Typing", false);
        u24(false);
        u13 = "Default";
        TextboxFrame.Visible = false;
        TextBox:ReleaseFocus();
        UserInputService.MouseBehavior = Enum.MouseBehavior.LockCenter;
        UserInputService.MouseIconEnabled = false;
        u33();
        u32();
        u37();
        pcall(function() -- Line: 504
            -- upvalues: GamepadService (ref)
            GamepadService:DisableGamepadCursor();
        end);
        GamepadControls.Visible = false;

        return;
    end;

    local v74 = nil;
    local v75 = TextBox.Text:sub(1, 120);
    TextBox.Text = v75;

    if u14 then
        v74 = TextChannels:FindFirstChild("WHISPER/" .. LocalPlayer.UserId);
    elseif u12 == "Global" then
        v74 = TextChannels:FindFirstChild("RBXGeneral");
    elseif u12 == "Team" then
        v74 = u71("TEAM/");

        if not v74 then
            u45((shared.YourTeam or 0) > 0 and "Team chat is still connecting - try again in a moment" or "Failed to send message. You are not currently in a team");
        end;
    elseif u12 == "Clan" then
        v74 = u71("CLAN/");

        if not v74 then
            u45(LocalPlayer:GetAttribute("ClanTag") and "Clan chat is still connecting - try again in a moment" or "Failed to send message. You are not currently in a clan");
        end;
    end;

    if not v74 then
        if u14 then
            warn("[ChatController] - Failed to send command, no whisper channel yet");
        end;

        script:SetAttribute("Typing", false);
        u24(false);
        u13 = "Default";
        TextboxFrame.Visible = false;
        TextBox:ReleaseFocus();
        UserInputService.MouseBehavior = Enum.MouseBehavior.LockCenter;
        UserInputService.MouseIconEnabled = false;
        u33();
        u32();
        u37();
        pcall(function() -- Line: 504
            -- upvalues: GamepadService (ref)
            GamepadService:DisableGamepadCursor();
        end);
        GamepadControls.Visible = false;

        return;
    end;

    script:SetAttribute("Typing", false);
    u24(false);
    u13 = "Default";
    TextboxFrame.Visible = false;
    TextBox:ReleaseFocus();
    UserInputService.MouseBehavior = Enum.MouseBehavior.LockCenter;
    UserInputService.MouseIconEnabled = false;
    u33();
    u32();
    u37();
    pcall(function() -- Line: 504
        -- upvalues: GamepadService (ref)
        GamepadService:DisableGamepadCursor();
    end);
    GamepadControls.Visible = false;
    local success, result = pcall(v74.SendAsync, v74, v75);

    if not success then
        warn("[ChatController] - SendAsync failed:", result);
    end;
end;

workspace_CurrentCamera:GetPropertyChangedSignal("ViewportSize"):Connect(function() -- Line: 599
    -- upvalues: u30 (copy)
    u30();
end);
TextBox:GetPropertyChangedSignal("Text"):Connect(function() -- Line: 603
    -- upvalues: TextBox (copy), u15 (ref), Players (copy), u45 (copy), u14 (ref), Channel (copy), u12 (ref), u27 (copy)
    local Text = TextBox.Text;
    local v77 = Text:lower();
    local v78;

    if v77:match("^/r%s") then
        v78 = Text:sub(4);
    elseif v77:match("^/reply%s") then
        v78 = Text:sub(8);
    else
        v78 = nil;
    end;

    if v78 then
        local v79 = u15 and Players:GetPlayerByUserId(u15.UserId);

        if v79 then
            TextBox.Text = `/w {v79.Name} ` .. v78;
            TextBox.CursorPosition = #TextBox.Text + 1;

            return;
        end;

        TextBox.Text = "/w ";
        TextBox.CursorPosition = #TextBox.Text + 1;
        u45(not u15 and "Nobody has whispered you yet" or `{u15.Name} left the server`);

        return;
    end;

    u14 = TextBox.Text:sub(1, 1) == "/";
    Channel.Text = u14 and "COMMAND" or string.upper(u12);
    local v80;

    if u14 then
        v80 = u27("System");
    else
        v80 = u27(u12);
    end;

    Channel.TextColor3 = v80;
    TextBox.Text = TextBox.Text:sub(1, 120);
end);

local function u88(p81: string) -- Line: 530
    -- upvalues: Players (copy)
    local v82 = p81:lower();
    local v83 = {};
    local v84 = {};

    for _, v in Players:GetPlayers() do
        local v85 = v.Name:lower();
        local v86 = v.DisplayName:lower();

        if v85 == v82 then
            return v;
        end;

        if v86 == v82 then
            table.insert(v83, v);
        elseif v85:sub(1, #v82) == v82 or v86:sub(1, #v82) == v82 then
            table.insert(v84, v);
        end;
    end;

    if #v83 > 0 then
        v84 = v83;
    end;

    if #v84 == 1 then
        return v84[1];
    end;

    local v87 = nil;

    if #v84 > 1 then
        return v87, "ambiguous";
    end;

    return v87, "none";
end;

for _, child in ChatFrame:GetChildren() do
    if child.Name:find("Button") then
        child.MouseButton1Click:Connect(function() -- Line: 633
            -- upvalues: child (copy), u11 (copy), ChatFrame (copy)
            local v89 = child.Name:gsub("Button", "");

            if u11[v89] == nil then
                return;
            end;

            local v90 = u11[v89];

            if v90 == nil then
                return;
            end;

            local v91 = ChatFrame:FindFirstChild("Button" .. v89);

            if not v91 then
                return;
            end;

            u11[v89] = not v90;
            v91.Text = u11[v89] and "X" or "";
        end);
    end;
end;

TextChatService.MessageReceived:Connect(function(p92: userdata) -- Line: 642
    -- upvalues: u63 (copy)
    u63(p92);
end);

function v1.OnIncomingMessage(p93: userdata) -- Line: 647
    -- upvalues: u63 (copy)
    if p93.Status == Enum.TextChatMessageStatus.Success then
        return;
    end;

    u63(p93);
end;

UpdateFontSize.Event:Connect(function() -- Line: 652
    -- upvalues: u30 (copy)
    u30();
end);
SystemMessage.OnClientEvent:Connect(function(p94: string) -- Line: 711
    -- upvalues: u45 (copy)
    if not p94 then
        return;
    end;

    u45(p94);
end);
UserInputService.InputBegan:Connect(function(p95: userdata, p96: boolean) -- Line: 716
    -- upvalues: SettingsModule (copy), u3 (ref), u76 (copy), u65 (copy), u12 (ref), GiveBed (copy), PlayerGui (copy), UserInputService (copy), u24 (copy), u13 (ref), TextboxFrame (copy), TextBox (copy), u33 (copy), u32 (copy), u37 (copy), GamepadService (copy), GamepadControls (copy), u19 (ref), RunService (copy), PreferredInputController (copy)
    if SettingsModule.MainMenuOpen() or not u3.Enabled then
        return;
    end;

    local UserInputType = p95.UserInputType;

    if UserInputType == Enum.UserInputType.Keyboard then
        local Setting = SettingsModule.GetSetting("Controls", "Start Typing");

        if p95.KeyCode == Enum.KeyCode.Return and script:GetAttribute("Typing") then
            u76();

            return;
        end;

        if p95.KeyCode.Name == SettingsModule.GetSetting("Controls", "Switch Channels") then
            if not script:GetAttribute("Typing") then
                return;
            end;

            task.wait();
            u12 = u12 == "Global" and "Team" or (u12 == "Team" and "Clan" or (u12 == "Clan" and "Global" or "Global"));
            u65(u12);

            return;
        end;

        if p95.KeyCode.Name == SettingsModule.GetSetting("Controls", "Start Command") and not script:GetAttribute("Typing") then
            u65("Command");

            return;
        end;

        if p95.KeyCode.Name == Setting then
            if not GiveBed.Visible then
                local Main = PlayerGui:FindFirstChild("Main");

                if Main then
                    Main = Main:FindFirstChild("TeamInvite");
                end;

                local v97;

                if Main == nil then
                    v97 = false;
                else
                    v97 = Main.Visible;
                end;

                if not v97 and tick() - (shared.LastTextBoxFocused or 0) > 0.1 then
                    if script:GetAttribute("Typing") then
                        return;
                    end;

                    if p95.KeyCode.Name ~= Setting then
                        return;
                    end;

                    local _, result = pcall(function() -- Line: 737
                        -- upvalues: UserInputService (ref), u3 (ref)
                        local FocusedTextBox = UserInputService:GetFocusedTextBox();

                        if FocusedTextBox and not FocusedTextBox:IsDescendantOf(u3) then
                            return true;
                        end;
                    end);

                    if result then
                        return;
                    end;

                    u65(u12);
                end;
            end;
        end;
    elseif UserInputType == Enum.UserInputType.Gamepad1 then
        local Name = p95.KeyCode.Name;

        if Name == "ButtonB" and script:GetAttribute("Typing") then
            script:SetAttribute("Typing", false);
            u24(false);
            u13 = "Default";
            TextboxFrame.Visible = false;
            TextBox:ReleaseFocus();
            UserInputService.MouseBehavior = Enum.MouseBehavior.LockCenter;
            UserInputService.MouseIconEnabled = false;
            u33();
            u32();
            u37();
            pcall(function() -- Line: 504
                -- upvalues: GamepadService (ref)
                GamepadService:DisableGamepadCursor();
            end);
            GamepadControls.Visible = false;

            return;
        end;

        if Name == "ButtonA" and script:GetAttribute("Typing") then
            u76();

            return;
        end;

        if Name == SettingsModule.GetSetting("Gamepad", "Open Map") and not script:GetAttribute("Typing") then
            u19 = tick();
            task.spawn(function() -- Line: 752
                -- upvalues: u19 (ref), RunService (ref), u65 (ref), u12 (ref), PreferredInputController (ref), GamepadService (ref), GamepadControls (ref)
                while u19 and tick() - u19 < 1.2 do
                    RunService.Heartbeat:Wait();
                end;

                if u19 and tick() - u19 >= 1.2 then
                    u19 = nil;
                    u65(u12);
                    local v98 = PreferredInputController and PreferredInputController:GetAttribute("PreferredInput") == "Gamepad";

                    if v98 then
                        pcall(function() -- Line: 497
                            -- upvalues: GamepadService (ref)
                            GamepadService:EnableGamepadCursor(nil);
                        end);
                        GamepadControls.Visible = true;
                    end;
                end;
            end);
        end;
    end;
end);
script:WaitForChild("MobileChat").Event:Connect(function(p99) -- Line: 768
    -- upvalues: SettingsModule (copy), GiveBed (copy), PlayerGui (copy), u24 (copy), u13 (ref), TextboxFrame (copy), TextBox (copy), UserInputService (copy), u33 (copy), u32 (copy), u37 (copy), u65 (copy), u12 (ref)
    if not p99 then
        return;
    end;

    if SettingsModule.MainMenuOpen() then
        return;
    end;

    if not GiveBed.Visible then
        local Main = PlayerGui:FindFirstChild("Main");

        if Main then
            Main = Main:FindFirstChild("TeamInvite");
        end;

        local v100;

        if Main == nil then
            v100 = false;
        else
            v100 = Main.Visible;
        end;

        if not v100 and tick() - (shared.LastTextBoxFocused or 0) > 0.1 then
            if not script:GetAttribute("Typing") then
                u65(u12);

                return;
            end;

            script:SetAttribute("Typing", false);
            u24(false);
            u13 = "Default";
            TextboxFrame.Visible = false;
            TextBox:ReleaseFocus();
            UserInputService.MouseBehavior = Enum.MouseBehavior.LockCenter;
            UserInputService.MouseIconEnabled = false;
            u33();
            u32();
            u37();
        end;
    end;
end);
script:WaitForChild("MobileChannel").Event:Connect(function(p101) -- Line: 781
    -- upvalues: SettingsModule (copy), u65 (copy), u12 (ref)
    if not p101 then
        return;
    end;

    if SettingsModule.MainMenuOpen() then
        return;
    end;

    if not script:GetAttribute("Typing") then
        return;
    end;

    u12 = u12 == "Global" and "Team" or (u12 == "Team" and "Clan" or (u12 == "Clan" and "Global" or "Global"));
    u65(u12);
end);
TextBox.ReturnPressedFromOnScreenKeyboard:Connect(function() -- Line: 792
    -- upvalues: MobileModule (copy), SettingsModule (copy), u76 (copy)
    if not MobileModule.IsTouch() then
        return;
    end;

    if SettingsModule.MainMenuOpen() then
        return;
    end;

    if not script:GetAttribute("Typing") then
        return;
    end;

    u76();
end);
UserInputService.InputEnded:Connect(function(p102) -- Line: 799
    -- upvalues: SettingsModule (copy), u19 (ref)
    if p102.UserInputType == Enum.UserInputType.Gamepad1 and p102.KeyCode.Name == SettingsModule.GetSetting("Gamepad", "Open Map") then
        u19 = nil;
    end;
end);
PreferredInputController:GetAttributeChangedSignal("PreferredInput"):Connect(function() -- Line: 806
    -- upvalues: PreferredInputController (copy), GamepadService (copy), GamepadControls (copy)
    if not script:GetAttribute("Typing") then
        return;
    end;

    local v103 = PreferredInputController and PreferredInputController:GetAttribute("PreferredInput") == "Gamepad";

    if v103 then
        pcall(function() -- Line: 809
            -- upvalues: GamepadService (ref)
            GamepadService:EnableGamepadCursor(nil);
        end);
        GamepadControls.Visible = true;

        return;
    end;

    pcall(function() -- Line: 812
        -- upvalues: GamepadService (ref)
        GamepadService:DisableGamepadCursor();
    end);
    GamepadControls.Visible = false;
end);
ClearChat.Triggered:Connect(function() -- Line: 819
    -- upvalues: u17 (copy), u33 (copy), u32 (copy), u37 (copy)
    for _, v in u17 do
        if v.Gui then
            v.Gui:Destroy();
        end;
    end;

    table.clear(u17);
    u33();
    u32();
    u37();
end);
Help.Triggered:Connect(function() -- Line: 830
    -- upvalues: CustomCommands (copy), u45 (copy)
    for _, child in CustomCommands:GetChildren() do
        if child:GetAttribute("Help") ~= "Hide" then
            u45("" .. child.PrimaryAlias .. (child.SecondaryAlias ~= "" and (" or " .. child.SecondaryAlias or "") or "") .. " - " .. child:GetAttribute("Help"));
        end;
    end;

    u45("/help Success, all commands listed above");
end);
Whisper.Triggered:Connect(function(p104: userdata, p105: string) -- Line: 845
    -- upvalues: LocalPlayer (copy), u45 (copy), u88 (copy), TextChannels (copy), u69 (copy)
    if p104 and p104.UserId ~= LocalPlayer.UserId then
        return;
    end;

    local v106, v107 = p105:match("^%S+%s+(%S+)%s*(.-)%s*$");

    if not v106 then
        u45("Usage: /w &lt;player&gt; &lt;message&gt;");

        return;
    end;

    local u108, v109 = u88(v106);
    local v110 = v106:gsub("&", "&amp;"):gsub("<", "&lt;"):gsub(">", "&gt;");

    if not u108 then
        local v111;

        if v109 == "ambiguous" then
            v111 = `More than one player matches "{v110}" - type more of their name`;
        else
            v111 = `No player named "{v110}" is in this server`;
        end;

        u45(v111);

        return;
    end;

    if u108 == LocalPlayer then
        u45("You can\'t whisper yourself");

        return;
    end;

    if v107 == "" then
        u45((`Type a message after the name: /w {u108.Name} &lt;message&gt;`));

        return;
    end;

    local u112 = v107:sub(1, 120);
    local UserId = LocalPlayer.UserId;
    local UserId2 = u108.UserId;
    local u113 = `WHISPER/{math.min(UserId, UserId2)}_{math.max(UserId, UserId2)}`;
    task.spawn(function() -- Line: 870
        -- upvalues: TextChannels (ref), u113 (copy), u69 (ref), LocalPlayer (ref), u108 (copy), u45 (ref), u112 (ref)
        local os_clock_ret3 = os.clock();
        local v114;

        while true do
            v114 = TextChannels:FindFirstChild(u113);

            if v114 and (u69(v114, LocalPlayer.UserId) and u69(v114, u108.UserId)) then
                break;
            end;

            task.wait(0.1);

            if os.clock() - os_clock_ret3 > 5 or not u108.Parent then
                v114 = nil;
                break;
            end;
        end;

        if not v114 then
            local v115;

            if u108.Parent then
                v115 = `Couldn't whisper {u108.DisplayName} - try again`;
            else
                v115 = `{u108.DisplayName} left the server`;
            end;

            u45(v115);

            return;
        end;

        local success, result = pcall(v114.SendAsync, v114, u112);

        if not success then
            u45((`Couldn't whisper {u108.DisplayName} - try again`));
            warn("[ChatController] - whisper SendAsync failed:", result);

            return;
        end;

        local u116 = nil;
        local v118 = v114.MessageReceived:Connect(function(p117: userdata) -- Line: 893
            -- upvalues: result (copy), u116 (ref)
            if p117.MessageId == result.MessageId then
                u116 = p117.Status;
            end;
        end);
        local os_clock_ret4 = os.clock();

        while u116 == nil and (os.clock() - os_clock_ret4 < 5 and v114.Parent) do
            task.wait(0.1);
        end;

        v118:Disconnect();

        if u116 ~= Enum.TextChatMessageStatus.Success then
            u45(u116 == Enum.TextChatMessageStatus.Floodchecked and "You\'re sending messages too fast" or `Your whisper to {u108.DisplayName} wasn't delivered (chat or privacy settings)`);
        end;
    end);
end);
local TextChatCommands = TextChatService:FindFirstChild("TextChatCommands");

if TextChatCommands then
    TextChatCommands = TextChatCommands:FindFirstChild("RBXWhisperCommand");
end;

if TextChatCommands then
    TextChatCommands.Enabled = false;
end;

u30();

while true do
    u3.Enabled = not SettingsModule.GetSetting("General", "Hide Chat");

    if os.clock() - os_clock_ret >= 20 then
        os_clock_ret = os.clock();

        for i, v in pairs(u18) do
            if os.clock() - v.Time >= 240 then
                u18[i] = nil;
            end;
        end;
    end;

    if os.clock() - os_clock_ret2 >= 0.8 then
        os_clock_ret2 = os.clock();
        u33();
        u32();
        u37();
    end;

    task.wait(0.2);
end;