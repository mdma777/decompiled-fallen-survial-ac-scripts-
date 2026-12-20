-- NIL.InteractController
-- Decompiled with Potassium's decompiler.

local ReplicatedStorage = game:GetService("ReplicatedStorage");
local Players = game:GetService("Players");
local RunService = game:GetService("RunService");
local HttpService = game:GetService("HttpService");
local UserInputService = game:GetService("UserInputService");
local UserService = game:GetService("UserService");
local MarketplaceService = game:GetService("MarketplaceService");
Drops = workspace:WaitForChild("Drops");
Bases = workspace:WaitForChild("Bases");
Animals = workspace:WaitForChild("Animals");
Plants = workspace:WaitForChild("Plants");
Vegetation = workspace:WaitForChild("Vegetation");
Modules = ReplicatedStorage:WaitForChild("Modules");
VFX_PARTS = workspace:WaitForChild("VFX");
VFX_STORAGE = ReplicatedStorage:WaitForChild("VFX");
Values = ReplicatedStorage:WaitForChild("Values");
local u1 = {
    Data = nil
};
workspace:GetAttributeChangedSignal("OceanMask"):Connect(function() -- Line: 33
    -- upvalues: u1 (copy)
    u1.Data = nil;
end);

function u1.IsOceanAt(p2, p3) -- Line: 36
    -- upvalues: u1 (copy)
    local Data = u1.Data;

    if not Data then
        local Attribute = workspace:GetAttribute("OceanMask");

        if type(Attribute) ~= "string" then
            return nil;
        end;

        local v4, v5 = Attribute:match("^([^;]*);(.*)$");

        if not v4 then
            return nil;
        end;

        local string_split_ret = string.split(v4, ",");
        Data = {
            M = tonumber(string_split_ret[1]),
            Step = tonumber(string_split_ret[2]),
            Res = tonumber(string_split_ret[3]),
            OX = tonumber(string_split_ret[4]),
            OZ = tonumber(string_split_ret[5]),
            Rows = string.split(v5, "/"),
            Parsed = {}
        };

        if not (Data.M and (Data.Step and (Data.Res and (Data.OX and Data.OZ)))) then
            return nil;
        end;

        u1.Data = Data;
    end;

    local v6 = math.floor((p2 - Data.OX) / Data.Res + 0.5) // Data.Step;
    local v7 = math.floor((p3 - Data.OZ) / Data.Res + 0.5) // Data.Step;

    if v6 < 0 or (v7 < 0 or (Data.M <= v6 or Data.M <= v7)) then
        return true;
    end;

    local v8 = Data.Parsed[v7];

    if not v8 then
        v8 = string.split(Data.Rows[v7 + 1] or "", ",");

        for i, v in v8 do
            v8[i] = tonumber(v) or 0;
        end;

        Data.Parsed[v7] = v8;
    end;

    local v9 = 0;
    local v10 = true;

    for _, v in v8 do
        v9 = v9 + v;

        if v6 < v9 then
            return v10;
        end;

        v10 = not v10;
    end;

    return true;
end;

local GamepadIconModule = require(Modules:WaitForChild("GamepadIconModule"));
local Items = require(Modules:WaitForChild("Items"));
local NumberUtil = require(Modules:WaitForChild("NumberUtil"));
local RaycastUtil = require(Modules:WaitForChild("RaycastUtil"));
local TweenUtil = require(Modules:WaitForChild("TweenUtil"));
local BenchInfo = require(Modules:WaitForChild("BenchInfo"));
local ButtonClass = require(Modules:WaitForChild("ButtonClass"));
local VFXModule = require(Modules:WaitForChild("VFXModule"));
local SettingsModule = require(Modules:WaitForChild("SettingsModule"));
local AssetContainer = require(Modules:WaitForChild("AssetContainer"));
local ActiveBenchModule = require(Modules:WaitForChild("ActiveBenchModule"));
local MobileModule = require(Modules:WaitForChild("MobileModule"));
local u11 = AssetContainer();
local LocalPlayer = Players.LocalPlayer;
local script_Parent = script.Parent;
local PlayerGui = LocalPlayer:WaitForChild("PlayerGui");
local Humanoid = script_Parent:WaitForChild("Humanoid");
local HumanoidRootPart = script_Parent:WaitForChild("HumanoidRootPart");
LocalPlayer:GetMouse();
local workspace_CurrentCamera = workspace.CurrentCamera;
local InventoryController = script_Parent:WaitForChild("InventoryController");
local EquipController = script_Parent:WaitForChild("EquipController");
local WheelController = script_Parent:WaitForChild("WheelController");
local CameraController = script_Parent:WaitForChild("CameraController");
local TeamNavigationController = script_Parent:WaitForChild("TeamNavigationController");
local WaterController = script_Parent:WaitForChild("WaterController");
local ClanLeaderboardController = script_Parent:WaitForChild("ClanLeaderboardController");
local ElectricityController = script_Parent:WaitForChild("ElectricityController");
local PreferredInputController = LocalPlayer:WaitForChild("PlayerScripts"):WaitForChild("PreferredInputController");
local GetSelected = script:WaitForChild("GetSelected");
local Update = ClanLeaderboardController:WaitForChild("Update");
local FetchTeam = TeamNavigationController:WaitForChild("FetchTeam");
local OpenBench = ElectricityController:WaitForChild("OpenBench");
local Main = PlayerGui:WaitForChild("Main");
local Hover = Main:WaitForChild("Hover");
local Codelock = Main:WaitForChild("Codelock");
local Controls = Codelock:WaitForChild("Controls");
local Info = VFX_STORAGE:WaitForChild("Info");
local Interaction = Main:WaitForChild("GamepadControls"):WaitForChild("Interaction");
local RenameBed = Main:WaitForChild("RenameBed");
local TextBox = RenameBed:WaitForChild("TextBox");
local GiveBed = Main:WaitForChild("GiveBed");
local TextBox2 = GiveBed:WaitForChild("TextBox");
local FoundUser = GiveBed:WaitForChild("FoundUser");

local function _(p12: boolean) -- Line: 143
    -- upvalues: GiveBed (copy)
    local Give = GiveBed.Give;
    Give.AutoButtonColor = p12;
    Give.TextTransparency = p12 and 0 or 0.6;
    Give.BackgroundTransparency = p12 and 0.25 or 0.6;
end;

local EditSign = Main:WaitForChild("EditSign");
local NPCDialogue = Main:WaitForChild("NPCDialogue");
local v13 = {};

for i, v in pairs(BenchInfo) do
    if type(v) == "table" and v.Type == "NPC" then
        table.insert(v13, i);
    end;
end;

local UDim2_new_ret = UDim2.new(0.5, 0, 0.84, 0);
local UDim2_new_ret2 = UDim2.new(0.5, 0, 0.9, 0);
local u14 = {
    Token = 0,
    COLOR_YES = Color3.fromRGB(123, 255, 0),
    COLOR_NO = Color3.fromRGB(255, 55, 55)
};
local CFrame_new_ret = CFrame.new(5.5, 1.1, -7.5);
local PowerThroughput = Main:WaitForChild("WireCutterInfo"):WaitForChild("PowerThroughput");
local u15 = nil;
local u16 = nil;
local v17 = nil;
local u18 = nil;
local u19 = nil;
local u20 = tick();
local u21 = false;
local v22 = {};
local u23 = "";
local u24 = {
    One = "1",
    Two = "2",
    Three = "3",
    Four = "4",
    Five = "5",
    Six = "6",
    Seven = "7",
    Eight = "8",
    Nine = "9",
    Zero = "0"
};
local u25 = "";
local u26 = 0;
local u27 = 0;
local u28 = nil;
local u29 = nil;
local u30 = {
    ENGINE_PAD = 0.5,
    FUEL_HEIGHT = 0.75,
    SEAT_AIM = 1.75,
    SEAT_BEYOND = 2.5,
    SEAT_RANGE = 7,
    HELI_SEAT_SPAN = 4.5,
    HELI_SEAT_LIFT = 1,
    HINT_FRESH = 0.03333333333333333,
    VEHICLES = {
        ["Wooden Boat"] = {
            frame = "BoatMain",
            toggle = true,
            box = {
                lo = Vector3.new(-1.53, -1.93, 7.98),
                hi = Vector3.new(1.53, 4.41, 12.84),
                prompt = Vector3.new(0, 2.57, 10.16),
                pad = 0
            },
            seatAim = {
                VehicleSeat = Vector3.new(0, 0, -0.64)
            }
        },
        ["Military Boat"] = {
            frame = "BoatMain",
            toggle = true,
            box = {
                lo = Vector3.new(-1.35, 0.4, -0.2),
                hi = Vector3.new(1.35, 3.6, 2.8),
                prompt = Vector3.new(0, 2.8, 2.75),
                pad = 0.25
            }
        },
        ["Salvaged Flycopter"] = {
            frame = "Main",
            anchor = "FuelTank",
            parts = {
                FuelTank = true,
                EngineGear = true,
                EngineConveyor = true,
                FanFrame = true,
                EngineLeftFan = true,
                EngineRightFan = true
            }
        },
        ["AH-6 LittleBird"] = {
            frame = "Main",
            anchor = "FuelTank",
            parts = {
                FuelTank = true,
                AmmoBox = true,
                RocketPodLeft = true,
                RocketPodRight = true
            },
            sections = {
                FuelTank = "OPEN FUEL",
                AmmoBox = "LOAD AMMO",
                RocketPodLeft = "LOAD ROCKETS",
                RocketPodRight = "LOAD ROCKETS"
            }
        },
        ["MH-6 LittleBird"] = {
            frame = "Main",
            anchor = "FuelTank",
            parts = {
                FuelTank = true
            },
            sections = {
                FuelTank = "OPEN FUEL"
            }
        }
    },
    engines = setmetatable({}, {
        __mode = "k"
    }),
    aimParams = RaycastParams.new(),
    cache = {
        boat = nil,
        part = nil,
        pos = nil,
        cam = nil,
        t = (-1 / 0),
        a = nil,
        b = nil,
        c = nil
    }
};
u30.aimParams.FilterType = Enum.RaycastFilterType.Exclude;

function u30.OnEngine(p31: userdata, p32: any, p33: vector) -- Line: 262
    -- upvalues: u30 (copy)
    local v34 = u30.engines[p31];
    local v35 = p31:FindFirstChild(p32.frame);

    if not (v35 and v35:IsA("BasePart")) then
        return nil;
    end;

    if p32.box then
        if not (v34 and (v34.hull == v35 and v34.anchor.Parent == v35)) then
            local Attachment = Instance.new("Attachment");
            Attachment.Name = "BoatPromptAnchor";
            Attachment.Position = p32.box.prompt;
            Attachment.Parent = v35;
            v34 = {
                hull = v35,
                parts = {},
                anchor = Attachment
            };
            u30.engines[p31] = v34;
        end;

        local v36 = v35.CFrame:PointToObjectSpace(p33);
        local v37 = p32.box.lo - Vector3.new(1, 1, 1) * p32.box.pad;
        local v38 = p32.box.hi + Vector3.new(1, 1, 1) * p32.box.pad;

        if v36.X >= v37.X and (v36.X <= v38.X and (v36.Y >= v37.Y and (v36.Y <= v38.Y and (v36.Z >= v37.Z and v36.Z <= v38.Z)))) then
            return v34.anchor;
        end;

        return nil;
    end;

    if not (v34 and (v34.hull == v35 and v34.anchor.Parent == v35)) then
        local v39 = {};

        for _, descendant in p31:GetDescendants() do
            if descendant:IsA("BasePart") then
                local v40;

                if p32.parts then
                    v40 = p32.parts[descendant.Name] == true;
                elseif descendant.Name:sub(1, 6) == "Engine" then
                    v40 = descendant.Transparency < 1;
                else
                    v40 = false;
                end;

                if v40 then
                    table.insert(v39, descendant);
                end;
            end;
        end;

        if #v39 == 0 then
            return nil;
        end;

        local Attachment = Instance.new("Attachment");
        Attachment.Name = "BoatPromptAnchor";
        Attachment.Parent = v35;
        v34 = {
            hull = v35,
            parts = v39,
            anchor = Attachment
        };

        for _, v in v39 do
            if v.Name == p32.anchor then
                v34.anchorPart = v;
                break;
            end;
        end;

        u30.engines[p31] = v34;
    end;

    local CFrame2 = v35.CFrame;
    local ENGINE_PAD = u30.ENGINE_PAD;

    if not p32.parts then
        local v41 = Vector3.new(inf, inf, inf);
        local v42 = Vector3.new(-inf, -inf, -inf);

        for _, v in v34.parts do
            if v.Parent then
                local v43 = CFrame2:ToObjectSpace(v.CFrame);
                local v44 = v.Size / 2;

                for _, v2 in { -1, 1 } do
                    local v45 = v2;

                    for _, v3 in { -1, 1 } do
                        local v46 = v3;

                        for _, v4 in { -1, 1 } do
                            local v47 = v43 * Vector3.new(v44.X * v45, v44.Y * v46, v44.Z * v4);
                            v41 = v41:Min(v47);
                            v42 = v42:Max(v47);
                        end;
                    end;
                end;
            end;
        end;

        if v41.X > v42.X then
            return nil;
        end;

        local v48 = CFrame2:PointToObjectSpace(p33);
        local v49 = v41 - Vector3.new(1, 1, 1) * ENGINE_PAD;
        local v50 = v42 + Vector3.new(1, 1, 1) * ENGINE_PAD;

        if v48.X < v49.X or (v48.X > v50.X or (v48.Y < v49.Y or (v48.Y > v50.Y or (v48.Z < v49.Z or v48.Z > v50.Z)))) then
            return nil;
        end;

        local v51 = (v41 + v42) / 2;
        v34.anchor.Position = Vector3.new(v51.X, v41.Y + (v42.Y - v41.Y) * u30.FUEL_HEIGHT, v51.Z);

        return v34.anchor;
    end;

    local v52 = false;

    for _, v in v34.parts do
        if v.Parent then
            local v53 = v.CFrame:PointToObjectSpace(p33);
            local v54 = v.Size / 2 + Vector3.new(1, 1, 1) * ENGINE_PAD;

            if math.abs(v53.X) <= v54.X and (math.abs(v53.Y) <= v54.Y and math.abs(v53.Z) <= v54.Z) then
                v52 = v;
                break;
            end;
        end;
    end;

    if not v52 then
        return nil;
    end;

    if p32.sections then
        v34.anchor.Position = CFrame2:PointToObjectSpace(v52.Position);

        return v34.anchor, v52;
    end;

    local anchorPart = v34.anchorPart;

    if not (anchorPart and anchorPart.Parent) then
        v34.anchor.Position = CFrame2:PointToObjectSpace(v34.parts[1].Position);

        return v34.anchor;
    end;

    local v55 = CFrame2:ToObjectSpace(anchorPart.CFrame);
    local v56 = anchorPart.Size / 2;
    local Position = v55.Position;
    local Position2 = v55.Position;

    for _, v in { -1, 1 } do
        local v57 = v;

        for _, v2 in { -1, 1 } do
            local v58 = v2;

            for _, v3 in { -1, 1 } do
                local v59 = v55 * Vector3.new(v56.X * v57, v56.Y * v58, v56.Z * v3);
                Position = Position:Min(v59);
                Position2 = Position2:Max(v59);
            end;
        end;
    end;

    local v60 = (Position + Position2) / 2;
    local v61;

    if v60.X >= 0 then
        v61 = Position2.X;
    else
        v61 = Position.X;
    end;

    v34.anchor.Position = Vector3.new(v61, v60.Y - 0.14, Position.Z + (Position2.Z - Position.Z) * 0.25);

    return v34.anchor;
