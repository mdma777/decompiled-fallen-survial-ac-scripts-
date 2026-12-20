-- ReplicatedFirst.Preload
-- Decompiled with Potassium's decompiler.

if not LPH_OBFUSCATED then
    LPH_OBFUSCATED = false;

    function LPH_NO_VIRTUALIZE(...)
        return ...;
    end;

    function LPH_JIT_MAX(...)
        return ...;
    end;
end;

_ = math.random();
local Players = game:GetService("Players");
local ReplicatedFirst = game:GetService("ReplicatedFirst");
local ReplicatedStorage = game:GetService("ReplicatedStorage");
local ContentProvider = game:GetService("ContentProvider");
local StarterGui = game:GetService("StarterGui");
local SoundService = game:GetService("SoundService");
local RunService = game:GetService("RunService");
local UserInputService = game:GetService("UserInputService");
game:GetService("Stats");
local LocalPlayer = Players.LocalPlayer;
local u6 = LPH_JIT_MAX(function(p1: userdata, p2: string, p3: number?) -- Line: 44
    local v4 = 0;

    while v4 < (p3 or (1 / 0)) do
        local v5 = p1:FindFirstChild(p2);

        if v5 then
            return v5;
        end;

        v4 = v4 + task.wait(0.1);
    end;
end);
local v7 = u6(script, "LoadingScreen");
local v8 = u6(LocalPlayer, "PlayerGui");
local v9 = u6(ReplicatedStorage, "Modules");
local u10 = v7:Clone();
u10.Parent = v8;
local LoadingUI = u10:FindFirstChild("LoadingUI");

if LoadingUI then
    task.spawn(pcall, function() -- Line: 65
        -- upvalues: LoadingUI (copy), u10 (copy)
        require(LoadingUI).Init(u10);
    end);
end;

local Background = u10.BG:FindFirstChild("Background");
local v11;

if Background then
    v11 = Background:GetAttribute("Choices");
else
    v11 = Background;
end;

