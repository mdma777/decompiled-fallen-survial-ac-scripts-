-- Players.Togglewidget0157.PlayerScripts.WaterFX
-- Decompiled with Potassium's decompiler.

local Players = game:GetService("Players");
local ReplicatedStorage = game:GetService("ReplicatedStorage");
local SettingsModule = require(ReplicatedStorage:WaitForChild("Modules"):WaitForChild("SettingsModule"));
local workspace_CurrentCamera = workspace.CurrentCamera;
local workspace_Terrain = workspace.Terrain;
local VFX = workspace:WaitForChild("VFX");
local WaterSplash = ReplicatedStorage:WaitForChild("VFX"):WaitForChild("WaterSplash");
local Water = Enum.Material.Water;
local math_floor = math.floor;
local math_clamp = math.clamp;
local RaycastParams_new_ret = RaycastParams.new();
RaycastParams_new_ret.FilterType = Enum.RaycastFilterType.Exclude;
RaycastParams_new_ret.IgnoreWater = true;
RaycastParams_new_ret.RespectCanCollide = true;
task.spawn(function() -- Line: 113
    -- upvalues: WaterSplash (copy)
    pcall(function() -- Line: 114
        -- upvalues: WaterSplash (ref)
        local v1 = { WaterSplash };
        game:GetService("ContentProvider"):PreloadAsync(v1);
    end);
end);

local function stopStroke(p2) -- Line: 119
    local Stroke = p2.Part:FindFirstChild("Stroke");

    if Stroke and Stroke.Playing then
        Stroke:Stop();
    end;
end;