end;

function u30.Compute(p62: userdata?) -- Line: 368
    -- upvalues: u30 (copy), u29 (ref), u28 (ref), workspace_CurrentCamera (copy), script_Parent (copy), WaterController (copy)
    local v63;

    if p62 then
        v63 = u30.VEHICLES[p62.Name];
    else
        v63 = p62;
    end;

    if not (p62 and (v63 and (u29 and (u28 and u29:IsDescendantOf(p62))))) then
        if p62 and (v63 and p62:GetAttribute("Helicopter") == true) then
            return "Hull", "", nil;
        end;

        return nil, nil, nil;
    end;

    local CFrame2 = workspace_CurrentCamera.CFrame;
    local Position = CFrame2.Position;
    local LookVector = CFrame2.LookVector;
    local v64 = u28;

    if u29.Name == "FakeHull" then
        u30.aimParams.FilterDescendantsInstances = { script_Parent, VFX_PARTS, u29 };
        local v65 = workspace:Raycast(Position, LookVector * 30, u30.aimParams);

        if not (v65 and v65.Instance:IsDescendantOf(p62)) then
            return nil, nil, nil;
        end;

        v64 = v65.Position;
    end;

    local v66, v67 = u30.OnEngine(p62, v63, v64);

    if v66 then
        if v63.sections and v67 then
            if p62:GetAttribute("Helicopter") == true and p62:GetAttribute("EngineRunning") == true then
                return nil, nil, nil;
            end;

            return "Open:" .. v67.Name, v63.sections[v67.Name] or "OPEN", v66;
        end;

        if v63.toggle then
            local VehicleSeat = p62:FindFirstChild("VehicleSeat");
            local v68 = VehicleSeat and VehicleSeat:IsA("VehicleSeat") and VehicleSeat.Occupant;
            local v69 = not v68 or v68.Parent == script_Parent;

            if p62:GetAttribute("HasFuel") == true and v69 then
                if p62:GetAttribute("EngineOn") == true then
                    return "Engine:Stop", "TURN OFF", v66;
                end;

                return "Engine:Start", "TURN ON", v66;
            end;
        end;

        return "Engine", "OPEN FUEL", v66;
    end;

    if v63.frame == "BoatMain" and WaterController:GetAttribute("IsSwim") then
        local PrimaryPart = script_Parent.PrimaryPart;
        local v70 = nil;
        local v71 = nil;

        for _, child in p62:GetChildren() do
            if (child:IsA("Seat") or child:IsA("VehicleSeat")) and not child.Occupant then
                local v72 = not PrimaryPart and 0 or (child.Position - PrimaryPart.Position).Magnitude;

                if not v70 or v72 < v70 then
                    v71 = child;
                    v70 = v72;
                end;
            end;
        end;

        if v71 then
            return "Seat:" .. v71.Name, "SIT", v71;
        end;

        return "Hull", "", nil;
    end;

    local Magnitude = (v64 - Position).Magnitude;
    local SEAT_AIM = u30.SEAT_AIM;
    local v73 = p62:FindFirstChild(v63.frame);
    local v74 = nil;
    local v75 = false;

    for _, child in p62:GetChildren() do
        if child:IsA("Seat") or child:IsA("VehicleSeat") then
            if child.Occupant then
                v75 = true;
            else
                local v76 = v63.seatAim and v63.seatAim[child.Name];
                local Colliders = p62:FindFirstChild("Colliders");
                local v77;

                if p62:GetAttribute("Helicopter") == true and (Colliders ~= nil and (Colliders:FindFirstChild("Cabin") ~= nil and (v73 and (v73:IsA("BasePart") and v73)))) then
                    v77 = v73;
                else
                    v77 = nil;
                end;

                local v78;

                if v77 then
                    v78 = child.Position + child.CFrame.UpVector * u30.HELI_SEAT_LIFT;
                else
                    v78 = child.Position;
                end;

                local v79 = v78 - Position;

                if v76 and (v73 and v73:IsA("BasePart")) then
                    v79 = v79 + v73.CFrame:VectorToWorldSpace(v76);
                end;

                if v79.Magnitude <= u30.SEAT_RANGE then
                    local v80 = v79:Dot(LookVector);

                    if v80 > 0 then
                        local v81;

                        if v77 then
                            local v82 = v77.CFrame:PointToObjectSpace(Position);
                            local v83 = v77.CFrame:PointToObjectSpace(child.Position);

                            if (math.abs(v83.X) <= 0.75 or v82.X * v83.X > 0 and math.abs(v82.X) >= math.abs(v83.X) - 0.5) and math.abs(v82.Z - v83.Z) <= u30.HELI_SEAT_SPAN then
                                local Vector3_new_ret = Vector3.new(LookVector.X, 0, LookVector.Z);

                                if Vector3_new_ret.Magnitude <= 0.05 or Position.Y + LookVector.Y * (Vector3.new(v79.X, 0, v79.Z):Dot(Vector3_new_ret.Unit) / Vector3_new_ret.Magnitude) >= child.Position.Y - 0.5 then
                                    v81 = (v79 - LookVector * v80).Magnitude;

                                    if v81 < SEAT_AIM then
                                        v74 = child;
                                        SEAT_AIM = v81;
                                    end;
                                end;
                            end;
                        elseif Magnitude + u30.SEAT_BEYOND >= v80 then
                            v81 = (v79 - LookVector * v80).Magnitude;

                            if v81 < SEAT_AIM then
                                v74 = child;
                                SEAT_AIM = v81;
                            end;
                        end;
                    end;
                end;
            end;
        end;
    end;

    if v74 then
        return "Seat:" .. v74.Name, "SIT", v74;
    end;

    if v75 or p62:GetAttribute("EngineOn") == true then
        return "Hull", "", nil;
    end;

    return "Hull", "PUSH", nil;
end;

local function u88(p84: userdata?) -- Line: 481
    -- upvalues: u30 (copy), workspace_CurrentCamera (copy), u29 (ref), u28 (ref)
    local cache = u30.cache;
    local CFrame2 = workspace_CurrentCamera.CFrame;
    local os_clock_ret = os.clock();

    if cache.boat ~= p84 or (cache.part ~= u29 or (cache.pos ~= u28 or (cache.cam ~= CFrame2 or os_clock_ret - cache.t > u30.HINT_FRESH))) then
        cache.boat = p84;
        cache.part = u29;
        cache.pos = u28;
        cache.cam = CFrame2;
        cache.t = os_clock_ret;
        local v85, v86, v87 = u30.Compute(p84);
        cache.a = v85;
        cache.b = v86;
        cache.c = v87;
    end;

    return cache.a, cache.b, cache.c;
end;

local u89 = nil;
local u90 = 1;
local u91 = 1;
local u92 = false;
local u93 = 0;
local u94 = { { "1", "2", "3" }, { "4", "5", "6" }, { "7", "8", "9" }, { "Last", "0", "Clear" } };
local u95 = nil;
local u96 = nil;
local u97 = {};
local u98 = 0;
local u99 = 0;
local u100 = 0;
local u101 = 0;
local u102 = 0;
local u103 = 0;
local u104 = nil;
local u105 = nil;
local u106 = false;

local function _(p107) -- Line: 518
    -- upvalues: InventoryController (copy), EquipController (copy)
    local v108 = InventoryController.Fetch:Invoke("Toolbar");

    if v108 then
        local v109 = v108[p107 or EquipController:GetAttribute("Equipped")];

        if v109 == nil then
            v109 = false;
        elseif v109 == 0 then
            v109 = false;
        end;

        return v109;
    end;
end;

local u110 = nil;

local function UpdateCodelockHighlight() -- Line: 529
    -- upvalues: u95 (ref), u94 (copy), u90 (ref), u91 (ref), Controls (copy), GamepadIconModule (copy)
    if not u95 then
        return;
    end;

    local v111 = u94[u90] and u94[u90][u91];

    if not v111 then
        return;
    end;

    local v112 = Controls.Keys:FindFirstChild(v111);

    if v112 then
        u95.Parent = v112;
        u95.Visible = true;
        u95.ImageLabel.Image = GamepadIconModule.GetIcon("ButtonA");
    end;
end;

local function ClearCodelockHighlight() -- Line: 541
    -- upvalues: u95 (ref)
    if u95 then
        u95.Visible = false;
    end;
end;

local function u114() -- Line: 547
    -- upvalues: u23 (ref), Controls (copy), ReplicatedStorage (copy), u110 (ref)
    local v113 = u23:len();
    local string_rep_ret = string.rep("* ", (math.min(v113, 5)));
    Controls.Display.Code.Text = string_rep_ret:sub(1, string_rep_ret:len() - 1);

    if v113 >= 5 then
        ReplicatedStorage:SetAttribute("LastCode", u23:sub(1, 5));
        task.delay(0.1, u110, false);
    end;
end;

u110 = function(p115) -- Line: 557
    -- upvalues: u23 (ref), u114 (ref), u90 (ref), u91 (ref), u92 (ref), u95 (ref), Controls (copy), GamepadIconModule (copy), Codelock (copy), PreferredInputController (copy), u94 (copy), UserInputService (copy), u89 (ref)
    if p115 then
        u23 = "";
        u114();
        u90 = 1;
        u91 = 1;
        u92 = false;

        if not u95 then
            local v116 = Controls.Keys:FindFirstChild("0") and Controls.Keys["0"]:FindFirstChild("GamepadSelected");
            u95 = v116;

            if u95 then
                GamepadIconModule.Register(u95.ImageLabel, "ButtonA");
            end;

            GamepadIconModule.Register(Codelock.GamepadControls.CloseButton, "ButtonB");
        end;

        local v117 = PreferredInputController and PreferredInputController:GetAttribute("PreferredInput") == "Gamepad";

        if v117 and u95 then
            local v118 = u94[u90] and u94[u90][u91];
            local v119 = v118 and Controls.Keys:FindFirstChild(v118);

            if v119 then
                u95.Parent = v119;
                u95.Visible = true;
                u95.ImageLabel.Image = GamepadIconModule.GetIcon("ButtonA");
            end;
        end;

        Codelock.GamepadControls.Visible = v117;
    else
        if u95 then
            u95.Visible = false;
        end;

        Codelock.GamepadControls.Visible = false;
    end;

    UserInputService.MouseBehavior = Enum.MouseBehavior[p115 and "Default" or "LockCenter"];
    UserInputService.MouseIconEnabled = p115;
    Codelock.Visible = p115;

    if u89 then
        task.cancel(u89);
    end;
end;

local function u121(p120) -- Line: 588
    -- upvalues: u89 (ref), u23 (ref), ReplicatedStorage (copy), u114 (ref)
    if p120 == "Clear" then
        if u89 then
            task.cancel(u89);
        end;

        u23 = "";
    elseif p120 == "Last" then
        local Attribute = ReplicatedStorage:GetAttribute("LastCode");

        if Attribute then
            if u89 then
                task.cancel(u89);
            end;

            u23 = "";
            u89 = task.spawn(function() -- Line: 601
                -- upvalues: u23 (ref), Attribute (copy), u114 (ref), u89 (ref)
                for i = 1, 5 do
                    u23 = Attribute:sub(1, i);
                    u114();
                    task.wait(0.4);
                    local _ = i;
                end;

                u89 = nil;
            end);
        end;
    else
        if u89 then
            task.cancel(u89);
        end;

        if u23:len() < 5 then
            u23 = u23 .. p120;
        end;
    end;

    u114();
end;

local function u125() -- Line: 624
    -- upvalues: ReplicatedStorage (copy), MarketplaceService (copy), LocalPlayer (copy), EditSign (copy)
    local Attribute = ReplicatedStorage:GetAttribute("LabelsOwned");
    local v122 = false;
    local v123;

    if Attribute and os.time() - Attribute < 30 then
        v123 = true;
    else
        local v124;
        v124, v123 = pcall(function() -- Line: 631
            -- upvalues: MarketplaceService (ref), LocalPlayer (ref)
            return MarketplaceService:UserOwnsGamePassAsync(LocalPlayer.UserId, 667425168);
        end);

        if not v124 then
            v123 = v122;
        end;
    end;

    EditSign.Locked.Visible = not v123;
    EditSign.Unlocked.Visible = v123;
    EditSign.ConfirmImage.Visible = v123;
end;

