-- Players.Togglewidget0157.PlayerScripts.LoadingScreenController
-- Decompiled with Potassium's decompiler.

local ReplicatedStorage = game:GetService("ReplicatedStorage");
local Players = game:GetService("Players");
local RunService = game:GetService("RunService");
local Values = ReplicatedStorage:WaitForChild("Values");
local Modules = ReplicatedStorage:WaitForChild("Modules");
local NumberUtil = require(Modules:WaitForChild("NumberUtil"));
local LoadingScreen = ReplicatedStorage:WaitForChild("LoadingScreen");
local Ping = ReplicatedStorage:WaitForChild("Ping");
local LocalPlayer = Players.LocalPlayer;
local PlayerGui = LocalPlayer:WaitForChild("PlayerGui");
local os_clock_ret = os.clock();
local u1 = 0;
local u2 = false;
local LoadingScreen2 = script:WaitForChild("LoadingScreen");
LoadingScreen2.Parent = PlayerGui;
task.spawn(pcall, function() -- Line: 39
    -- upvalues: LoadingScreen2 (copy)
    require(LoadingScreen2:WaitForChild("LoadingUI")).Init(LoadingScreen2);
end);
local Load = LoadingScreen2:WaitForChild("Load");
local Background = LoadingScreen2:WaitForChild("BG"):WaitForChild("Background");
local string_split_ret = string.split(Background:GetAttribute("Choices"), ",");

