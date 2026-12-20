-- Players.Togglewidget0157.PlayerScripts.AssetPrewarmController
-- Decompiled with Potassium's decompiler.

local ContentProvider = game:GetService("ContentProvider");
local GuiService = game:GetService("GuiService");
local Players = game:GetService("Players");
local ReplicatedStorage = game:GetService("ReplicatedStorage");
local UserInputService = game:GetService("UserInputService");
local Modules = ReplicatedStorage:WaitForChild("Modules");
local TeleportStatus = ReplicatedStorage:WaitForChild("Remotes"):WaitForChild("TeleportStatus");
local AssetManifest = require(Modules:WaitForChild("Client"):WaitForChild("AssetManifest"));
local v1 = { "Animations", "Sounds", "Meshes", "Textures" };
local v2 = {
    Animations = { "Animation", "AnimationId" },
    Sounds = { "Sound", "SoundId" },
    Meshes = { "SpecialMesh", "MeshId" },
    Textures = { "Decal", "Texture" }
};
local u3 = 0;
local u4 = 0;
local u5 = 0;
local u6 = false;

local function PreloadBatch(u7: table) -- Line: 34
    -- upvalues: ContentProvider (copy), u3 (ref), u4 (ref), u5 (ref)
    local os_clock_ret = os.clock();
    local u8 = false;
    task.spawn(function() -- Line: 37
        -- upvalues: ContentProvider (ref), u7 (copy), os_clock_ret (ref), u3 (ref), u4 (ref), u8 (ref)
        local success, result = pcall(ContentProvider.PreloadAsync, ContentProvider, u7, function(p9, p10) -- Line: 38
            -- upvalues: os_clock_ret (ref), u3 (ref), u4 (ref)
            os_clock_ret = os.clock();

            if p10 == Enum.AssetFetchStatus.Success then
                u3 = u3 + 1;

                return;
            end;

            u4 = u4 + 1;
        end);

        if not success then
            warn("[AssetPrewarm] batch failed:", result);
        end;

        u8 = true;
    end);

    while not u8 do
        if os.clock() - os_clock_ret >= 10 then
            u5 = u5 + 1;
            break;
        end;

        task.wait();
    end;

    if task.wait() > 0.05 then
        task.wait(0.25);
    end;
end;

local function LoadIds(p11: table, p12: table) -- Line: 78
    -- upvalues: u6 (ref), PreloadBatch (copy)
    local v13 = p12[1];
    local v14 = p12[2];

    for i = 1, #p11, 20 do
        local v15 = i;

        while u6 do
            script:SetAttribute("Waiting", true);
            task.wait(0.5);
        end;

        script:SetAttribute("Waiting", nil);
        local v16 = {};

        for i2 = v15, math.min(v15 + 20 - 1, #p11) do
            local Instance_new_ret = Instance.new(v13);
            Instance_new_ret[v14] = `rbxassetid://{p11[i2]}`;
            table.insert(v16, Instance_new_ret);
            local _ = i2;
        end;

        PreloadBatch(v16);

        for _, v in v16 do
            v:Destroy();
        end;
    end;
end;

(function() -- Line: 65, Name: WatchTeleport
    -- upvalues: TeleportStatus (copy), u6 (ref), Players (copy)
    TeleportStatus.OnClientEvent:Connect(function(p17: string?, p18: boolean?) -- Line: 66
        -- upvalues: u6 (ref)
        if p18 then
            u6 = false;

            return;
        end;

        if type(p17) == "string" and p17:find("^Teleporting") then
            u6 = true;
        end;
    end);
    Players.LocalPlayer.OnTeleport:Connect(function(p19) -- Line: 73
        -- upvalues: u6 (ref)
        u6 = p19 ~= Enum.TeleportState.Failed;
    end);
end)();

if not game:IsLoaded() then
    game.Loaded:Wait();
end;

local os_clock_ret = os.clock();
local v20 = GuiService:IsTenFootInterface();
local v21 = not v20 and UserInputService.TouchEnabled and not UserInputService.KeyboardEnabled;

for _, v in AssetManifest do
    if not (v.SkipOnLowMemory and (v20 or v21)) then
        script:SetAttribute("Tier", v.Name);
        local v22 = v;

        for _, v3 in v1 do
            LoadIds(v22[v3], v2[v3]);
        end;
    end;
end;

local v23 = os.clock() - os_clock_ret;
local math_floor_ret = math.floor(v23);
script:SetAttribute("Tier", "Done");
script:SetAttribute("Seconds", math_floor_ret);
print((`[AssetPrewarm] {u3} assets in {math_floor_ret}s, {u4} failed, {u5} batches moved on from`));