local function u162(p126) -- Line: 643
    -- upvalues: Codelock (copy), u15 (ref), InventoryController (copy), u104 (ref), u27 (ref), u11 (copy), u28 (ref), BenchInfo (copy), u102 (ref), Update (copy), u21 (ref), u100 (ref), u16 (ref), EquipController (copy), Items (copy), script_Parent (copy), RunService (copy), Humanoid (copy), NumberUtil (copy), Hover (copy), TweenUtil (copy), VFXModule (copy), u88 (copy), RaycastUtil (copy), ActiveBenchModule (copy), WheelController (copy), u110 (ref), u23 (ref), u18 (ref), RenameBed (copy), u25 (ref), TextBox (copy), UserInputService (copy), FoundUser (copy), GiveBed (copy), TextBox2 (copy), u96 (ref), EditSign (copy), u125 (copy), Players (copy), u99 (ref), u19 (ref), u20 (ref), u98 (ref)
    if Codelock.Visible or not (u15 and (u15.Parent and not (InventoryController:GetAttribute("Open") or script:GetAttribute("Dialog") and u104 == u15))) then
        return;
    end;

    local v127;

    if u15.Name == "DigPile" then
        v127 = u15.Parent == Vegetation;
    else
        v127 = false;
    end;

    if u15:IsA("Terrain") then
        if tick() - u27 < 2 then
            return;
        end;

        u27 = tick();
        u11("Fire", "\169t\209\195\160\'\247v\207\134 9\138\1\26\129\153;\239\157", "\192\223$\250\184\1\20\\\167\148[y\253\180\1?B\144\3N", u15, u28);

        return;
    end;

    if v127 or u15:IsDescendantOf(Bases) then
        local v128 = BenchInfo[u15.Name];

        if v128 and (v128.Type == "ClanTable" and os.clock() - u102 >= 6) then
            u102 = os.clock();
            Update:Fire(u15);
        end;

        if u21 or not (v128 or v127) then
            return;
        end;

        local v129 = tick();

        if v129 - u100 < 0.125 then
            return;
        end;

        u100 = v129;
        local u130 = v127 and 10 or (v128.InteractDistance or script:GetAttribute("DefaultDistance"));
        u21 = true;
        local u131 = u15;
        u16 = u131;
        local v132;

        if v127 then
            v132 = u11("Fire", "\169t\209\195\160\'\247v\207\134 9\138\1\26\129\153;\239\157", "\24L\215\238\201\166\148b\226\167M\16\22\174[k\153\230\205\1", "Start", u131);

            if not v132 then
                u21 = false;
                u16 = nil;

                return;
            end;
        else
            v132 = nil;
        end;

        local v133 = 0;
        local v134 = true;
        local v135 = nil;
        local v136 = InventoryController.Fetch:Invoke("Toolbar");
        local v137;

        if v136 then
            v137 = v136[EquipController:GetAttribute("Equipped")];

            if v137 == nil then
                v137 = false;
            elseif v137 == 0 then
                v137 = false;
            end;
        else
            v137 = nil;
        end;

        local v138 = false;

        if v137 and v137 ~= 0 then
            local v139 = Items[v137.ID];

            if v139 and (v139.MaxDurability == nil or v137.Durability and v137.Durability > 0) then
                local Name = v139.Name;

                if Name == "Steel Shovel" or Name == "Salvaged Shovel" then
                    v138 = script_Parent:FindFirstChild(Name);
                end;
            end;
        end;

        local v140 = nil;
        local v141 = 0;

        while v133 < (v132 or 0.4) do
            local v142 = RunService.Heartbeat:Wait();
            local v143 = u21 and (script_Parent and script_Parent.Parent and (script_Parent.PrimaryPart and Humanoid));

            if v143 then
                if Humanoid.Health > 0 then
                    v143 = u131 and (u131.Parent and u131.PrimaryPart) and (v138 and v138.Parent or v138 == false);
                else
                    v143 = false;
                end;
            end;

            v140 = not v143;

            if v140 then
                break;
            end;

            local PrimaryPart = script_Parent.PrimaryPart;
            local PrimaryPart2 = u131.PrimaryPart;

            if InventoryController:GetAttribute("Open") or not NumberUtil:IsWithin(PrimaryPart.Position, PrimaryPart2.Position, u130) then
                v133 = 0;

                if v127 then
                    break;
                end;
            else
                v133 = v133 + v142;
            end;

            if v127 then
                if v134 then
                    Hover.Bar.Fill.Size = UDim2.new(0, 0, 1, 0);
                    TweenUtil:Tween(Hover.Bar.Fill, "Size", UDim2.new(1, 0, 1, 0), v132, "Sine", "In");
                    local Pivot = u131:GetPivot();
                    script.Value.Value = Pivot;
                    v135 = TweenUtil:Tween(script.Value, "Value", Pivot * CFrame.new(0, -0.75, 0), v132, "Quart", "In");
                    Hover.Bar.Visible = true;
                    PrimaryPart2.Smoke.Enabled = true;
                    script:SetAttribute("Digging", true);
                elseif v135 then
                    local Value = script.Value.Value;
                    u131:PivotTo(Value * CFrame.new(math.random(-10, 10) / 7 * v142, 0, math.random(-10, 10) / 7 * v142));

                    if v141 <= v133 then
                        v141 = v141 + 0.25;
                        task.defer(VFXModule.CreateGibs, VFXModule, "DigGibs", Value * CFrame.Angles(1.5707963267948966, 0, 0), 3, 3, 0.25, 60, 60, 60, 20, 25, true);
                    end;
                end;
            end;

            v134 = false;
        end;

        if v127 then
            u21 = false;
            u16 = nil;
            Hover.Bar.Visible = false;
            script:SetAttribute("Digging", false);

            if u131.Parent then
                u131.Dirt.Smoke.Enabled = false;

                if v135 then
                    v135:Cancel();
                end;

                if v140 or v133 == 0 then
                    u11("Fire", "\169t\209\195\160\'\247v\207\134 9\138\1\26\129\153;\239\157", "\24L\215\238\201\166\148b\226\167M\16\22\174[k\153\230\205\1", "Cancel", u131);
                end;
            end;

            return;
        end;

        local v144;

        if v133 < 0.4 then
            v144 = u88(u131);
        else
            v144 = nil;
        end;

        local v145 = u11("Fire", "\169t\209\195\160\'\247v\207\134 9\138\1\26\129\153;\239\157", "@\157\25\128\144\149\226\26\155\n\20\1\14\211\211\167\17\242\180\149", u131, v133 >= 0.4 and 0 or 1, v144);

        if v133 < 0.4 and script:GetAttribute("InteractAction") == "PICK UP" then
            script:SetAttribute("PickupAnim", os.clock());
        end;

        local v146 = v145 == "Rename Bed";
        local v147 = v145 == "Give To Friend";
        local v148 = v145 == "Edit Sign";
        local DemolishTimerMult = v128.DemolishTimerMult;

        if DemolishTimerMult and (u15 and (u15.PrimaryPart and v133 >= 0.4)) then
            local Value = Values.ServerTick.Value;
            local BaseCabinetUnder = RaycastUtil:GetBaseCabinetUnder(u15.PrimaryPart.Position);

            if not (BaseCabinetUnder and BaseCabinetUnder:GetAttribute("Monument")) then
                local ClientInfo = ActiveBenchModule.GetClientInfo(BaseCabinetUnder);

                if not ClientInfo or ClientInfo.Access ~= false then
                    v145 = v145 or {};
                    local v149;

                    if Value - (u15:GetAttribute("Placed") or Value - 0.01) < Values.DemolishTimer.Value * DemolishTimerMult then
                        v149 = Values.SimpleDemolish.Value;

                        if not v149 then
                            if ClientInfo == nil then
                                v149 = false;
                            else
                                v149 = ClientInfo.Access;
                            end;
                        end;
                    else
                        v149 = false;
                    end;

                    local v150 = v149 and true or false;

                    if v149 then
                        for _, v in v145 do
                            if type(v) == "table" and v.SelectFirst then
                                v150 = false;
                                break;
                            end;
                        end;
                    end;

                    table.insert(v145, {
                        Image = "rbxassetid://13002666332",
                        Name = "Demolish",
                        Description = "Get rid of selected deployable.",
                        Selectable = v149,
                        SelectFirst = v150
                    });
                end;
            end;
        end;

        if type(v145) == "table" then
            task.defer(function() -- Line: 801
                -- upvalues: u21 (ref), Codelock (ref), u131 (copy), script_Parent (ref), Humanoid (ref), NumberUtil (ref), u130 (copy), WheelController (ref), u16 (ref), u110 (ref)
                while u21 or Codelock.Visible do
                    if not (u131 and (u131.Parent and (script_Parent and (script_Parent.Parent and (script_Parent.PrimaryPart and (Humanoid and (Humanoid.Health > 0 and NumberUtil:IsWithin(script_Parent.PrimaryPart.Position, u131.PrimaryPart.Position, u130)))))))) then
                        WheelController.Close:Invoke("Bench");
                        u16 = nil;
                        break;
                    end;

                    task.wait();
                end;

                u110(false);
            end);
            local u151 = WheelController.Open:Invoke(v145, "Bench", true);
            local u152 = v145[u151];

            if u152 and u152.Name == "Rename Bed" then
                v146 = true;
                u21 = false;
                u16 = nil;
            elseif u152 and u152.Name == "Give To Friend" then
                v147 = true;
                u21 = false;
                u16 = nil;
            elseif u152 and u152.Name == "Edit Sign" then
                v148 = true;
                u21 = false;
                u16 = nil;
            elseif u152 and u152.Name == "Demolish" then
                u21 = false;
                u16 = nil;
                u11("Fire", "\190\1\170\166\166\2\128\169mg\208o*5\192a\199\19w\135", "\146\226a\244\7\195\236\195\139\142gE\175\196\249\152\1m\tg", u131, 6);
            else
                task.defer(function() -- Line: 838
                    -- upvalues: u152 (copy), u131 (copy), u110 (ref), Codelock (ref), u21 (ref), u16 (ref), u151 (copy), u23 (ref), u11 (ref)
                    local v153;

                    if u152 and u152.Name:find("Combination") then
                        if not (u131 and u131.Parent) then
                            return;
                        end;

                        u110(true);
                        v153 = true;

                        while Codelock.Visible do
                            task.wait();
                        end;
                    else
                        v153 = false;
                    end;

                    local v154 = u21;
                    u21 = false;
                    u16 = nil;

                    if not (u151 and (u131 and u131.Parent)) then
                        return;
                    end;

                    if v153 and u23:len() == 5 then
                        u11("Fire", "\169t\209\195\160\'\247v\207\134 9\138\1\26\129\153;\239\157", "@\157\25\128\144\149\226\26\155\n\20\1\14\211\211\167\17\242\180\149", u131, u151, u23);

                        return;
                    end;

                    if v154 then
                        u11("Fire", "\169t\209\195\160\'\247v\207\134 9\138\1\26\129\153;\239\157", "@\157\25\128\144\149\226\26\155\n\20\1\14\211\211\167\17\242\180\149", u131, u151);

                        if u152 and u152.Name == "Pick Up" then
                            script:SetAttribute("PickupAnim", os.clock());
                        end;
                    end;
                end);
            end;
        else
            u21 = false;
            u16 = nil;
        end;

        if v146 then
            u18 = u131;
            RenameBed.Rename.Visible = false;
            u25 = u131:GetAttribute("BedName") or "";
            TextBox.Text = u25;
            RenameBed.Visible = true;

            while UserInputService:IsKeyDown(p126) and RenameBed.Visible do
                task.wait();
            end;

            UserInputService.MouseBehavior = Enum.MouseBehavior.Default;
            UserInputService.MouseIconEnabled = true;
            TextBox:CaptureFocus();

            return;
        end;

        if v147 then
            u18 = u131;
            FoundUser.Visible = false;
            local Give = GiveBed.Give;
            Give.AutoButtonColor = false;
            Give.TextTransparency = 0.6;
            Give.BackgroundTransparency = 0.6;
            GiveBed.TextBox.Text = "";
            GiveBed.Visible = true;

            while UserInputService:IsKeyDown(p126) and GiveBed.Visible do
                task.wait();
            end;

            UserInputService.MouseBehavior = Enum.MouseBehavior.Default;
            UserInputService.MouseIconEnabled = true;
            TextBox2:CaptureFocus();

            return;
        end;

        if v148 then
            local GuiReference = u131:FindFirstChild("GuiReference");
            local v155;

            if GuiReference == nil then
                v155 = false;
            else
                v155 = GuiReference.Value;
            end;

            u96 = u131:GetAttribute("MaxCharacters");

            if typeof(v155) == "Instance" and (v155.Parent and u96) then
                u18 = u131;

                if v155.TextLabel.Visible then
                    EditSign.TextBox.Text = v155.TextLabel.Text;
                    EditSign.Unlocked.Selected.Image = "";
                    EditSign.Unlocked.TextBox.Text = "";
                else
                    EditSign.TextBox.Text = "";
                    local v156 = v155.ImageLabel.Image:gsub("%D", "");
                    local v157 = tonumber(v156);
                    EditSign.Unlocked.Selected.Image = v157 and ("rbxassetid://" .. v157 or "") or "";
                    EditSign.Unlocked.TextBox.Text = v157 and tostring(v157) or "";
                end;

                u125();
                EditSign.Visible = true;

                while UserInputService:IsKeyDown(p126) and EditSign.Visible do
                    task.wait();
                end;

                UserInputService.MouseBehavior = Enum.MouseBehavior.Default;
                UserInputService.MouseIconEnabled = true;
            end;
        end;
    else
        if Players:FindFirstChild(u15.Name) then
            local Character = Players[u15.Name].Character;

            if not (Character or (Character.Humanoid or Character.Humanoid.Health > 0)) then
                return;
            end;

            if not Character.Humanoid:GetAttribute("Downed") then
                if tick() - u20 <= 2 then
                    return;
                end;

                u20 = tick();
                u11("Fire", "9_\174\174Y\223\24M\197\154\228\221\236`\180\249\28\1lW", "\31\156/\193\165\16fJU\162\210\129\158$\171\1\163\216H\233", "Invite", Players[u15.Name].UserId);

                return;
            end;

            local v158 = tick();

            if v158 - u99 < 0.2 then
                return;
            end;

            u99 = v158;
            local u159 = {
                Time = v158,
                UserId = Players[u15.Name].UserId
            };
            u19 = u159;
            task.delay(0.3, function() -- Line: 939
                -- upvalues: u19 (ref), u159 (copy), Character (copy), u11 (ref)
                if u19 ~= u159 then
                    return;
                end;

                u19 = nil;

                if not (Character.Parent and (Character:FindFirstChild("Humanoid") and Character.Humanoid:GetAttribute("Downed"))) then
                    return;
                end;

                local v160 = tick();
                script:SetAttribute("Reviving", true);
                script:SetAttribute("ReviveStart", v160);
                u11("Fire", "7\15\159EH\20\15\221\215\196 8\21P\138\228\240{<\1", "\248\1Y\151\8s\215Z\21\130?\147\20\212\179\191+\204\146o", Character);
                task.delay(4, function() -- Line: 950
                    if script:GetAttribute("Reviving") then
                        if tick() - script:GetAttribute("ReviveStart") < 4 then
                            return;
                        end;

                        script:SetAttribute("Reviving", false);
                    end;
                end);
            end);

            return;
        end;

        local v161 = tick();

        if v161 - u98 < 0.15 then
            return;
        end;

        u98 = v161;
        u11("Fire", "\169t\209\195\160\'\247v\207\134 9\138\1\26\129\153;\239\157", "\140\218\202S\229\191\0241%\1\6\fC\144\16\28\246\1683\130", u15);
        script:SetAttribute("PickupAnim", v161);
    end;
end;