local function surfaceAt(p3: vector) -- Line: 35
    -- upvalues: math_floor (copy), workspace_Terrain (copy), Water (copy), math_clamp (copy)
    local v4 = math_floor(p3.X / 4) * 4;
    local v5 = math_floor(p3.Z / 4) * 4;
    local v6 = math_floor((p3.Y - 8) / 4) * 4;
    local v7, v8 = workspace_Terrain:ReadVoxels(Region3.new(Vector3.new(v4, v6, v5), (Vector3.new(v4 + 4, v6 + 16, v5 + 4))), 4);
    local v9 = v7[1];
    local v10 = v8[1];

    if not v9 then
        return nil;
    end;

    local v11 = p3.Y - 3.4;
    local v12 = false;
    local v13 = nil;

    for i = 1, #v9 do
        local v14 = v6 + (i - 1) * 4;
        local v15;

        if v9[i][1] == Water and v11 < v14 + 4 then
            v13 = v14 + math_clamp(v10[i][1], 0, 1) * 4;
            v15 = i;
            v12 = true;
        else
            if v12 then
                break;
            end;

            v15 = i;
        end;
    end;

    if v12 and v9[#v9][1] == Water then
        return nil;
    end;

    return v13;
end;

local v16 = {};

local function plungeSplash(p17: vector, p18: number, p19: number, p20: boolean) -- Line: 91
    -- upvalues: WaterSplash (copy), VFX (copy), math_clamp (copy), math_floor (copy)
    local u21 = WaterSplash:Clone();
    u21.CFrame = CFrame.new(p17.X, p18 + 0.05, p17.Z);
    u21.Parent = VFX;
    local v22 = math_clamp((p19 - 6) / 24, 0, 1);

    if p20 then
        u21.Crown:Emit(math_floor(v22 * 4) + 3);
        u21.Foam:Emit(math_floor(v22 * 2) + 2);
    end;

    local Plunge = u21:FindFirstChild("Plunge");

    if Plunge then
        Plunge.PlaybackSpeed = 1.08 - v22 * 0.12 + (math.random() - 0.5) * 0.06;
        Plunge.Volume = v22 * 0.4 + 0.55;
        Plunge:Play();
    end;

    task.delay(4, function() -- Line: 106
        -- upvalues: u21 (copy)
        u21:Destroy();
    end);
end;

local v23 = {};

local function plungeSurface(p24: vector) -- Line: 67
    -- upvalues: math_floor (copy), workspace_Terrain (copy), Water (copy), math_clamp (copy)
    local v25 = math_floor(p24.X / 4) * 4;
    local v26 = math_floor(p24.Z / 4) * 4;
    local v27 = math_floor((p24.Y - 8) / 4) * 4;
    local v28, v29 = workspace_Terrain:ReadVoxels(Region3.new(Vector3.new(v25, v27, v26), (Vector3.new(v25 + 4, v27 + 48, v26 + 4))), 4);
    local v30 = v28[1];
    local v31 = v29[1];

    if not v30 then
        return nil, false;
    end;

    local v32 = p24.Y - 3.4;
    local v33 = false;
    local v34 = nil;

    for i = 1, #v30 do
        local v35 = v27 + (i - 1) * 4;
        local v36;

        if v30[i][1] == Water and v32 < v35 + 4 then
            v34 = v35 + math_clamp(v31[i][1], 0, 1) * 4;
            v36 = i;
            v33 = true;
        else
            if v33 then
                break;
            end;

            v36 = i;
        end;
    end;

    return v34, v33;
end;

local v37 = {};

while true do
    task.wait(0.1);
    local os_clock_ret = os.clock();
    local Position = workspace_CurrentCamera.CFrame.Position;
    local v38 = SettingsModule.GetSetting("Graphics", "Impacts") ~= false;
    local v39 = {};

    for _, v in Players:GetPlayers() do
        local Character = v.Character;
        local v40;

        if Character then
            v40 = Character:FindFirstChild("HumanoidRootPart");
        else
            v40 = Character;
        end;

        if v40 and (v40.Position - Position).Magnitude <= 90 then
            local Y = v40.AssemblyLinearVelocity.Y;
            local Position2 = v40.Position;
            local v41 = v23[Character];

            if not v41 then
                v41 = {
                    Above = false,
                    Top = Position2.Y
                };
                v23[Character] = v41;
            end;

            if Y > -2 then
                v41.Top = Position2.Y;
                v41.Above = false;
            elseif Y < -5 then
                v41.Top = math.max(v41.Top, Position2.Y);
                local v42 = plungeSurface(Position2);

                if v42 and Position2.Y - 3.1 <= v42 + 0.4 then
                    if v41.Above then
                        v41.Above = false;
                        local v43 = v41.Top - 3.1 - v42;

                        if v43 >= 6 and (os_clock_ret - (v37[Character] or 0) > 1.5 and Position2.Y + 1.6 >= v42 - 14) then
                            v37[Character] = os_clock_ret;
                            plungeSplash(Position2, v42, v43, v38);
                        end;
                    end;
                else
                    v41.Above = true;
                end;
            end;
        end;
    end;

    for i in v37 do
        if not i.Parent then
            v37[i] = nil;
        end;
    end;

    for i in v23 do
        if not i.Parent then
            v23[i] = nil;
        end;
    end;

    if v38 then
        for _, v in Players:GetPlayers() do
            local Character = v.Character;
            local v44;

            if Character then
                v44 = Character:FindFirstChild("HumanoidRootPart");
            else
                v44 = Character;
            end;

            local v45;

            if Character then
                v45 = Character:FindFirstChildOfClass("Humanoid");
            else
                v45 = Character;
            end;

            if v44 and (v45 and (v45.Health > 0 and (not v45.SeatPart and (v44.Position - Position).Magnitude <= 90))) then
                local Position2 = v44.Position;
                local AssemblyLinearVelocity = v44.AssemblyLinearVelocity;
                local Vector3_new_ret = Vector3.new(AssemblyLinearVelocity.X, 0, AssemblyLinearVelocity.Z);
                local Magnitude = Vector3_new_ret.Magnitude;

                if Magnitude >= 2 then
                    local v46 = surfaceAt(Position2);

                    if v46 then
                        local v47 = v46 - (Position2.Y - 3.1);
                        local v48 = v16[Character];

                        if not v48 then
                            v48 = {
                                Next = 0,
                                Side = 1,
                                Part = WaterSplash:Clone()
                            };
                            v48.Part.Parent = VFX;
                            v16[Character] = v48;
                        end;

                        v39[Character] = true;
                        local Part = v48.Part;
                        local Unit = Vector3_new_ret.Unit;
                        local v49;

                        if v47 > 0.1 and v47 < 3.6 then
                            RaycastParams_new_ret.FilterDescendantsInstances = { Character, VFX };
                            local v50 = workspace_Terrain.Parent:Raycast(Position2, Vector3.new(0, -4.2, 0), RaycastParams_new_ret);

                            if v50 == nil then
                                v49 = false;
                            else
                                v49 = Position2.Y - 3.1 - v50.Position.Y < 0.7;
                            end;
                        else
                            v49 = false;
                        end;

                        if v49 and Magnitude > 4 then
                            local Stroke = v48.Part:FindFirstChild("Stroke");

                            if Stroke and Stroke.Playing then
                                Stroke:Stop();
                            end;

                            if v48.Next <= os_clock_ret then
                                v48.Next = os_clock_ret + (Magnitude > 14 and 0.17 or 0.28);
                                v48.Side = -v48.Side;
                                local v51 = Unit:Cross(Vector3.new(0, 1, 0)) * 0.45 * v48.Side;
                                Part.CFrame = CFrame.new(Vector3.new(Position2.X, v46 + 0.05, Position2.Z) + Unit * 0.6 + v51);
                                local v52 = math_clamp(Magnitude / 18, 0.3, 1) * math_clamp(v47 / 1.5, 0.4, 1.3);
                                Part.Crown:Emit(v52 > 0.6 and 2 or 1);

                                if v47 > 0.6 then
                                    Part.Foam:Emit(1);
                                end;
                            end;
                        elseif v49 or (v47 <= 0.1 or (not Character:FindFirstChild("Head") or v46 >= Character.Head.Position.Y + 0.4)) then
                            local Stroke = v48.Part:FindFirstChild("Stroke");

                            if Stroke and Stroke.Playing then
                                Stroke:Stop();
                            end;
                        else
                            if v48.Next <= os_clock_ret then
                                v48.Next = os_clock_ret + 0.42;
                                v48.Side = -v48.Side;
                                local LookVector = v44.CFrame.LookVector;
                                local Vector3_new_ret2 = Vector3.new(LookVector.X, 0, LookVector.Z);

                                if Vector3_new_ret2.Magnitude > 0.05 then
                                    Unit = Vector3_new_ret2.Unit or Unit;
                                end;

                                local v53 = Unit:Cross(Vector3.new(0, 1, 0)) * 0.35 * v48.Side;
                                Part.CFrame = CFrame.new(Vector3.new(Position2.X, v46 + 0.05, Position2.Z) - Unit * 2.6 + v53);
                                Part.Crown:Emit(1);
                                Part.Foam:Emit(1);
                            end;

                            local Stroke = Part:FindFirstChild("Stroke");

                            if Stroke then
                                local v54 = (Position2 - Position).Magnitude <= 40;

                                if v54 and not Stroke.Playing then
                                    Stroke.PlaybackSpeed = 0.95 + math.random() * 0.1;
                                    Stroke.TimePosition = math.random() * math.max(Stroke.TimeLength - 0.5, 0);
                                    Stroke:Play();
                                elseif not v54 and Stroke.Playing then
                                    Stroke:Stop();
                                end;

                                Stroke.Volume = math_clamp(Magnitude / 10, 0, 1) * 0.25 + 0.3;
                            end;
                        end;
                    end;
                end;
            end;
        end;
    end;

    for i, v in v16 do
        if v39[i] then
            v.Gone = nil;
        else
            local Stroke = v.Part:FindFirstChild("Stroke");

            if Stroke and Stroke.Playing then
                Stroke:Stop();
            end;

            v.Gone = v.Gone or os_clock_ret;

            if os_clock_ret - v.Gone > 1.2 or not i.Parent then
                v.Part:Destroy();
                v16[i] = nil;
            end;
        end;
    end;
end;