if v11 then
    local string_split_ret = string.split(v11, ",");
    Background.Image = string_split_ret[math.random(#string_split_ret)];
end;

ReplicatedFirst:RemoveDefaultLoadingScreen();
local u12 = nil;
local u13 = nil;
local u14 = nil;
local v38, v39, v40 = pcall(function() -- Line: 76
    -- upvalues: u12 (ref), u13 (ref), u14 (ref)
    local debug_info_ret, v15, v16, v17, v18, v19 = debug.info(0, "sfnal\0");
    local string_match_ret, v20 = string.match(`{v15}`, "(function: )(%w+)");

    if debug_info_ret ~= "[C]" or (v19 ~= -1 or (v16 ~= "info" or (v17 ~= 0 or not (v18 and (string_match_ret and #v20 == 18))))) then
        return 0, `{debug_info_ret}/{v19}/{v15}/{v16}/{v17}/{v18}`;
    end;

    u12 = v20 / 2;
    local debug_info_ret2, v21, v22, v23, v24, v25 = debug.info(1, "sfnal\0");

    if debug_info_ret2 ~= "ReplicatedFirst.Preload" or (v22 ~= "" or (v23 ~= 0 or (v24 or not string.match(`{v21}`, "(function: )(%w+)")))) then
        return 1, `{debug_info_ret2}/{v25}/{v21}/{v22}/{v23}/{v24}`;
    end;

    local debug_info_ret3, v26, v27, v28, v29, v30 = debug.info(2, "sfnal\0");
    local string_match_ret2, v31 = string.match(`{v26}`, "(function: )(%w+)");

    if debug_info_ret3 ~= "[C]" or (v30 ~= -1 or (v27 ~= "pcall" or (v28 ~= 0 or not (v29 and (string_match_ret2 and #v31 == 18))))) then
        return 2, `{debug_info_ret3}/{v30}/{v26}/{v27}/{v28}/{v29}`;
    end;

    u13 = v31 / 2;
    local debug_info_ret4, v32, v33, v34, v35, v36 = debug.info(3, "sfnal\0");
    local string_match_ret3, v37 = string.match(`{v32}`, "(function: )(%w+)");

    if debug_info_ret4 ~= "ReplicatedFirst.Preload" or (v33 ~= "" or (v34 ~= 0 or not (v35 and (string_match_ret3 and #v37 == 18)))) then
        return 3, `{debug_info_ret4}/{v36}/{v32}/{v33}/{v34}/{v35}`;
    end;

    local debug_info_ret5 = debug.info(4, "s");

    if debug_info_ret5 then
        return 4, debug_info_ret5;
    end;

    u14 = v37 / 2;

    return "";
end);
local v41 = require(u6(v9, "AssetContainer"));
local success, result = pcall(v41, u12, u13, u14);
local v42 = success ~= true and true or type(result) ~= "function";

if v42 or (v38 ~= true or (v39 ~= "" or v40 ~= nil)) then
    local v43;

    while true do
        v43 = ReplicatedStorage:FindFirstChild("ClientSignals");

        if v43 then
            break;
        end;

        task.wait();
    end;

    local v44;

    while true do
        v44 = v43:FindFirstChild("Inventory");

        if v44 then
            break;
        end;

        task.wait();
    end;

    if v42 then
        v44:FireServer(12, success, (tostring(result)));
    else
        v44:FireServer(14, v38, v39, v40);
    end;

    return;
end;

result("Setup", "C\233\147\186\243\221\172\1J\189N\129\236\240-(\186a\197\171", "\239\1\\\128\156\167\177\169\3\141\205\23\246\220\11*\224\225\211\6", function(p45: number) -- Line: 140
    -- upvalues: LocalPlayer (copy), result (copy)
    if p45 == LocalPlayer.UserId then
        result("Fire", "C\233\147\186\243\221\172\1J\189N\129\236\240-(\186a\197\171", "\239\1\\\128\156\167\177\169\3\141\205\23\246\220\11*\224\225\211\6", tick(), os.clock(), p45);

        return;
    end;

    while true do

    end;
end);
task.wait(3);

if not game:IsLoaded() then
    game.Loaded:Wait();
end;

local u46 = u6(ReplicatedStorage, "VMs");
local u47 = u6(ReplicatedStorage, "Armors");
local u48 = u6(ReplicatedStorage, "Attachments");
local u49 = u6(ReplicatedStorage, "Benches");
local u50 = u6(ReplicatedStorage, "Sleeves");
local u51 = u6(ReplicatedStorage, "VFX");
local v52 = u6(ReplicatedStorage, "UIs");
local v53 = u6(ReplicatedStorage, "LoadedPlayerSounds");
local u54 = u6(u10, "Skip");
local u55 = nil;
task.spawn(pcall, function() -- Line: 169
    -- upvalues: u6 (copy), ReplicatedStorage (copy), u55 (ref)
    local v56 = u6(ReplicatedStorage, "MapRender", 15);

    if v56 then
        v56 = u6(v56, "MapRenderClient", 15);
    end;

    if not v56 then
        return;
    end;

    local v57 = require(v56);
    local v58 = 0;

    while not v57.Listening and v58 < 15 do
        v58 = v58 + task.wait(0.1);
    end;

    if v57.Listening then
        u55 = v57;
        v57.Want(true);
    end;
end);
local u59 = { {
        Name = "UI",
        Holder = "Decal",
        Property = "Texture",
        Assets = {},
        Added = {}
    }, {
        Name = "Sounds",
        Holder = "Sound",
        Property = "SoundId",
        Assets = {},
        Added = {}
    }, {
        Name = "Animations",
        Holder = "Animation",
        Property = "AnimationId",
        Assets = {},
        Added = {}
    }, {
        Name = "Textures",
        Holder = "Decal",
        Property = "Texture",
        Assets = {},
        Added = {}
    }, {
        Name = "Meshes",
        Holder = "SpecialMesh",
        Property = "MeshId",
        Assets = {},
        Added = {}
    } };
local u62 = LPH_JIT_MAX(function(p60, p61) -- Line: 193
    -- upvalues: u59 (copy)
    for _, v in pairs(u59) do
        if v.Name == p60 then
            local Assets = v.Assets;

            if not (p61 and (p61 ~= "" and not v.Added[p61])) then
                return;
            end;

            v.Added[p61] = true;
            table.insert(Assets, p61);

            return;
        end;
    end;
end);

for _, descendant in pairs(v52:GetDescendants()) do
    if descendant:IsA("ImageButton") or descendant:IsA("ImageLabel") then
        u62("UI", descendant.Image);
    end;
end;

for _, descendant in pairs(StarterGui:GetDescendants()) do
    if descendant:IsA("ImageButton") or descendant:IsA("ImageLabel") then
        u62("UI", descendant.Image);
    end;
end;

local Footsteps = v53:FindFirstChild("Footsteps");

for _, v in pairs(Footsteps and Footsteps:GetChildren() or {}) do
    if v:IsA("Sound") then
        u62("Sounds", v.SoundId);
    end;
end;

u62("Sounds", v53:FindFirstChild("Equip"));
u62("Sounds", SoundService:FindFirstChild("Hit"));
u62("Sounds", SoundService:FindFirstChild("HitHead"));

for _, child in pairs(u46:GetChildren()) do
    local LocalAnims = child:FindFirstChild("LocalAnims");

    if LocalAnims then
        for _, child2 in pairs(LocalAnims:GetChildren()) do
            if child2:IsA("Animation") then
                u62("Animations", child2.AnimationId);
            end;
        end;
    end;
end;

local v63 = game:GetService("GuiService"):IsTenFootInterface();

if not (v63 or not v63 and UserInputService.TouchEnabled and not UserInputService.KeyboardEnabled) then
    LPH_JIT_MAX(function() -- Line: 237
        -- upvalues: u49 (copy), u46 (copy), u47 (copy), u50 (copy), u48 (copy), u51 (copy), u62 (copy)
        local v64 = 0;

        for _, v in {
            u49,
            u46,
            u47,
            u50,
            u48,
            u51
        } do
            for _, descendant in v:GetDescendants() do
                if descendant:IsA("MeshPart") then
                    u62("Textures", descendant.TextureID);
                    u62("Meshes", descendant.MeshId);
                end;

                v64 = v64 + 1;

                if v64 % 300 == 0 then
                    task.wait();
                end;
            end;
        end;
    end)();
end;

local u65 = false;
local task_spawn_ret = task.spawn(LPH_NO_VIRTUALIZE(function() -- Line: 256
    -- upvalues: u59 (copy), u10 (copy), ContentProvider (copy), u55 (ref), u65 (ref)
    for _, v in u59 do
        local Assets = v.Assets;
        local string_upper_ret = string.upper(v.Name);
        u10.Load.Text = `LOADING {string_upper_ret} (0/{#Assets})`;
        local v66 = v;
        local u67 = 0;
        local u68 = 0;

        for i = 1, #Assets, 200 do
            local _ = i;
            local u69 = {};

            for i2 = i, math.min(i + 200 - 1, #Assets) do
                local v70 = Assets[i2];
                local v71;

                if type(v70) == "string" then
                    v71 = Instance.new(v66.Holder);
                    v71[v66.Property] = v70;
                else
                    v71 = v70;
                end;

                table.insert(u69, v71);
                local _ = i2;
            end;

            local os_clock_ret = os.clock();
            local u72 = false;
            task.spawn(function() -- Line: 283
                -- upvalues: ContentProvider (ref), u69 (copy), os_clock_ret (ref), u10 (ref), u67 (ref), u68 (ref), string_upper_ret (copy), Assets (copy), u72 (ref)
                ContentProvider:PreloadAsync(u69, function(p73, p74) -- Line: 284
                    -- upvalues: os_clock_ret (ref), u10 (ref), u67 (ref), u68 (ref), string_upper_ret (ref), Assets (ref)
                    os_clock_ret = os.clock();

                    if not u10.Parent then
                        return;
                    end;

                    u67 = u67 + 1;
                    local os_clock_ret2 = os.clock();

                    if os_clock_ret2 - u68 < 0.1 then
                        return;
                    end;

                    u68 = os_clock_ret2;
                    u10.Load.Text = `LOADING {string_upper_ret} ({u67}/{#Assets})`;
                end);
                u72 = true;
            end);

            repeat
                task.wait();
            until u72 or os.clock() - os_clock_ret >= 5;
        end;
    end;

    if u55 then
        local v75 = 0;

        while not u55.Header and v75 < 2 do
            v75 = v75 + task.wait(0.1);
        end;

        local v76 = 0;

        while u10.Parent and (u55.Header and (not u55.Complete and v76 < 20)) do
            u10.Load.Text = `LOADING MAP IMAGE ({u55.TilesDrawn}/{u55.Header.TilesX * u55.Header.TilesY})`;
            v76 = v76 + task.wait(0.1);
        end;
    end;

    u65 = true;
end));
LPH_JIT_MAX(function() -- Line: 320
    -- upvalues: u65 (ref), RunService (copy), UserInputService (copy), u54 (copy), task_spawn_ret (copy)
    local v77 = 0;

    while not u65 do
        v77 = v77 + task.wait();

        if v77 >= (RunService:IsStudio() and 0.1 or 60) then
            UserInputService.MouseBehavior = Enum.MouseBehavior.Default;
            UserInputService.MouseIconEnabled = true;

            if not u54.Visible then
                u54.Activated:Connect(function() -- Line: 329
                    -- upvalues: task_spawn_ret (ref), u65 (ref)
                    task.cancel(task_spawn_ret);
                    u65 = true;
                end);
                u54.Visible = true;
            end;
        end;
    end;

    UserInputService.MouseBehavior = Enum.MouseBehavior.LockCenter;
    UserInputService.MouseIconEnabled = false;
    print("FINISHED PRELOAD IN", v77, "SECONDS");
end)();
u10:Destroy();
result("Fire", "C\233\147\186\243\221\172\1J\189N\129\236\240-(\186a\197\171", "\239\1\\\128\156\167\177\169\3\141\205\23\246\220\11*\224\225\211\6", tick(), os.clock());