local function u164() -- Line: 979
    -- upvalues: u21 (ref), WheelController (copy), u19 (ref), u11 (copy)
    u21 = false;
    WheelController.Close:Invoke("Bench");
    local v163 = u19;
    u19 = nil;

    if v163 and tick() - v163.Time < 0.35 then
        local Loners = Bases:FindFirstChild("Loners");

        if Loners then
            Loners = Loners:FindFirstChild("Downed Body");
        end;

        for _, v in Loners and Loners:GetChildren() or {} do
            if v:GetAttribute("BelongsTo") == v163.UserId then
                task.spawn(u11, "Fire", "\169t\209\195\160\'\247v\207\134 9\138\1\26\129\153;\239\157", "@\157\25\128\144\149\226\26\155\n\20\1\14\211\211\167\17\242\180\149", v, 1);
                break;
            end;
        end;
    end;

    if script:GetAttribute("Reviving") then
        script:SetAttribute("Reviving", false);
        u11(
            "Fire",
            "7\15\159EH\20\15\221\215\196 8\21P\138\228\240{<\1",
            "\248\1Y\151\8s\215Z\21\130?\147\20\212\179\191+\204\146o",
            false
        );
    end;
end;

local function u168() -- Line: 1007
    -- upvalues: EquipController (copy), InventoryController (copy), u15 (ref), Items (copy)
    local Attribute = EquipController:GetAttribute("Equipped");
    local v165 = InventoryController.Fetch:Invoke("Toolbar");
    local v166;

    if v165 then
        v166 = v165[Attribute or EquipController:GetAttribute("Equipped")];

        if v166 == nil then
            v166 = false;
        elseif v166 == 0 then
            v166 = false;
        end;
    else
        v166 = nil;
    end;

    if not (u15 and (u15.Parent and (v166 and v166.Amount > 0))) then
        return;
    end;

    local v167 = Items[v166.ID];

    if not v167 then
        return;
    end;

    local Type = v167.Type;

    if Type == "Lock" then
        return "Lock", Attribute;
    end;

    if Type == "Tool" and (v166.ID == 326 and shared.CachedConnections[u15] ~= nil) then
        return "Bench", Attribute;
    end;
end;

local function _() -- Line: 1021
    -- upvalues: u168 (copy), u11 (copy), u15 (ref), OpenBench (copy)
    local v169, v170 = u168();

    if v169 == "Lock" then
        u11("Fire", "\169t\209\195\160\'\247v\207\134 9\138\1\26\129\153;\239\157", "\173\137Z\143\200wr\204VD_\222\1\'d\208\n\168\254\238", u15, v170);

        return;
    end;

    if v169 == "Bench" then
        OpenBench:Fire(u15);
    end;
end;

local u176 = {
    REFRESH = 1,
    cabinetFor = nil,
    cabinet = false,
    cabinetAt = (-1 / 0),
    cabinetPos = Vector3.new(0, 0, 0),
    itemJson = nil,
    item = nil,
    locksFor = nil,
    locks = false,
    locksAt = (-1 / 0),
    LOCK_COLOR = Color3.fromRGB(0, 113, 165),

    Set = function(p171: userdata, p172: string, p173: any) -- Line: 1043
        if p171[p172] ~= p173 then
            p171[p172] = p173;
        end;
    end,

    Attr = function(p174: string, p175: any) -- Line: 1048
        if script:GetAttribute(p174) ~= p175 then
            script:SetAttribute(p174, p175);
        end;
    end
};

function u176.Cabinet(p177: userdata, p178: vector) -- Line: 1054
    -- upvalues: u176 (copy), RaycastUtil (copy)
    local os_clock_ret = os.clock();

    if u176.cabinetFor ~= p177 or (os_clock_ret - u176.cabinetAt >= u176.REFRESH or ((p178 - u176.cabinetPos).Magnitude > 0.5 or u176.cabinet and not u176.cabinet.Parent)) then
        u176.cabinetFor = p177;
        u176.cabinetAt = os_clock_ret;
        u176.cabinetPos = p178;
        u176.cabinet = RaycastUtil:GetBaseCabinetUnder(p178) or false;
    end;

    return u176.cabinet or nil;
end;

function u176.Item(p179: string) -- Line: 1064
    -- upvalues: u176 (copy), HttpService (copy)
    if p179 ~= u176.itemJson then
        local v180 = HttpService:JSONDecode(p179);
        u176.itemJson = p179;
        u176.item = v180;
    end;

    return u176.item;
end;

function u176.Locks(p181: userdata) -- Line: 1072
    -- upvalues: u176 (copy)
    local locks = u176.locks;

    if not (u176.locksFor == p181 and (not locks or locks:IsDescendantOf(p181)) and (locks or os.clock() - u176.locksAt < u176.REFRESH)) then
        local os_clock_ret = os.clock();
        u176.locksFor = p181;
        u176.locksAt = os_clock_ret;
        u176.locks = p181:FindFirstChild("Lock", true) or false;
    end;

    return u176.locks or nil;
end;

local function v188(p182: string, p183: userdata, p184: string?) -- Line: 1081
    -- upvalues: u176 (copy)
    local v185 = u176.Locks(p183);

    if not v185 then
        return;
    end;

    local Children = v185:GetChildren();
    local v186 = false;

    for _, v in pairs(Children) do
        if v:GetAttribute("On") then
            v186 = true;
            break;
        end;
    end;

    if v186 then
        return;
    end;

    for _, v in pairs(Children) do
        local v187 = v.Name == p184 and 0 or 1;

        for _, child in pairs(v:GetChildren()) do
            if child:IsA("BasePart") then
                if child.Color ~= u176.LOCK_COLOR then
                    child.Color = u176.LOCK_COLOR;
                end;

                if child.Transparency ~= v187 then
                    child.Transparency = v187;
                end;
            end;
        end;
    end;
end;

local function u190(...) -- Line: 1107
    -- upvalues: u101 (ref), u11 (copy)
    local v189 = tick();

    if v189 - u101 >= 0.2 then
        u101 = v189;
        u11("Fire", "\169t\209\195\160\'\247v\207\134 9\138\1\26\129\153;\239\157", "@\157\25\128\144\149\226\26\155\n\20\1\14\211\211\167\17\242\180\149", ...);

        return true;
    end;
end;

local u191 = {
    { Enum.KeyCode.ButtonB },
    { Enum.KeyCode.ButtonX, Enum.KeyCode.ButtonB },
    { Enum.KeyCode.ButtonY, Enum.KeyCode.ButtonX, Enum.KeyCode.ButtonB },
    {
        Enum.KeyCode.ButtonY,
        Enum.KeyCode.ButtonX,
        Enum.KeyCode.ButtonA,
        Enum.KeyCode.ButtonB
    }
};

local function _(p192: number) -- Line: 1124
    -- upvalues: u191 (copy)
    return u191[math.clamp(p192, 1, 4)];
end;

local function u200(u193) -- Line: 1136
    -- upvalues: NPCDialogue (copy), CFrame_new_ret (copy)
    local Portrait = NPCDialogue.PortraitCanvas.Portrait;
    local v194;

    if u193 then
        v194 = u193:GetFullName() or nil;
    else
        v194 = nil;
    end;

    if Portrait:GetAttribute("Showing") == v194 then
        return;
    end;

    Portrait:ClearAllChildren();
    Portrait:SetAttribute("Showing", nil);

    if not (u193 and u193.Parent) then
        return;
    end;

    if pcall(function() -- Line: 1143
        -- upvalues: u193 (copy), Portrait (copy), CFrame_new_ret (ref)
        local v195 = u193:Clone();

        for _, descendant in ipairs(v195:GetDescendants()) do
            if descendant:IsA("BillboardGui") or (descendant:IsA("SurfaceGui") or (descendant:IsA("ProximityPrompt") or (descendant:IsA("LuaSourceContainer") or descendant:IsA("Sound")))) then
                descendant:Destroy();
            end;
        end;

        local v196 = v195:FindFirstChild("HumanoidRootPart") or (v195:FindFirstChild("RootPart") or v195:FindFirstChild("UpperTorso") or (v195:FindFirstChild("LowerTorso") or v195.PrimaryPart));

        if not v196 then
            v195:Destroy();

            return;
        end;

        for _, descendant in ipairs(v195:GetDescendants()) do
            if descendant:IsA("BasePart") then
                descendant.Anchored = descendant == v196;
            end;
        end;

        local WorldModel = Instance.new("WorldModel");
        v195.Parent = WorldModel;
        WorldModel.Parent = Portrait;
        local Camera = Instance.new("Camera");
        Camera.FieldOfView = 30;
        Camera.CFrame = CFrame.lookAt((v196.CFrame * CFrame_new_ret).Position, v196.Position + Vector3.new(0.3, 0.5, -0.6));
        Camera.Parent = Portrait;
        Portrait.CurrentCamera = Camera;
        local v197 = v195:FindFirstChildOfClass("Humanoid") or v195:FindFirstChildOfClass("AnimationController");

        if not v197 then
            v197 = Instance.new("AnimationController");
            v197.Parent = v195;
        end;

        local v198 = v197:FindFirstChildOfClass("Animator");

        if not v198 then
            v198 = Instance.new("Animator");
            v198.Parent = v197;
        end;

        local IdleAnim = v195:FindFirstChild("IdleAnim");

        if not IdleAnim then
            IdleAnim = Instance.new("Animation");
            IdleAnim.AnimationId = "rbxassetid://10976840199";
            IdleAnim.Parent = v195;
        end;

        local v199 = v198:LoadAnimation(IdleAnim);
        v199.Looped = true;
        v199:Play();
        Portrait:SetAttribute("Animating", v199.IsPlaying);
    end) and Portrait:FindFirstChildOfClass("WorldModel") then
        Portrait:SetAttribute("Showing", v194);
    end;
end;

u14.FadeValue = Instance.new("NumberValue");

function u14.FadeTo(p201: number, p202: number) -- Line: 1206
    -- upvalues: u14 (copy), NPCDialogue (copy), TweenUtil (copy)
    if not u14.FadeParts then
        local u203 = {};

        for _, descendant in NPCDialogue:GetDescendants() do
            if not descendant:FindFirstAncestorWhichIsA("CanvasGroup") then
                local v204 = descendant;

                for _, v in (descendant:IsA("TextLabel") or descendant:IsA("TextButton")) and { "TextTransparency", "BackgroundTransparency" } or (descendant:IsA("CanvasGroup") and { "GroupTransparency", "BackgroundTransparency" } or (descendant:IsA("GuiObject") and { "BackgroundTransparency" } or (descendant:IsA("UIStroke") and { "Transparency" } or nil))) or {} do
                    table.insert(u203, { v204, v, v204[v] });
                end;
            end;
        end;

        u14.FadeParts = u203;
        u14.FadeValue.Value = 1;
        u14.FadeValue.Changed:Connect(function(p205: number) -- Line: 1222
            -- upvalues: u203 (copy)
            for _, v in u203 do
                v[1][v[2]] = 1 - (1 - v[3]) * p205;
            end;
        end);
    end;

    if p202 <= 0 then
        u14.FadeValue.Value = p201;

        return;
    end;

    TweenUtil:Tween(u14.FadeValue, "Value", p201, p202, "Quad", p201 > 0 and "Out" or "In");
end;

function u14.ScaleText() -- Line: 1238
    -- upvalues: NPCDialogue (copy)
    local u206 = NPCDialogue.AbsoluteSize.Y / 230;

    if u206 <= 0 then
        return;
    end;

    local function cap(p207: userdata, p208: number, p209: number) -- Line: 1241
        -- upvalues: u206 (copy)
        local v210 = p207:FindFirstChildOfClass("UITextSizeConstraint");

        if not v210 then
            return;
        end;

        local math_round_ret = math.round(p208 * u206);
        local math_max_ret = math.max(math_round_ret, 1);
        v210.MinTextSize = math.min(p209, math_max_ret);
        v210.MaxTextSize = math_max_ret;
    end;

    local v211 = NPCDialogue.Box.Text:FindFirstChildOfClass("UITextSizeConstraint");

    if v211 then
        local math_round_ret = math.round(18 * u206);
        local math_max_ret = math.max(math_round_ret, 1);
        v211.MinTextSize = math.min(10, math_max_ret);
        v211.MaxTextSize = math_max_ret;
    end;

    local v212 = NPCDialogue.SpeakerName:FindFirstChildOfClass("UITextSizeConstraint");

    if v212 then
        local math_round_ret = math.round(34 * u206);
        local math_max_ret = math.max(math_round_ret, 1);
        v212.MinTextSize = math.min(1, math_max_ret);
        v212.MaxTextSize = math_max_ret;
    end;

    for _, child in NPCDialogue.Box.Options:GetChildren() do
        if child:IsA("TextButton") then
            child.TextScaled = true;
            local v213 = child:FindFirstChildOfClass("UITextSizeConstraint");

            if v213 then
                local math_round_ret = math.round(16 * u206);
                local math_max_ret = math.max(math_round_ret, 1);
                v213.MinTextSize = math.min(8, math_max_ret);
                v213.MaxTextSize = math_max_ret;
            end;
        end;
    end;
end;

NPCDialogue:GetPropertyChangedSignal("AbsoluteSize"):Connect(u14.ScaleText);
u14.ScaleText();

