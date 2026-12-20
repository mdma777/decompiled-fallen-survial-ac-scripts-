-- Players.Togglewidget0157.PlayerScripts.SettingsApplier
-- Decompiled with Potassium's decompiler.

local ReplicatedStorage = game:GetService("ReplicatedStorage");
local Players = game:GetService("Players");
local Lighting = game:GetService("Lighting");
local SoundService = game:GetService("SoundService");
local LocalPlayer = Players.LocalPlayer;
local PlayerGui = LocalPlayer:WaitForChild("PlayerGui");
local PlayerScripts = LocalPlayer:WaitForChild("PlayerScripts");
local Modules = ReplicatedStorage:WaitForChild("Modules");
local SettingsModule = require(Modules:WaitForChild("SettingsModule"));
local UpdateFontSize = PlayerScripts:WaitForChild("ChatController"):WaitForChild("UpdateFontSize");
local Jukebox = SoundService:WaitForChild("Jukebox");
local Gunshots = SoundService:WaitForChild("Gunshots");
local GunshotReverb = SoundService:WaitForChild("GunshotReverb");
local General = SoundService:WaitForChild("General");
local Music = SoundService:WaitForChild("Music", 10);

while true do
    local CustomChat = PlayerGui:FindFirstChild("CustomChat");
    CustomChat = CustomChat;
    local u1;

    if CustomChat then
        u1 = CustomChat:FindFirstChild("ChatFrame");
    end;

    if CustomChat and u1 then
        local Signs = ReplicatedStorage:WaitForChild("Signs");
        local Bloom = Lighting:WaitForChild("Bloom");
        local SunRays = Lighting:WaitForChild("SunRays");
        local u2 = { "FPS", "Ping", "ServerLoad" };

        while not SettingsModule.Settings do
            task.wait();
        end;

        local function u5() -- Line: 57
            -- upvalues: PlayerGui (copy), SettingsModule (copy), u2 (copy)
            local Main = PlayerGui:FindFirstChild("Main");

            if Main then
                Main = Main:FindFirstChild("ClientInfo");
            end;

            if not Main then
                return;
            end;

            local v3 = SettingsModule.GetSetting("Graphics", "Performance Stats") == true;

            for _, v in u2 do
                local v4 = Main:FindFirstChild(v);

                if v4 then
                    v4.Visible = v3;
                end;
            end;
        end;

        local function v8(p6) -- Line: 70
            -- upvalues: ReplicatedStorage (copy), Signs (copy), SettingsModule (copy), CustomChat (ref), Lighting (copy), Bloom (copy), SunRays (copy), u5 (copy), Jukebox (copy), Gunshots (copy), GunshotReverb (copy), General (copy), Music (copy), u1 (ref), UpdateFontSize (copy)
            if p6 ~= true and not ReplicatedStorage:GetAttribute("Settings") then
                return;
            end;

            Signs:SetAttribute("ToggleSigns", SettingsModule.GetSetting("General", "Auto Hide All Signs") == true);
            CustomChat:SetAttribute("Hidden", SettingsModule.GetSetting("General", "Hide Chat") == true);
            Lighting.GlobalShadows = SettingsModule.GetSetting("Graphics", "Shadows") == true;
            Bloom.Enabled = SettingsModule.GetSetting("Graphics", "Bloom") == true;
            SunRays.Enabled = SettingsModule.GetSetting("Graphics", "Sun Rays") == true;
            local v7 = workspace.Terrain:FindFirstChildOfClass("Clouds");

            if v7 then
                v7.Enabled = SettingsModule.GetSetting("Graphics", "Clouds") == true;
            end;

            u5();
            local Setting = SettingsModule.GetSetting("Sound", "Master Volume");
            Jukebox.Volume = SettingsModule.GetSetting("General", "Mute Jukeboxes") and 0 or SettingsModule.GetSetting("Sound", "Jukebox Volume") * Setting;
            Gunshots.Volume = SettingsModule.GetSetting("Sound", "Gunshot Volume") * Setting;
            GunshotReverb.Volume = SettingsModule.GetSetting("Sound", "Gunshot Volume") * Setting;

            for _, v in { General } do
                v.Volume = SettingsModule.GetSetting("Sound", "SFX Volume") * Setting;
            end;

            if Music then
                Music.Volume = (SettingsModule.GetSetting("Sound", "Music Volume") or 1) * Setting;
            end;

            if u1 then
                local Setting2 = SettingsModule.GetSetting("General", "Chat Scale");
                local Attribute = u1:GetAttribute("BaseSize");
                u1.Size = UDim2.new(Attribute.X.Scale * Setting2, 0, Attribute.Y.Scale * Setting2, 0);
                task.delay(0.5, function() -- Line: 99
                    -- upvalues: UpdateFontSize (ref)
                    UpdateFontSize:Fire();
                end);
            end;

            ReplicatedStorage:SetAttribute("Settings", nil);
        end;

        ReplicatedStorage:GetAttributeChangedSignal("Settings"):Connect(v8);
        PlayerGui.ChildAdded:Connect(function(p9) -- Line: 108
            -- upvalues: u5 (copy)
            if p9.Name ~= "Main" then
                return;
            end;

            p9:WaitForChild("ClientInfo", 10);
            u5();
        end);
        v8(true);

        return;
    end;

    task.wait();
end;