local function _() -- Line: 43
    -- upvalues: Background (copy), string_split_ret (copy)
    Background.Image = string_split_ret[math.random(#string_split_ret)];
end;

Background.Image = string_split_ret[math.random(#string_split_ret)];
LoadingScreen2.Enabled = Values.Loading.Value;
LoadingScreen.OnClientEvent:Connect(function(p3, ...) -- Line: 49
    -- upvalues: Load (copy), LoadingScreen2 (copy), Background (copy), string_split_ret (copy), PlayerGui (copy), LocalPlayer (copy), ReplicatedStorage (copy), NumberUtil (copy)
    local v4 = { ... };

    if p3 == "Update" then
        Load.Text = "Loading " .. v4[1] .. " (" .. v4[2] .. "/" .. v4[3] .. ")";

        return;
    end;

    if p3 == "Toggle" then
        if v4[1] == true and not LoadingScreen2.Enabled then
            Background.Image = string_split_ret[math.random(#string_split_ret)];
        end;

        LoadingScreen2.Enabled = v4[1] == true;

        return;
    end;

    if p3 == "Invalid" then
        local v5 = v4[1];
        warn("INVALID:", v5);
        local Main = PlayerGui:FindFirstChild("Main");

        if not Main then
            return;
        end;

        Main.Invalids.Text = v5;
        task.wait(4);

        if not (Main and (Main.Parent and Main.Invalids.Text == v5)) then
            return;
        end;

        Main.Invalids.Text = "";

        return;
    end;

    if p3 == "SetExtraText" then
        local Main = PlayerGui:FindFirstChild("Main");

        if not Main then
            return;
        end;

        local ClientInfo = Main:FindFirstChild("ClientInfo");

        if not ClientInfo then
            return;
        end;

        ClientInfo.Extra.Text = v4[1] or "";

        return;
    end;

    if p3 ~= "GunGameStats" then
        if p3 == "UpdateSign" then
            ReplicatedStorage:SetAttribute("LabelsOwned", v4[1]);

            return;
        end;

        if p3 == "CombatLog" then
            local v6 = v4[1];

            if not v6 then
                return;
            end;

            local v7 = v4[2];
            local v8;

            if type(v7) == "table" then
                v8 = `{v7[1] == v7[2] and "" or v7[1]}(@{v7[2]}):{v7[3]}`;
            else
                v8 = nil;
            end;

            warn(not v8 and "COMBAT LOG:" or `COMBAT LOG FOR {v8}:`);
            local v9 = v8 or "YOU";

            for _, v in v6 do
                local v10 = v[1];
                local v11 = v[2];
                local v12 = v[3];
                local v13 = v[5];
                local v14 = v[6];
                local v15 = v[7];
                local v16 = v[8];
                local v17 = v[9];
                local v18 = v[10];
                local v19 = v[11];
                local v20 = v[12];
                local v21 = v[13];
                local v22 = `{v11 == v12 and "" or v11}(@{v12}):{v[4]}`;
                local v23 = DateTime.fromUnixTimestampMillis(v13):ToLocalTime();
                local v24;

                if v16 then
                    v24 = NumberUtil:RoundNumber(v16, 3, true);
                else
                    v24 = nil;
                end;

                local v25;

                if v18 then
                    v25 = NumberUtil:RoundNumber(v18, 1, true);
                else
                    v25 = nil;
                end;

                local v26;

                if v17 then
                    v26 = NumberUtil:RoundNumber(v17, 1, true);
                elseif v18 and v20 then
                    v26 = v25;
                else
                    v26 = nil;
                end;

                local v27 = `{v14}{v21 == 0 and " (Thrown)" or ""}`;
                local v28 = not v20 and "" or `[INVALID{type(v20) ~= "string" and "" or ": " .. v20:upper()}] `;
                local v29;

                if v10 then
                    v29 = v22;
                else
                    v29 = v9;
                end;

                if v10 then
                    v22 = v9;
                end;

                local v30 = `[LOG] [{v23.Hour}:{v23.Minute}:{v23.Second}:{v23.Millisecond}] {v28}{v29} HIT {v22} USING {v27} (LIMB: {v15}) (DISTANCE: {v24}) (OLD HEALTH: {v26}) (NEW HEALTH: {v25}{v19 == 0 and " DOWNED" or (v19 == 1 and " KILLED" or "")})`;

                if v20 then
                    warn(v30);
                else
                    print(v30);
                end;
            end;
        end;

        return;
    end;

    local Main = PlayerGui:FindFirstChild("Main");

    if not Main then
        return;
    end;

    local GUNGAME = Main:FindFirstChild("GUNGAME");

    if not GUNGAME then
        return;
    end;

    local v31 = v4[1] == true;
    GUNGAME.Visible = v31;

    if not v31 then
        return;
    end;

    local v32 = v4[2];

    if type(v32) ~= "table" then
        return;
    end;

    local v33 = false;

    for i = 1, 5 do
        local v34 = v32[i];
        local v35;

        if v34 and v34.UserId == LocalPlayer.UserId then
            v35 = i;
            v33 = true;
        else
            v35 = i;
        end;
    end;

    if not v33 then
        for _, v in v32 do
            if v.UserId == LocalPlayer.UserId then
                v32[math.min(#v32 + 1, 5)] = v;
                break;
            end;
        end;
    end;

    for i = 1, 5 do
        local v36 = GUNGAME["Label" .. i];
        local v37 = v32[i];
        local v38;

        if v37 then
            v36.Text = `{v37.Name} - {v37.Points}`;
            v36.TextColor3 = v37.UserId == LocalPlayer.UserId and Color3.fromRGB(0, 80, 255) or Color3.new(1, 1, 1);
            v36.Visible = true;
            v38 = i;
        else
            v36.Visible = false;
            v38 = i;
        end;
    end;
end);
RunService.Heartbeat:Connect(function() -- Line: 166
    -- upvalues: u1 (ref), os_clock_ret (ref), PlayerGui (copy), NumberUtil (copy), LocalPlayer (copy), u2 (ref), Ping (copy)
    u1 = u1 + 1;

    if os.clock() - os_clock_ret < 1 then
        return;
    end;

    local Main = PlayerGui:FindFirstChild("Main");

    if not Main then
        return;
    end;

    local ClientInfo = Main.ClientInfo;
    local v39 = NumberUtil:RoundNumber(u1 / (os.clock() - os_clock_ret), 2);
    u1 = 0;
    ClientInfo.FPS.Text = "FPS: " .. v39;
    os_clock_ret = os.clock();

    if ClientInfo and (ClientInfo.Parent and ClientInfo:FindFirstChild("Ping")) then
        local Ping2 = ClientInfo.Ping;
        local v40 = LocalPlayer:GetNetworkPing() * 1000;
        Ping2.Text = "Ping: " .. math.floor(v40) .. "ms";
        local ServerLoad = ClientInfo:FindFirstChild("ServerLoad");

        if ServerLoad then
            if u2 then
                ServerLoad.Text = "Server CPU Load: " .. Ping:InvokeServer() .. "%";

                return;
            end;

            ServerLoad.Text = "";
        end;
    end;
end);
PlayerGui.ChildAdded:Connect(function(p41) -- Line: 198
    -- upvalues: u2 (ref)
    if p41.Name ~= "AdminMenu" then
        return;
    end;

    u2 = p41:GetAttribute("Tester") == nil;
end);
local v42;

if PlayerGui:FindFirstChild("AdminMenu") == nil then
    v42 = false;
else
    v42 = PlayerGui.AdminMenu:GetAttribute("Tester") == nil;
end;

u2 = v42;