local function u218() -- Line: 1262
    -- upvalues: u105 (ref), u106 (ref), u191 (copy), NPCDialogue (copy), GamepadIconModule (copy)
    if not u105 then
        return;
    end;

    local Options = u105.Options;
    local v214;

    if u106 then
        v214 = u191[math.clamp(#Options, 1, 4)] or nil;
    else
        v214 = nil;
    end;

    for i, v in Options do
        local v215 = NPCDialogue.Box.Options:FindFirstChild((`Option{i}`));

        if v215 then
            local v216;

            if v214 then
                v216 = v214[i];
            else
                v216 = v214;
            end;

            local v217;

            if v216 then
                v217 = GamepadIconModule.GetText(v216.Name) or i;
            else
                v217 = i;
            end;

            v215.Text = `[{v217}] {v.Text}`;
        end;
    end;
end;

local function u231(p219, p220, p221, p222) -- Line: 1275
    -- upvalues: u105 (ref), u103 (ref), u104 (ref), HumanoidRootPart (copy), script_Parent (copy), NumberUtil (copy), u231 (ref), u14 (copy), NPCDialogue (copy), UDim2_new_ret2 (copy), u200 (copy), u218 (copy), UDim2_new_ret (copy)
    u105 = p220;
    u103 = p221;
    u104 = p222;
    task.defer(function() -- Line: 1279
        -- upvalues: u105 (ref), u104 (ref), HumanoidRootPart (ref), script_Parent (ref), NumberUtil (ref), u231 (ref)
        script:SetAttribute("Dialog", u105 ~= nil);
        script:SetAttribute("DialogOptions", u105 and #u105.Options or 0);

        if not u104 then
            return;
        end;

        local v223 = u104;

        while true do
            local v224 = v223.Parent and (v223 == u104 and HumanoidRootPart.Parent) and (u104:FindFirstChild("Head") or u104:FindFirstChild("UpperTorso") or (u104:FindFirstChild("RootPart") or u104.PrimaryPart));

            if not v224 then
                break;
            end;

            if not NumberUtil:IsWithin((script_Parent:FindFirstChild("Head") or HumanoidRootPart).Position, v224.Position, 10) then
                u231();

                return;
            end;

            task.wait(0.1);
        end;
    end);

    if not u105 then
        u14.Show();
        local Portrait = NPCDialogue.PortraitCanvas.Portrait;

        if Portrait:GetAttribute("Showing") ~= nil then
            Portrait:ClearAllChildren();
            Portrait:SetAttribute("Showing", nil);
        end;

        u14.FadeTo(0, 0.25);
        NPCDialogue:TweenPosition(UDim2_new_ret2, Enum.EasingDirection.In, Enum.EasingStyle.Quad, 0.25, true);
        task.wait(0.41);

        if NPCDialogue.Position ~= UDim2_new_ret2 then
            return;
        end;

        NPCDialogue.Visible = false;

        return;
    end;

    local Text = p220.Text;
    local Options = p220.Options;
    u200(p222);
    NPCDialogue.SpeakerName.Text = p219:upper();
    local Options2 = NPCDialogue.Box.Options;
    local v225 = 0;

    while true do
        v225 = v225 + 1;
        local v226 = Options2:FindFirstChild((`Option{v225}`));

        if not v226 then
            break;
        end;

        v226.Visible = false;
    end;

    for i, v in Options do
        local v227 = Options2[`Option{i}`];
        local v228;

        if v.Color == 1 then
            v228 = u14.COLOR_YES;
        else
            v228 = u14.COLOR_NO;
        end;

        v227.TextColor3 = v228;
        v227.Size = UDim2.fromScale(1, #Options > 3 and 0.22 or 0.3);
        v227.Visible = true;
    end;

    u218();
    u14.Show();
    local Text2 = NPCDialogue.Box.Text;
    Text2.Text = "";

    if not NPCDialogue.Visible then
        NPCDialogue.Position = UDim2_new_ret2;
        u14.FadeTo(0, 0);
        NPCDialogue.Visible = true;
    end;

    u14.FadeTo(1, 0.25);
    NPCDialogue:TweenPosition(UDim2_new_ret, Enum.EasingDirection.Out, Enum.EasingStyle.Quart, 0.3, true);
    task.wait(0.3);
    local v229 = "";

    for i = 1, Text:len() do
        if Text2.Text ~= v229 or not u105 then
            break;
        end;

        local v230 = Text:sub(i, i);
        v229 = v229 .. v230;
        Text2.Text = v229;
        task.wait(v230 == "," and 0.2 or ((v230 == "!" or (v230 == "?" or v230 == ".")) and 0.25 or 0.016666666666666666));
        local _ = i;
    end;
end;

local function _(p232: number) -- Line: 1355
    -- upvalues: u105 (ref), u104 (ref), u231 (ref), u11 (copy), u103 (ref)
    if not (u105 and (u104 and u104.Parent)) then
        return false;
    end;

    local v233 = u105.Options[p232];

    if not v233 then
        return false;
    end;

    if v233.Action == "Close" then
        u231();
    else
        u11("Fire", "\169t\209\195\160\'\247v\207\134 9\138\1\26\129\153;\239\157", "\\\166J\24\1^\218\175\146\30w\179\246\190\137\18\159w\201\153", u104, u103, p232);
    end;

    return true;
end;

function u14.Show() -- Line: 1374
    -- upvalues: u14 (copy), WheelController (copy), u105 (ref), MobileModule (copy), u104 (ref), u231 (ref), u11 (copy), u103 (ref)
    local v234 = u14;
    v234.Token = v234.Token + 1;
    local Token = u14.Token;
    WheelController.Close:Invoke("Dialog");

    if not (u105 and MobileModule.IsTouch()) then
        return;
    end;

    local u235 = {};

    for _, v in u105.Options do
        local v236 = {
            Selectable = true,
            Name = v.Text
        };
        local v237;

        if v.Color == 1 then
            v237 = u14.COLOR_YES;
        else
            v237 = u14.COLOR_NO;
        end;

        v236.Color = v237;
        table.insert(u235, v236);
    end;

    task.spawn(function() -- Line: 1387
        -- upvalues: WheelController (ref), u235 (copy), Token (copy), u14 (ref), u105 (ref), u104 (ref), u231 (ref), u11 (ref), u103 (ref)
        local v238 = WheelController.Open:Invoke(u235, "Dialog");

        if Token ~= u14.Token or not v238 then
            return;
        end;

        if u105 and u104 then
            if not u104.Parent then
                return;
            end;

            local v239 = u105.Options[v238];

            if not v239 then
                return;
            end;

            if v239.Action == "Close" then
                u231();

                return;
            end;

            u11("Fire", "\169t\209\195\160\'\247v\207\134 9\138\1\26\129\153;\239\157", "\\\166J\24\1^\218\175\146\30w\179\246\190\137\18\159w\201\153", u104, u103, v238);
        end;
    end);
end;

local u240 = 0;

while true do
    u240 = u240 + 1;
    local v241 = NPCDialogue.Box.Options:FindFirstChild((`Option{u240}`));

    if not v241 then
        break;
    end;

    if v241:IsA("TextButton") then
        v241.MouseButton1Click:Connect(function() -- Line: 1405
            -- upvalues: u240 (copy), u105 (ref), u104 (ref), u231 (ref), u11 (copy), u103 (ref)
            local v242 = u240;

            if u105 and u104 then
                if not u104.Parent then
                    return;
                end;

                local v243 = u105.Options[v242];

                if not v243 then
                    return;
                end;

                if v243.Action == "Close" then
                    u231();

                    return;
                end;

                u11("Fire", "\169t\209\195\160\'\247v\207\134 9\138\1\26\129\153;\239\157", "\\\166J\24\1^\218\175\146\30w\179\246\190\137\18\159w\201\153", u104, u103, v242);
            end;
        end);
    end;
end;

UserInputService.InputBegan:Connect(function(p244, p245) -- Line: 1413
    -- upvalues: SettingsModule (copy), UserInputService (copy), u162 (copy), Codelock (copy), u110 (ref), u24 (copy), u121 (copy), u105 (ref), u104 (ref), u231 (ref), u11 (copy), u103 (ref), u168 (copy), u15 (ref), OpenBench (copy), TeamNavigationController (copy), InventoryController (copy), u191 (copy), u94 (copy), u90 (ref), u91 (ref), u93 (ref), u95 (ref), Controls (copy), GamepadIconModule (copy)
    if SettingsModule.MainMenuOpen() then
        return;
    end;

    local UserInputType = p244.UserInputType;

    if UserInputService:GetFocusedTextBox() then
        return;
    end;

    if UserInputType == Enum.UserInputType.Keyboard then
        local KeyCode = p244.KeyCode;

        if KeyCode.Name == SettingsModule.GetSetting("Controls", "Interact") and not p245 then
            u162(KeyCode);

            return;
        end;

        if KeyCode.Name == SettingsModule.GetSetting("Controls", "Open Inventory") and Codelock.Visible then
            u110(false);

            return;
        end;

        if Codelock.Visible then
            local v246 = u24[KeyCode.Name];

            if not v246 then
                return;
            end;

            u121(v246);

            return;
        end;

        if KeyCode == Enum.KeyCode.One or (KeyCode == Enum.KeyCode.Two or (KeyCode == Enum.KeyCode.Three or KeyCode == Enum.KeyCode.Four)) then
            local v247 = KeyCode == Enum.KeyCode.One and 1 or (KeyCode == Enum.KeyCode.Two and 2 or (KeyCode == Enum.KeyCode.Three and 3 or 4));

            if u105 and u104 then
                if not u104.Parent then
                    return;
                end;

                local v248 = u105.Options[v247];

                if not v248 then
                    return;
                end;

                if v248.Action == "Close" then
                    u231();

                    return;
                end;

                u11("Fire", "\169t\209\195\160\'\247v\207\134 9\138\1\26\129\153;\239\157", "\\\166J\24\1^\218\175\146\30w\179\246\190\137\18\159w\201\153", u104, u103, v247);
            end;
        end;
    elseif UserInputType == Enum.UserInputType.MouseButton1 and not p245 then
        local v249, v250 = u168();

        if v249 == "Lock" then
            u11("Fire", "\169t\209\195\160\'\247v\207\134 9\138\1\26\129\153;\239\157", "\173\137Z\143\200wr\204VD_\222\1\'d\208\n\168\254\238", u15, v250);

            return;
        end;

        if v249 == "Bench" then
            OpenBench:Fire(u15);
        end;
    elseif UserInputType == Enum.UserInputType.Gamepad1 then
        if TeamNavigationController:GetAttribute("MapOpen") then
            return;
        end;

        local KeyCode = p244.KeyCode;
        local Attribute = InventoryController:GetAttribute("Open");

        if u105 and (u104 and u104.Parent) then
            local v251 = nil;

            for i, v in u191[math.clamp(#u105.Options, 1, 4)] do
                if KeyCode == v then
                    v251 = i;
                    break;
                end;
            end;

            if v251 then
                if u105 and u104 then
                    if not u104.Parent then
                        return;
                    end;

                    local v252 = u105.Options[v251];

                    if not v252 then
                        return;
                    end;

                    if v252.Action == "Close" then
                        u231();

                        return;
                    end;

                    u11("Fire", "\169t\209\195\160\'\247v\207\134 9\138\1\26\129\153;\239\157", "\\\166J\24\1^\218\175\146\30w\179\246\190\137\18\159w\201\153", u104, u103, v251);
                end;

                return;
            end;
        end;

        if Codelock.Visible then
            if KeyCode == Enum.KeyCode.ButtonB then
                u110(false);

                return;
            end;

            if KeyCode == Enum.KeyCode.ButtonA then
                local v253 = u94[u90] and u94[u90][u91];

                if v253 then
                    u121(v253);

                    return;
                end;
            elseif KeyCode == Enum.KeyCode.DPadRight then
                if os.clock() - u93 < 0.15 then
                    return;
                end;

                u93 = os.clock();
                u91 = u91 % 3 + 1;

                if not u95 then
                    return;
                end;

                local v254 = u94[u90] and u94[u90][u91];

                if not v254 then
                    return;
                end;

                local v255 = Controls.Keys:FindFirstChild(v254);

                if v255 then
                    u95.Parent = v255;
                    u95.Visible = true;
                    u95.ImageLabel.Image = GamepadIconModule.GetIcon("ButtonA");

                    return;
                end;
            elseif KeyCode == Enum.KeyCode.DPadLeft then
                if os.clock() - u93 < 0.15 then
                    return;
                end;

                u93 = os.clock();
                u91 = (u91 - 2) % 3 + 1;

                if not u95 then
                    return;
                end;

                local v256 = u94[u90] and u94[u90][u91];

                if not v256 then
                    return;
                end;

                local v257 = Controls.Keys:FindFirstChild(v256);

                if v257 then
                    u95.Parent = v257;
                    u95.Visible = true;
                    u95.ImageLabel.Image = GamepadIconModule.GetIcon("ButtonA");

                    return;
                end;
            elseif KeyCode == Enum.KeyCode.DPadDown then
                if os.clock() - u93 < 0.15 then
                    return;
                end;

                u93 = os.clock();
                u90 = u90 % 4 + 1;

                if not u95 then
                    return;
                end;

                local v258 = u94[u90] and u94[u90][u91];

                if not v258 then
                    return;
                end;

                local v259 = Controls.Keys:FindFirstChild(v258);

                if v259 then
                    u95.Parent = v259;
                    u95.Visible = true;
                    u95.ImageLabel.Image = GamepadIconModule.GetIcon("ButtonA");

                    return;
                end;
            elseif KeyCode == Enum.KeyCode.DPadUp then
                if os.clock() - u93 < 0.15 then
                    return;
                end;

                u93 = os.clock();
                u90 = (u90 - 2) % 4 + 1;

                if not u95 then
                    return;
                end;

                local v260 = u94[u90] and u94[u90][u91];

                if not v260 then
                    return;
                end;

                local v261 = Controls.Keys:FindFirstChild(v260);

                if v261 then
                    u95.Parent = v261;
                    u95.Visible = true;
                    u95.ImageLabel.Image = GamepadIconModule.GetIcon("ButtonA");
                end;
            end;

            return;
        end;

        if KeyCode.Name == SettingsModule.GetSetting("Gamepad", "Interact/Reload") and not (p245 or Attribute) then
            u162(KeyCode);

            return;
        end;

        if KeyCode.Name == SettingsModule.GetSetting("Gamepad", "Fire") and not Attribute then
            local v262, v263 = u168();

            if v262 == "Lock" then
                u11("Fire", "\169t\209\195\160\'\247v\207\134 9\138\1\26\129\153;\239\157", "\173\137Z\143\200wr\204VD_\222\1\'d\208\n\168\254\238", u15, v263);

                return;
            end;

            if v262 == "Bench" then
                OpenBench:Fire(u15);
            end;
        end;
    end;
end);
script:WaitForChild("MobileUse").Event:Connect(function(p264) -- Line: 1491
    -- upvalues: SettingsModule (copy), InventoryController (copy), u168 (copy), u11 (copy), u15 (ref), OpenBench (copy)
    if not p264 then
        return;
    end;

    if SettingsModule.MainMenuOpen() then
        return;
    end;

    if InventoryController:GetAttribute("Open") then
        return;
    end;

    local v265, v266 = u168();

    if v265 == "Lock" then
        u11("Fire", "\169t\209\195\160\'\247v\207\134 9\138\1\26\129\153;\239\157", "\173\137Z\143\200wr\204VD_\222\1\'d\208\n\168\254\238", u15, v266);

        return;
    end;

    if v265 == "Bench" then
        OpenBench:Fire(u15);
    end;
end);
script:WaitForChild("MobileInteract").Event:Connect(function(p267) -- Line: 1500
    -- upvalues: SettingsModule (copy), u162 (copy), WheelController (copy), u164 (copy)
    if SettingsModule.MainMenuOpen() then
        return;
    end;

    if p267 then
        u162(Enum.KeyCode.Unknown);

        return;
    end;

    if not WheelController:GetAttribute("Open") then
        u164();
    end;
end);
script:WaitForChild("MobileCodelockClose").Event:Connect(function(p268) -- Line: 1512
    -- upvalues: Codelock (copy), u110 (ref)
    if not p268 then
        return;
    end;

    if not Codelock.Visible then
        return;
    end;

    u110(false);
end);
EquipController:GetAttributeChangedSignal("Equipped"):Connect(function() -- Line: 1519
    -- upvalues: u168 (copy)
    script:SetAttribute("HasInteractAction", u168() ~= nil);
end);
UserInputService.InputChanged:Connect(function(p269) -- Line: 1523
    -- upvalues: Codelock (copy), PreferredInputController (copy), u92 (ref), u91 (ref), u90 (ref), u95 (ref), u94 (copy), Controls (copy), GamepadIconModule (copy)
    if not Codelock.Visible then
        return;
    end;

    if p269.UserInputType ~= Enum.UserInputType.Gamepad1 then
        return;
    end;

    if p269.KeyCode ~= Enum.KeyCode.Thumbstick1 then
        return;
    end;

    local X = p269.Position.X;
    local Y = p269.Position.Y;
    local v270 = PreferredInputController:GetAttribute("JoystickDeadzone") or 0.225;

    if v270 < math.abs(X) or v270 < math.abs(Y) then
        if not u92 then
            u92 = true;

            if v270 < X then
                u91 = u91 % 3 + 1;
            elseif X < -v270 then
                u91 = (u91 - 2) % 3 + 1;
            end;

            if Y < -v270 then
                u90 = u90 % 4 + 1;
            elseif v270 < Y then
                u90 = (u90 - 2) % 4 + 1;
            end;

            if not u95 then
                return;
            end;

            local v271 = u94[u90] and u94[u90][u91];

            if not v271 then
                return;
            end;

            local v272 = Controls.Keys:FindFirstChild(v271);

            if v272 then
                u95.Parent = v272;
                u95.Visible = true;
                u95.ImageLabel.Image = GamepadIconModule.GetIcon("ButtonA");
            end;
        end;
    else
        u92 = false;
    end;
end);
PreferredInputController:GetAttributeChangedSignal("PreferredInput"):Connect(function() -- Line: 1553
    -- upvalues: PreferredInputController (copy), u106 (ref), u218 (copy), u14 (copy), Codelock (copy), u95 (ref), u94 (copy), u90 (ref), u91 (ref), Controls (copy), GamepadIconModule (copy)
    local v273 = PreferredInputController:GetAttribute("PreferredInput") == "Gamepad";
    u106 = v273;
    u218();
    u14.Show();

    if not Codelock.Visible then
        return;
    end;

    Codelock.GamepadControls.Visible = v273;

    if v273 then
        if not u95 then
            return;
        end;

        local v274 = u94[u90] and u94[u90][u91];

        if not v274 then
            return;
        end;

        local v275 = Controls.Keys:FindFirstChild(v274);

        if v275 then
            u95.Parent = v275;
            u95.Visible = true;
            u95.ImageLabel.Image = GamepadIconModule.GetIcon("ButtonA");
        end;
    elseif u95 then
        u95.Visible = false;
    end;
end);
PreferredInputController:GetAttributeChangedSignal("IsPlayStation"):Connect(u218);
UserInputService.InputEnded:Connect(function(p276, p277) -- Line: 1568
    -- upvalues: UserInputService (copy), SettingsModule (copy), u164 (copy), InventoryController (copy)
    local UserInputType = p276.UserInputType;

    if UserInputService:GetFocusedTextBox() or p277 then
        return;
    end;

    if UserInputType == Enum.UserInputType.Keyboard then
        if p276.KeyCode.Name == SettingsModule.GetSetting("Controls", "Interact") then
            u164();
        end;
    elseif UserInputType == Enum.UserInputType.Gamepad1 then
        local Name = p276.KeyCode.Name;
        local Attribute = InventoryController:GetAttribute("Open");

        if Name == SettingsModule.GetSetting("Gamepad", "Interact/Reload") and not Attribute then
            u164();
        end;
    end;
end);
TextBox.FocusLost:Connect(function() -- Line: 1586
    -- upvalues: u11 (copy), TextBox (copy), u25 (ref), RenameBed (copy), UserInputService (copy)
    shared.LastTextBoxFocused = tick();
    local v278 = u11("Fire", "t\176h\138\204\188\195\2\28GD\159o\234\6j\180\1G}", "\149\237\184q\210#\238`\180p\1\248\140&-\1557\222g\28", TextBox.Text:sub(1, 20)) or "";
    u25 = v278;
    TextBox.Text = v278;
    RenameBed.Rename.Visible = true;
    task.wait();

    if not RenameBed.Visible then
        return;
    end;

    UserInputService.MouseBehavior = Enum.MouseBehavior.Default;
    UserInputService.MouseIconEnabled = true;
end);
TextBox:GetPropertyChangedSignal("Text"):Connect(function() -- Line: 1600
    -- upvalues: TextBox (copy), u25 (ref), RenameBed (copy)
    TextBox.Text = TextBox.Text:sub(1, 20):gsub("/", ""):gsub("`", ""):gsub("\\", "");
    local Text = TextBox.Text;

    if Text:len() <= 0 or Text ~= u25 then
        RenameBed.Rename.Visible = false;
        TextBox.Text = Text;
        u25 = Text;
    end;
end);

if MobileModule.IsTouchDevice() then
    for _, v in {
        { RenameBed.Rename, RenameBed.Cancel, 0.4305 }
    } do
        local v279 = v[1];
        local v280 = v[2];
        local v281 = v[3];
        local UDim2_fromScale_ret = UDim2.fromScale(0.12016021361815754, 0.08174386920980926);
        local UDim2_fromScale_ret2 = UDim2.fromScale(0.12016021361815754, 0.08174386920980926);
        v279.Size = UDim2_fromScale_ret;
        v280.Size = UDim2_fromScale_ret2;
        local UDim2_fromScale_ret3 = UDim2.fromScale(0.4333, v281);
        local UDim2_fromScale_ret4 = UDim2.fromScale(0.5668, v281);
        v279.Position = UDim2_fromScale_ret3;
        v280.Position = UDim2_fromScale_ret4;
    end;

    GiveBed.Give.TextScaled = true;
end;

ButtonClass.new(RenameBed.Cancel, "BackgroundColor3", function() -- Line: 1632
    -- upvalues: u18 (ref), UserInputService (copy), RenameBed (copy)
    task.wait();
    u18 = nil;
    UserInputService.MouseBehavior = Enum.MouseBehavior.LockCenter;
    UserInputService.MouseIconEnabled = false;
    RenameBed.Visible = false;
end, 1.5);
ButtonClass.new(RenameBed.Rename, "BackgroundColor3", function() -- Line: 1639
    -- upvalues: UserInputService (copy), RenameBed (copy), u18 (ref), u190 (copy), TextBox (copy)
    task.wait();
    UserInputService.MouseBehavior = Enum.MouseBehavior.LockCenter;
    UserInputService.MouseIconEnabled = false;
    RenameBed.Visible = false;

    if u18 and u18.Parent then
        u190(u18, "Rename Bed", TextBox.Text);

        return;
    end;

    u18 = nil;
end, 1.5);
TextBox2.FocusLost:Connect(function() -- Line: 1655
    -- upvalues: FoundUser (copy), GiveBed (copy), TextBox2 (copy), Players (copy), u26 (ref), UserService (copy), LocalPlayer (copy), UserInputService (copy)
    shared.LastTextBoxFocused = tick();
    FoundUser.Visible = false;
    local Give = GiveBed.Give;
    Give.AutoButtonColor = false;
    Give.TextTransparency = 0.6;
    Give.BackgroundTransparency = 0.6;
    local Text = TextBox2.Text;
    local u282 = tonumber(Text);

    if not u282 then
        local success, _ = pcall(function() -- Line: 1662
            -- upvalues: u282 (ref), Players (ref), Text (copy)
            u282 = Players:GetUserIdFromNameAsync(Text);
        end);

        if not (success and u282) then
            return;
        end;
    end;

    if u282 == u26 then
        FoundUser.Visible = true;
        local Give2 = GiveBed.Give;
        Give2.AutoButtonColor = true;
        Give2.TextTransparency = 0;
        Give2.BackgroundTransparency = 0.25;

        return;
    end;

    local success, result = pcall(function() -- Line: 1673
        -- upvalues: UserService (ref), u282 (ref)
        return UserService:GetUserInfosByUserIdsAsync({ u282 });
    end);

    if not success then
        return;
    end;

    for _, v in pairs(result) do
        u26 = v.Id;
        FoundUser.DispName.Text = `{v.DisplayName}{not v.HasVerifiedBadge and "" or utf8.char(57344)}`;
        FoundUser.UserName.Text = "@" .. v.Username;
        FoundUser.UserID.Text = "ID: " .. v.Id;
        local v283 = LocalPlayer:IsFriendsWith(v.Id);
        FoundUser.IsFriend.Text = v283 and "YES" or "NO";
        FoundUser.IsFriend.TextColor3 = FoundUser.IsFriend:GetAttribute("Color" .. (v283 and "Yes" or "No"));
        FoundUser.Visible = true;
        local Give2 = GiveBed.Give;
        Give2.AutoButtonColor = true;
        Give2.TextTransparency = 0;
        Give2.BackgroundTransparency = 0.25;
        local success2, result2 = pcall(function() -- Line: 1687
            -- upvalues: Players (ref), v (copy)
            return Players:GetUserThumbnailAsync(v.Id, Enum.ThumbnailType.AvatarThumbnail, Enum.ThumbnailSize.Size420x420);
        end);
        FoundUser.Avatar.Image = success2 and result2 and result2 or "";
        break;
    end;

    if not GiveBed.Visible then
        return;
    end;

    UserInputService.MouseBehavior = Enum.MouseBehavior.Default;
    UserInputService.MouseIconEnabled = true;
end);
TextBox2:GetPropertyChangedSignal("Text"):Connect(function() -- Line: 1698
    -- upvalues: TextBox2 (copy)
    local Text = TextBox2.Text;
    local v284 = "";

    for i = 1, Text:len() do
        local v285 = Text:sub(i, i);
        local v286 = v285:byte();
        local v287;

        if v286 == 32 or v286 >= 48 and v286 <= 57 or (v286 >= 65 and v286 <= 90 or (v286 == 95 or v286 >= 97 and v286 <= 122)) then
            v284 = v284 .. v285;
            v287 = i;
        else
            v287 = i;
        end;
    end;

    TextBox2.Text = v284;
end);
ButtonClass.new(GiveBed.Cancel, "BackgroundColor3", function() -- Line: 1710
    -- upvalues: u18 (ref), UserInputService (copy), GiveBed (copy)
    task.wait();
    u18 = nil;
    UserInputService.MouseBehavior = Enum.MouseBehavior.LockCenter;
    UserInputService.MouseIconEnabled = false;
    GiveBed.Visible = false;
end, 1.5);
ButtonClass.new(GiveBed.Give, "BackgroundColor3", function() -- Line: 1717
    -- upvalues: FoundUser (copy), UserInputService (copy), GiveBed (copy), u18 (ref), u190 (copy), u26 (ref)
    if not FoundUser.Visible then
        return;
    end;

    task.wait();
    UserInputService.MouseBehavior = Enum.MouseBehavior.LockCenter;
    UserInputService.MouseIconEnabled = false;
    GiveBed.Visible = false;

    if u18 and u18.Parent then
        u190(u18, "Give To Friend", u26);

        return;
    end;

    u18 = nil;
end, 1.5);
ButtonClass.new(EditSign.Cancel, "BackgroundColor3", function() -- Line: 1734
    -- upvalues: u18 (ref), UserInputService (copy), EditSign (copy)
    u18 = nil;
    UserInputService.MouseBehavior = Enum.MouseBehavior.LockCenter;
    UserInputService.MouseIconEnabled = false;
    EditSign.Visible = false;
end, 1.5);
EditSign.TextBox.FocusLost:Connect(function() -- Line: 1741
    -- upvalues: u11 (copy), EditSign (copy), u96 (ref)
    shared.LastTextBoxFocused = tick();
    local v288 = u11("Fire", "t\176h\138\204\188\195\2\28GD\159o\234\6j\180\1G}", "\149\237\184q\210#\238`\180p\1\248\140&-\1557\222g\28", EditSign.TextBox.Text:sub(1, u96));
    EditSign.TextBox.Text = v288 or "";
end);
EditSign.TextBox:GetPropertyChangedSignal("Text"):Connect(function() -- Line: 1748
    -- upvalues: u96 (ref), EditSign (copy)
    if not u96 then
        return;
    end;

    local v289 = EditSign.TextBox.Text:sub(1, u96):gsub("`", "");
    EditSign.TextBox.Text = v289;
    EditSign.CharLimit.Text = #v289 .. "/" .. u96;
end);
EditSign.Unlocked.TextBox.FocusLost:Connect(function() -- Line: 1754
    -- upvalues: EditSign (copy), u97 (copy), ReplicatedStorage (copy)
    shared.LastTextBoxFocused = tick();

    if EditSign.Unlocked.Applying.Visible then
        return;
    end;

    EditSign.Unlocked.Applying.Visible = true;
    local Text = EditSign.Unlocked.TextBox.Text;
    local v290 = u97[Text];

    if not v290 then
        local v291 = ReplicatedStorage.Ping:InvokeServer("Image", Text);
        v290 = (v291 == 0 or v291 == "0") and "nil" or v291;

        if v290 then
            if v290 == "nil" then
                u97[Text] = Text;
                v290 = Text;
            else
                u97[Text] = tostring(v290);
            end;
        end;
    end;

    if v290 then
        local v292 = tostring(v290);
        Text = v292 == "0" and "" or v292;
        EditSign.Unlocked.TextBox.Text = Text;
    end;

    EditSign.Unlocked.Selected.Image = Text == "" and "" or ("rbxassetid://" .. Text or "");
    EditSign.Unlocked.Applying.Visible = false;
end);
EditSign.Unlocked.TextBox:GetPropertyChangedSignal("Text"):Connect(function() -- Line: 1783
    -- upvalues: u96 (ref), EditSign (copy)
    if not u96 then
        return;
    end;

    EditSign.Unlocked.TextBox.Text = EditSign.Unlocked.TextBox.Text:sub(1, 30):gsub("%D", "");
end);
ButtonClass.new(EditSign.Locked.Buy, "BackgroundColor3", function() -- Line: 1787
    -- upvalues: MarketplaceService (copy), LocalPlayer (copy)
    local success, result = pcall(function() -- Line: 1788
        -- upvalues: MarketplaceService (ref), LocalPlayer (ref)
        MarketplaceService:PromptGamePassPurchase(LocalPlayer, 667425168);
    end);

    if not success then
        warn(result);
    end;
end, 1.5);
ButtonClass.new(EditSign.ConfirmText, "BackgroundColor3", function() -- Line: 1795
    -- upvalues: UserInputService (copy), EditSign (copy), u18 (ref), u190 (copy)
    task.wait();
    UserInputService.MouseBehavior = Enum.MouseBehavior.LockCenter;
    UserInputService.MouseIconEnabled = false;
    EditSign.Visible = false;

    if u18 and u18.Parent then
        u190(u18, "Edit Sign", EditSign.TextBox.Text);

        return;
    end;

    u18 = nil;
end, 1.5);
ButtonClass.new(EditSign.ConfirmImage, "BackgroundColor3", function() -- Line: 1810
    -- upvalues: UserInputService (copy), EditSign (copy), u18 (ref), u190 (copy)
    task.wait();
    UserInputService.MouseBehavior = Enum.MouseBehavior.LockCenter;
    UserInputService.MouseIconEnabled = false;
    EditSign.Visible = false;

    if u18 and u18.Parent then
        u190(u18, "Edit Sign", tonumber(EditSign.Unlocked.TextBox.Text) or 0);

        return;
    end;

    u18 = nil;
end, 1.5);
ReplicatedStorage:GetAttributeChangedSignal("LabelsOwned"):Connect(u125);
u11("Setup", "\169t\209\195\160\'\247v\207\134 9\138\1\26\129\153;\239\157", "\\\166J\24\1^\218\175\146\30w\179\246\190\137\18\159w\201\153", u231);

function GetSelected.OnInvoke() -- Line: 1831
    -- upvalues: u15 (ref)
    return u15;
end;

for _, descendant in pairs(Info:GetDescendants()) do
    if descendant:IsA("GuiObject") then
        local v293 = descendant:IsA("Frame") and { "BackgroundTransparency" } or (descendant:IsA("ImageLabel") and { "ImageTransparency" } or { "TextTransparency", "TextStrokeTransparency" });
        local v294 = descendant;
        local v295 = {};

        for i, v in pairs(v293) do
            v295[i] = v294[v];
        end;

        v22[v294.Name] = {
            Properties = v293,
            Values = v295
        };
    end;
end;

for _, child in pairs(Controls.Keys:GetChildren()) do
    local Name = child.Name;
    ButtonClass.new(child, "BackgroundColor3", function() -- Line: 1851
        -- upvalues: u121 (copy), Name (copy)
        u121(Name);
    end, 1.3, 1.3);
end;

local v296 = 0;
local v297 = "E";
local v298 = "MB2";

while true do
    local v299, v300;

    if true then
        v299 = task.wait(0.05);

        if PreferredInputController then
            v300 = PreferredInputController:GetAttribute("PreferredInput") == "Gamepad";
        else
            v300 = PreferredInputController;
        end;
    end;

    u106 = v300;
    v296 = v296 - v299;

    if v296 <= 0 then
        v297 = SettingsModule.GetSetting("Controls", "Interact");
        v298 = SettingsModule.GetSetting("Controls", "Change Building");
        v296 = 5;
    end;

    local v301 = InventoryController.Fetch:Invoke("Toolbar");
    local v302;

    if v301 then
        v302 = v301[EquipController:GetAttribute("Equipped")];

        if v302 == nil then
            v302 = false;
        elseif v302 == 0 then
            v302 = false;
        end;
    else
        v302 = nil;
    end;

    local v303;

    if v302 then
        v303 = Items[v302.ID];
    else
        v303 = v302;
    end;

    local v304;

    if v303 then
        v304 = v303.Name;
    else
        v304 = v303;
    end;

    if v303 then
        v303 = v303.Type;
    end;

    if v302 then
        v302 = v302.ID == 31;
    end;

    local v305 = false;
    local v306 = u15;
    local v307 = nil;
    local v308 = false;
    local v309 = false;
    local v310;

    if script_Parent and (script_Parent.Parent and (script_Parent.PrimaryPart and (Humanoid and (Humanoid.Parent and Humanoid.Health > 0)))) then
        local SeatPart = Humanoid.SeatPart;
        local v311;

        if SeatPart and (SeatPart.Parent and (SeatPart.Name == "VehicleSeat" and SeatPart.Parent:GetAttribute("Helicopter") == true)) then
            v311 = SeatPart.Parent;
        else
            v311 = nil;
        end;

        if v311 and not CameraController:GetAttribute("ViewmodelCFrame") then
            v310 = v307;
        else
            local CFrame2 = workspace_CurrentCamera.CFrame;
            local v312, v313, _, _ = RaycastUtil:Raycast(CFrame2.Position, CFrame2.LookVector * 30, "Blacklist", { VFX_PARTS, script_Parent, v311 }, false, RaycastUtil:FilterFunction("HitNoMeleeMouse"), true);
            u28 = v313;
            u29 = v312;
            local v314;

            if v312 then
                v314 = v312.Parent;
            else
                v314 = v312;
            end;

            if v314 then
                if v314:GetAttribute("PlayerCorpse") ~= true or not v314 then
                    if v314.Parent and v314.Parent:GetAttribute("PlayerCorpse") == true then
                        v314 = v314.Parent or nil;
                    else
                        v314 = nil;
                    end;
                end;
            else
                v314 = nil;
            end;

            local v315;

            if v314 then
                v315 = v314:FindFirstChild("InteractBox");
            else
                v315 = v314;
            end;

            local v316;

            if v315 then
                local v317, v318, v319;
                v316, v317, v318, v319 = RaycastUtil:Raycast(CFrame2.Position, CFrame2.LookVector * 30, "Blacklist", {
                    VFX_PARTS,
                    script_Parent,
                    v314,
                    v311
                }, false, RaycastUtil:FilterFunction("HitNoMeleeMouse"), true);
                local v320;

                if v316 then
                    v320 = v316.Parent;
                else
                    v320 = v316;
                end;

                if v320 and (v320.Parent ~= Drops or not v320) then
                    v320 = v320.Parent;
                end;

                local PrimaryPart = script_Parent.PrimaryPart;

                if v320 and (v320.Parent == Drops and (v320.PrimaryPart and (PrimaryPart and NumberUtil:IsWithin(v320.PrimaryPart.Position, PrimaryPart.Position, script:GetAttribute("DefaultDistance"))))) then
                    local v321 = v315.CFrame:PointToObjectSpace(v317);
                    local v322 = v315.Size / 2 + Vector3.new(0.5, 0.5, 0.5);

                    if math.abs(v321.X) <= v322.X and (math.abs(v321.Y) <= v322.Y and math.abs(v321.Z) <= v322.Z) then
                        u28 = v317;
                        u29 = v316;
                    else
                        v316 = v312;
                    end;
                else
                    v316 = v312;
                end;
            else
                v316 = v312;
            end;

            local v323 = nil;

            if v316 and v316.Parent then
                local Parent = v316.Parent;
                local v324 = (Parent.Parent == Drops or (Parent.Parent == Plants or Parent.Parent == game)) and Parent and Parent or Parent.Parent;
                local Attribute = Parent:GetAttribute("Health");

                if (v324.Parent == Drops or v324.Parent == Plants) and (v324:IsA("Model") and v324.PrimaryPart) then
                    v323 = v324.PrimaryPart;
                elseif Parent:IsDescendantOf(Bases) then
                    if not Attribute then
                        Parent = Parent.Parent;
                    end;

                    local Attribute2 = Parent:GetAttribute("Health");
                    local Attribute3 = Parent:GetAttribute("MaxHealth");
                    local v325 = BenchInfo[Parent.Name];

                    if Attribute2 and (Attribute3 and (v325 == nil or (v325.Type == "Vehicle" or (v325.DisplayHealthOnly == false or (v325.AlwaysHP or (v302 or Attribute2 <= Attribute3 * 0.75)))))) then
                        v323 = Parent.PrimaryPart;
                    end;
                elseif Parent:IsDescendantOf(Animals) then
                    if Attribute then
                        v323 = Parent.PrimaryPart;
                    else
                        local Parent2 = Parent.Parent;

                        if Parent2:GetAttribute("Health") then
                            v323 = Parent2.PrimaryPart;
                        end;
                    end;
                elseif Parent.Name == "DigPile" and Parent.Parent == Vegetation then
                    v323 = Parent.PrimaryPart;
                    v309 = true;
                elseif Parent:FindFirstChild("Humanoid") and (Parent.Humanoid.Health > 0 and Parent.Humanoid:GetAttribute("Downed")) then
                    v323 = Parent.PrimaryPart;
                elseif TeamNavigationController:GetAttribute("InTeam") and (TeamNavigationController:GetAttribute("CanInvite") and (not Parent:FindFirstChild("Humanoid") or Parent.Humanoid.Health > 0)) then
                    local PlayerFromCharacter = Players:GetPlayerFromCharacter(Parent);

                    if PlayerFromCharacter and PlayerFromCharacter ~= LocalPlayer then
                        local v326 = false;

                        for _, v in FetchTeam:Invoke() or {} do
                            if v == PlayerFromCharacter.UserId or tonumber(v) == PlayerFromCharacter.UserId then
                                v326 = true;
                                break;
                            end;
                        end;

                        if not v326 then
                            v323 = Parent.PrimaryPart;
                        end;
                    end;
                end;
            end;

            if v323 then
                v310 = v307;
            else
                local v327, v328, v329;
                v310, v327, v328, v329 = RaycastUtil:Raycast(CFrame2.Position, CFrame2.LookVector * 8, "Blacklist", { VFX_PARTS, script_Parent }, false, RaycastUtil:FilterFunction("HitNoMeleeMouse"));
                u28 = v327;

                if v310 and (v310:IsA("Terrain") and (v329 == Enum.Material.Water and not WaterController:GetAttribute("IsSwim"))) then
                    if u1.IsOceanAt(u28.X, u28.Z) == true then
                        v308 = true;
                    else
                        v308 = false;
                    end;
                else
                    v310 = v307;
                end;
            end;

            if v323 then
                v310 = v323.Parent;
            end;
        end;
    else
        v310 = v307;
    end;

    local v330 = InventoryController.GetBench:Invoke();

    if v330 and v330.Parent then
        v310 = v330;
    else
        if v17 ~= v330 then
            u16 = nil;
        end;

        if InventoryController:GetAttribute("Open") then
            if v306 and v306.Parent then
                v310 = v306;
            else
                v310 = nil;
            end;
        elseif u16 and u16.Parent then
            v310 = u16;
        end;
    end;

    local v331;

    if v330 or InventoryController:GetAttribute("Open") then
        v331 = v310;
    else
        local v332 = script_Parent:FindFirstChild("Head") or script_Parent.PrimaryPart;
        local v333 = Bases and Bases:FindFirstChild("Loners");

        if v332 and v333 then
            local v334 = nil;
            v331 = nil;

            for _, v in ipairs(v13) do
                local v335 = v333:FindFirstChild(v);
                local v336 = BenchInfo[v] and BenchInfo[v].InteractDistance;

                if v335 and v336 then
                    local v337 = v;

                    for _, child in ipairs(v335:GetChildren()) do
                        if child:IsA("Model") and child.Name == v337 then
                            local v338 = child:FindFirstChild("Head") or (child:FindFirstChild("UpperTorso") or child:FindFirstChild("RootPart"));

                            if v338 then
                                local Magnitude = (v338.Position - v332.Position).Magnitude;

                                if Magnitude <= v336 and (not v334 or Magnitude < v334) then
                                    v331 = child;
                                    v334 = Magnitude;
                                end;
                            end;
                        end;
                    end;
                end;
            end;

            if not v331 then
                v331 = v310;
            end;
        else
            v331 = v310;
        end;
    end;

    if v331 then
        local PrimaryPart = script_Parent.PrimaryPart;

        if PrimaryPart and (not v331:IsA("Model") or v331.PrimaryPart) then
            local v339 = BenchInfo[v331.Name];
            local v340 = v309 and 10 or (v339 and v331.Parent ~= Drops and v339.InteractDistance or script:GetAttribute((v331:IsDescendantOf(Animals) and "Animal" or "Default") .. "Distance"));
            local v341 = v331:IsA("Terrain") and u28 or v331.PrimaryPart.Position;
            local Position = PrimaryPart.Position;

            if v339 and v339.Type == "NPC" then
                local v342 = v331:FindFirstChild("Head") or (v331:FindFirstChild("UpperTorso") or v331:FindFirstChild("RootPart"));

                if v342 then
                    v341 = v342.Position;
                end;

                local Head = script_Parent:FindFirstChild("Head");

                if Head then
                    Position = Head.Position;
                end;
            end;

            v305 = NumberUtil:IsWithin(v341, Position, v340);
        end;
    end;

    if v305 then
        u15 = v331;
    else
        u15 = nil;
    end;

    if u15 ~= v306 then
        script:SetAttribute("HasInteractAction", u168() ~= nil);
        script:SetAttribute("InteractAction", "");
        script:SetAttribute("InteractKind", "");
        script:SetAttribute("InteractOptions", false);
        script:SetAttribute("HammerOptions", false);
        TweenUtil:Tween(Hover, "ImageTransparency", 1, 0.3, "Quart", "In");
        TweenUtil:Tween(Hover.Action, "TextTransparency", 1, 0.3, "Quart", "In");
        Interaction.Visible = false;

        if v306 and v306.Parent then
            local SelectedHighlight = v306:FindFirstChild("SelectedHighlight");
            v306:GetAttribute("Stability");

            if SelectedHighlight then
                SelectedHighlight.DepthMode = Enum.HighlightDepthMode.Occluded;
                SelectedHighlight:SetAttribute("Vis", false);
                TweenUtil:Tween(SelectedHighlight, { "FillTransparency", "OutlineTransparency" }, { 1, 1 }, 0.3, "Quart", "In");
                task.delay(0.31, function() -- Line: 2094
                    -- upvalues: SelectedHighlight (copy)
                    if not (SelectedHighlight and (SelectedHighlight.Parent and not SelectedHighlight:GetAttribute("Vis"))) then
                        return;
                    end;

                    SelectedHighlight:Destroy();
                end);
            end;

            local Info2 = v306:FindFirstChild("Info");

            if Info2 then
                for i, v in pairs(v22) do
                    local v343 = Info2:FindFirstChild(i, true);

                    if v343 then
                        TweenUtil:Tween(v343, v.Properties, table.create(#v.Values, 1), 0.3, "Quart", "In");
                    end;
                end;

                TweenUtil:Tween(Info2, "StudsOffset", Info2:GetAttribute("OrigOffset") or Vector3.new(), 0.3, "Quart", "In");
                task.delay(0.31, function() -- Line: 2107
                    -- upvalues: Info2 (copy)
                    if not (Info2 and (Info2.Parent and (Info2:FindFirstChild("NameLabel") and Info2.NameLabel.TextTransparency >= 0.99))) then
                        return;
                    end;

                    Info2:Destroy();
                end);
            end;

            v188(v303, v306);
        end;

        if not u15 then
            PowerThroughput.Visible = false;
        end;
    end;

    if u15 then
        if u15:IsA("Terrain") or v309 then
            local v344 = u106 and "   " or (MobileModule.IsTouch() and "" or "[E] ");
            local v345 = v309 and "DIG UP PILE" or "DRINK WATER";
            u176.Set(Hover.Action, "Text", v308 and "SALT WATER" or v344 .. v345);
            u176.Attr("InteractAction", v308 and "" or v345);
            u176.Attr("InteractKind", v309 and "Dig" or "");
            u176.Attr("InteractOptions", false);
            u176.Attr("HammerOptions", false);
            u176.Set(Hover, "Image", script:GetAttribute((v308 and "Unavailable" or "Default") .. "DotImage"));
            local v346 = u106 and not v308 and not (InventoryController:GetAttribute("Open") or WheelController:GetAttribute("Open")) and not Codelock.Visible;
            u176.Set(Interaction, "Visible", v346);

            if v346 then
                u176.Set(Interaction.xtra.ImageLabel, "Image", GamepadIconModule.GetSettingIcon("Gamepad", "Interact/Reload"));
                u176.Set(Interaction.xtra, "Text", " - " .. v345);
            end;

            if v306 ~= u15 then
                TweenUtil:Tween(Hover, "ImageTransparency", 0, 0.2, "Quart", "Out");
                TweenUtil:Tween(Hover.Action, "TextTransparency", 0, 0.2, "Quart", "Out");
            end;
        else
            local v347 = BenchInfo[u15.Name];
            local v348;

            if u15 == nil then
                v348 = false;
            else
                v348 = u15.Parent == Drops;
            end;

            local v349;

            if u15 == nil then
                v349 = false;
            else
                v349 = u15.Parent == Plants;
            end;

            local v350;

            if u15 == nil then
                v350 = false;
            else
                v350 = u15.Parent == Animals;
            end;

            local v351;

            if u15 == nil then
                v351 = false;
            else
                v351 = Players:GetPlayerFromCharacter(u15) and not v350;
            end;

            local v352;

            if u15 == nil then
                v352 = false;
            else
                v352 = v348 and Vector3.new() or (v347 and v347.GuiOffset or Vector3.new());
            end;

            local Info2 = u15:FindFirstChild("Info");
            local Attribute = u15:GetAttribute("Health");
            local Attribute2 = u15:GetAttribute("MaxHealth");

            if u15:GetAttribute("PlayerCorpse") then
                local v353 = u15:GetAttribute("HarvestLeft") or 1;
                local v354 = math.clamp(v353, 0, 1) * 100;
                Attribute = math.ceil(v354);
                Attribute2 = 100;
            end;

            local Attribute3 = u15:GetAttribute("Stability");
            local Attribute4 = u15:GetAttribute("StabilityLoss");
            local SelectedHighlight = u15:FindFirstChild("SelectedHighlight");
            local Humanoid2 = u15:FindFirstChild("Humanoid");
            local v355 = not v351 and Humanoid2;
            local v356 = u176.Cabinet(u15, u15.PrimaryPart.Position);
            local v357;

            if v356 then
                v357 = v356:GetAttribute("Monument");

                if not v357 then
                    local ClientInfo = ActiveBenchModule.GetClientInfo(v356);

                    if ClientInfo == nil then
                        v357 = false;
                    else
                        v357 = ClientInfo.Access == false;
                    end;
                end;
            else
                v357 = nil;
            end;

            if not v350 then
                if u15.Name == "Wall Block" then
                    v350 = true;
                elseif v347 then
                    v350 = v347.DisplayHealthOnly and not (v302 or v348);
                else
                    v350 = v347;
                end;
            end;

            local v358;

            if Attribute3 then
                if v302 then
                    if u15.Name == "Wall Block" then
                        v358 = false;
                    else
                        v358 = not v357;
                    end;
                else
                    v358 = v302;
                end;
            else
                v358 = Attribute3;
            end;

            local v359;

            if v347 then
                v359 = v347.Type == "BasePart";
            else
                v359 = v347;
            end;

            local v360;

            if v359 then
                if v358 then
                    v360 = u15:GetAttribute("DamageType") ~= "Steel";
                else
                    v360 = v358;
                end;
            else
                v360 = v359;
            end;

            if v306 ~= u15 then
                TweenUtil:Tween(Hover, "ImageTransparency", 0, 0.2, "Quart", "Out");
                TweenUtil:Tween(Hover.Action, "TextTransparency", 1, 0.3, "Quart", "In");

                if not SelectedHighlight then
                    SelectedHighlight = VFX_STORAGE.Highlight:Clone();
                    SelectedHighlight.Name = "SelectedHighlight";
                    SelectedHighlight.OutlineColor = Color3.new(1, 1, 1);
                    SelectedHighlight.OutlineTransparency = 1;
                    SelectedHighlight.Parent = u15;
                end;

                if not Info2 then
                    Info2 = Info:Clone();

                    for i, v in pairs(v22) do
                        local v361 = Info2:FindFirstChild(i, true);

                        if v361 then
                            for _, v2 in pairs(v.Properties) do
                                v361[v2] = 1;
                            end;
                        end;
                    end;

                    Info2.StudsOffset = v352 - Vector3.new(0, 2, 0);
                    Info2:SetAttribute("OrigOffset", Info2.StudsOffset);
                    Info2.Parent = u15;
                end;

                if Info2 then
                    for i, v in pairs(v22) do
                        local v362 = Info2:FindFirstChild(i, true);

                        if v362 then
                            TweenUtil:Tween(v362, v.Properties, v.Values, 0.3, "Quart", "Out");
                        end;
                    end;

                    TweenUtil:Tween(Info2, "StudsOffset", v352, 0.2, "Quart", "Out");
                end;
            end;

            if SelectedHighlight then
                local v363 = u15;

                if u15:GetAttribute("PlayerCorpse") then
                    local LocalRagdolls = VFX_PARTS:FindFirstChild("LocalRagdolls");

                    for _, v in LocalRagdolls and LocalRagdolls:GetChildren() or {} do
                        local SourceCorpse = v:FindFirstChild("SourceCorpse");

                        if SourceCorpse and SourceCorpse.Value == u15 then
                            v363 = v;
                        end;
                    end;
                end;

                u176.Set(SelectedHighlight, "Adornee", v363);
                u176.Set(SelectedHighlight, "DepthMode", Enum.HighlightDepthMode[v348 and "AlwaysOnTop" or "Occluded"]);
                local Attribute5 = SelectedHighlight:GetAttribute("Vis");

                if v350 or v351 then
                    if Attribute5 then
                        SelectedHighlight:SetAttribute("Vis", false);
                        TweenUtil:Tween(SelectedHighlight, { "FillTransparency", "OutlineTransparency" }, { 1, 1 }, 0.3, "Quart", "In");
                    end;
                elseif not Attribute5 then
                    SelectedHighlight:SetAttribute("Vis", true);
                    TweenUtil:Tween(SelectedHighlight, { "FillTransparency", "OutlineTransparency" }, { 0.7, 0 }, 0.2, "Quart", "Out");
                end;

                local Attribute6 = u15:GetAttribute("LastDamaged");
                local v364 = (Values.ServerTick.Value - (Attribute6 or 0) >= 60 or not v302) and Color3.new(1, 1, 1) or script:GetAttribute("DamagedBenchOutlineColor");

                if ElectricityController:GetAttribute("Placing") then
                    if shared.CachedElectricalBenchNames[u15.Name] then
                        v364 = Color3.fromRGB(63, 194, 46);
                    else
                        v364 = Color3.fromRGB(194, 40, 50);
                    end;
                end;

                u176.Set(SelectedHighlight, "FillColor", v364);
                u176.Set(SelectedHighlight, "OutlineColor", v364);
            end;

            if Info2 then
                u176.Set(Hover, "Image", script:GetAttribute((u15:GetAttribute("Occupied") and "Unavailable" or "Default") .. "DotImage"));
                local Attribute5 = u15:GetAttribute("BreakLocked");
                local v365, v366 = (v347 and (v347.ClientFunction or function() -- Line: 2248
                end) or function() -- Line: 2248
                end)(u15);
                local v367 = v365 or u15:GetAttribute("FirstAction");
                local v368 = v366 or (u15:GetAttribute("TotalActions") or 0);

                if v347 then
                    if v368 <= 0 and v347.Type ~= "BasePart" then
                        if v347.PickupBehavior == true then
                            v302 = true;
                        elseif v347.PickupBehavior ~= "HammerOnly" then
                            v302 = false;
                        end;
                    else
                        v302 = false;
                    end;
                else
                    v302 = v347;
                end;

                local v369;

                if v348 then
                    v369 = u15:FindFirstChild("Item");
                else
                    v369 = v348;
                end;

                if v369 then
                    v369 = u176.Item(v369.Value);
                end;

                local v370;

                if u15:GetAttribute("Armed") == true then
                    v370 = "";
                elseif v351 then
                    v370 = Humanoid2 and Humanoid2:GetAttribute("Downed") and "LOOT / HOLD: REVIVE" or "INVITE TO TEAM";
                else
                    v370 = v358 and "REPAIR" or ((v348 or v302) and "PICK UP" or (v349 and "HARVEST" or (v367 or ""):upper()));
                end;

                u176.Set(Info2.NameLabel, "Text", (v350 or v351) and "" or (u15.Name:find(" Trophy") and "BONE TROPHY" or u15.Name:gsub("Locked ", Attribute5 == false and "Unlocked " or "Locked "):upper()) .. (v369 and (v369.Amount or 0) > 1 and (" x" .. NumberUtil:FormatNumber(v369.Amount) or "") or ""));
                local _, v371 = u88(u15);
                local v372 = v371 or v370;
                local v373 = u106 and v360 and "UPGRADE" or v372;
                local v374 = u106 and "   " or (MobileModule.IsTouch() and not Attribute5 and "" or "<font color=\"rgb(176, 176, 176)\">" .. "[" .. (Attribute5 and "BREAK OPEN TO VIEW CONTENTS" or (Attribute3 and "MB1" or v297)) .. "]</font>");
                u176.Set(Info2.Action, "Text", v374 .. (Attribute5 and "" or (v374 == "" and "" or " ") .. v373));
                local GamepadImage = Info2.Action:FindFirstChild("GamepadImage");

                if GamepadImage then
                    if v359 and u106 then
                        u176.Set(GamepadImage, "Visible", v360 and true or false);

                        if v360 then
                            u176.Set(GamepadImage, "Image", GamepadIconModule.GetSettingIcon("Gamepad", "Change Building"));
                        end;
                    else
                        u176.Set(GamepadImage, "Visible", u106);
                    end;
                end;

                local v375;

                if v373 == "" then
                    v375 = false;
                else
                    local v376;

                    if v359 then
                        v376 = u106 and not v360;
                    else
                        v376 = v359;
                    end;

                    v375 = not v376;
                end;

                u176.Set(Info2.Action, "Visible", v375);
                u176.Attr("InteractAction", (not Info2.Action.Visible or (Attribute5 or (Attribute3 or not v373))) and "" or v373);
                local v377;

                if v347 then
                    v377 = v347.Type;
                else
                    v377 = v347;
                end;

                u176.Attr("InteractKind", v377 == "Door" and "Door" or ((v377 == "Container" or v377 == "LockedContainer") and ((v348 or v302) and "" or "Crate") or ""));

                if u106 or MobileModule.IsTouch() then
                    u176.Set(Info2.Options, "Text", v358 and not v359 and "HOLD FOR MORE OPTIONS" or (v368 > 1 and "HOLD FOR MORE OPTIONS" or ""));
                else
                    u176.Set(Info2.Options, "Text", v358 and `HOLD [{v298}] FOR MORE OPTIONS` or (v368 > 1 and (`HOLD [{v297}] FOR MORE OPTIONS` or "") or ""));
                end;

                u176.Attr("InteractOptions", v368 > 1);
                u176.Attr("HammerOptions", v358 and v359 and true or false);
                local v378 = u106 and not (InventoryController:GetAttribute("Open") or WheelController:GetAttribute("Open") or (script:GetAttribute("Dialog") or Codelock.Visible));

                if v378 then
                    if not (v359 and v360) then
                        v360 = not v359 and v372 ~= "";
                    end;
                else
                    v360 = v378;
                end;

                u176.Set(Interaction, "Visible", v360);

                if v360 then
                    u176.Set(Interaction.xtra.ImageLabel, "Image", GamepadIconModule.GetSettingIcon("Gamepad", v359 and "Change Building" or "Interact/Reload"));
                    u176.Set(Interaction.xtra, "Text", " - " .. (v359 and "UPGRADE" or v372));
                end;

                local v379, _, v380 = u88(u15);
                local Set = u176.Set;
                local Bar = Info2.Bar;
                local v381;

                if (v355 == nil or (v355 == false or u15:GetAttribute("BenchName"))) and (Attribute == nil or (Attribute2 == nil or Attribute2 <= 0)) or u15.Name == "Sleeper" then
                    v381 = false;
                else
                    local v382;

                    if v379 == nil then
                        v382 = false;
                    else
                        v382 = (v379:sub(1, 6) == "Engine" or v379:sub(1, 5) == "Seat:") and true or v379:sub(1, 5) == "Open:";
                    end;

                    v381 = not v382;
                end;

                Set(Bar, "Visible", v381);
                u176.Set(Info2, "Adornee", v380 or (u15:FindFirstChild("Door") and u15.Door.PrimaryPart or u15.PrimaryPart));

                if Info2.Bar.Visible then
                    local v383 = Attribute or (v355 and (v355.Health or 0) or 0);
                    local v384 = Attribute2 or (v355 and v355.MaxHealth or 0);

                    if v384 ~= 0 then
                        u176.Set(Info2.Bar.StatLabel, "Text", NumberUtil:FormatNumber((math.ceil(v383))) .. "/" .. NumberUtil:FormatNumber((math.floor(v384))));
                        u176.Set(Info2.Bar.Fill, "Size", UDim2.new(v383 / v384, 0, 1, 0));
                        local Set2 = u176.Set;
                        local StabilityLabel = Info2.Bar.StabilityLabel;
                        local v385;

                        if Attribute3 and Attribute4 then
                            local v386 = math.clamp(Attribute3 - Attribute4, 0, 1) * 100;
                            v385 = math.ceil(v386) .. "% STABLE" or "";
                        else
                            v385 = "";
                        end;

                        Set2(StabilityLabel, "Text", v385);
                    end;
                end;
            end;

            v188(v303, u15, not v357 and v304);

            if shared.CachedConnections[u15] and shared.CachedConnections[u15].PowerThroughput then
                u176.Set(PowerThroughput, "Text", "POWER THROUGHPUT: " .. shared.CachedConnections[u15].PowerThroughput .. (not (v347 and v347.RequiredPower) and "" or "/" .. tostring(v347.RequiredPower)));
                u176.Set(PowerThroughput, "Visible", true);
            end;
        end;
    end;

    v17 = v330;
end;