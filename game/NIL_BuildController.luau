-- NIL.BuildController
-- Decompiled with Potassium's decompiler.

local ReplicatedStorage = game:GetService("ReplicatedStorage");
local RunService = game:GetService("RunService");
local Players = game:GetService("Players");
local UserInputService = game:GetService("UserInputService");
local Modules = ReplicatedStorage:WaitForChild("Modules");
local Benches = ReplicatedStorage:WaitForChild("Benches");
local Values = ReplicatedStorage:WaitForChild("Values");
local Bases = workspace:WaitForChild("Bases");
local VFX = workspace:WaitForChild("VFX");
local Benches2 = VFX:WaitForChild("Benches");
local LocalPlayer = Players.LocalPlayer;
local script_Parent = script.Parent;
local Humanoid = script_Parent:WaitForChild("Humanoid");
local workspace_CurrentCamera = workspace.CurrentCamera;
local InventoryController = script_Parent:WaitForChild("InventoryController");
local WheelController = script_Parent:WaitForChild("WheelController");
local CameraController = script_Parent:WaitForChild("CameraController");
local InteractController = script_Parent:WaitForChild("InteractController");
local EquipController = script_Parent:WaitForChild("EquipController");
local PreferredInputController = LocalPlayer:WaitForChild("PlayerScripts"):WaitForChild("PreferredInputController");

local function _() -- Line: 38
    -- upvalues: PreferredInputController (copy)
    local v1 = PreferredInputController and PreferredInputController:GetAttribute("PreferredInput") == "Gamepad";

    return v1;
end;

local NumberUtil = require(Modules:WaitForChild("NumberUtil"));
local RaycastUtil = require(Modules:WaitForChild("RaycastUtil"));
local Items = require(Modules:WaitForChild("Items"));
local BenchInfo = require(Modules:WaitForChild("BenchInfo"));
local RecipeModule = require(Modules:WaitForChild("RecipeModule"));
local BasePartInfo = require(Modules:WaitForChild("BasePartInfo"));
local SettingsModule = require(Modules:WaitForChild("SettingsModule"));
local AssetContainer = require(Modules:WaitForChild("AssetContainer"));
local ActiveBenchModule = require(Modules:WaitForChild("ActiveBenchModule"));
local u2 = AssetContainer();
local EquipBench = script:WaitForChild("EquipBench");
local Build = ReplicatedStorage:WaitForChild("ClientSignals"):WaitForChild("Build");
local u3 = {
    Twig = { "Wood", "Stone", "Metal", "Steel" },
    Wood = { "Stone", "Metal", "Steel" },
    Stone = { "Metal", "Steel" },
    Metal = { "Steel" },
    Steel = {}
};
local u4 = nil;
local u5 = nil;
local u6 = nil;
local u7 = nil;
local u8 = nil;
local u9 = nil;
local u10 = nil;
local u11 = nil;
local u12 = false;
local u13 = 0;
local CFrame_new_ret = CFrame.new();
local u14 = 0;
local u15 = "Foundation";
local u16 = nil;
local u17 = nil;
local u18 = {};
local u19 = nil;
local u20 = nil;
local u21 = {};
local u22 = false;
local u23 = true;
local u24 = 0;
local u25 = nil;
local u26 = {};
local u27 = false;

local function _(p28) -- Line: 102
    -- upvalues: InventoryController (copy)
    local v29 = InventoryController.Fetch:Invoke();

    if not v29 then
        return;
    end;

    local Toolbar = v29.Toolbar;

    if Toolbar then
        local v30 = Toolbar[p28 or script:GetAttribute("Equipped")];

        if v30 == nil then
            v30 = false;
        elseif v30 == 0 then
            v30 = false;
        end;

        return v30;
    end;
end;

local function u35() -- Line: 111
    -- upvalues: u12 (ref), u4 (ref), u10 (ref), InventoryController (copy), u11 (ref), u20 (ref), u9 (ref), u22 (ref), u21 (ref), u14 (ref), u24 (ref), u2 (copy), u15 (ref)
    if not (u12 and (u4 and (u4.Parent and u10))) then
        return;
    end;

    local v31 = InventoryController.Fetch:Invoke();
    local v32;

    if v31 then
        local Toolbar = v31.Toolbar;

        if Toolbar then
            v32 = Toolbar[script:GetAttribute("Equipped")];

            if v32 == nil then
                v32 = false;
            elseif v32 == 0 then
                v32 = false;
            end;
        else
            v32 = nil;
        end;
    else
        v32 = nil;
    end;

    if not (v32 and v32.ID) then
        return;
    end;

    if u11 == false then
        return;
    end;

    local v33;

    if v32.ID == 30 then
        v33 = u20 or "none";
    else
        v33 = u20 or (u9 or "none");
    end;

    local v34 = u22;

    if u21.Index and u14 % 2 == 1 then
        v34 = not v34;
    end;

    if v32.ID == 190 then
        u14 = u14 % 3 == 2 and 1 or (u14 % 3 == 1 and 2 or u14 % 3);
    end;

    if tick() - u24 < 0.05 then
        return;
    end;

    u24 = tick();
    u2("Fire", "\190\1\170\166\166\2\128\169mg\208o*5\192a\199\19w\135", "\178\182\251\127\161\17\1\223>*\202\219\141\203#?*=-\19", v33, u4.PrimaryPart.CFrame, u14, u15, u21.Index or 0, v34);
end;

local u36 = {};
local u37 = setmetatable({}, {
    __mode = "k"
});
local u38 = setmetatable({}, {
    __mode = "k"
});
local u39 = setmetatable({}, {
    __mode = "k"
});
local u40 = false;
local u41 = false;
local u42 = 0;
local u43 = {};
local u44 = nil;

local function u53(p45) -- Line: 158
    -- upvalues: u43 (copy), BenchInfo (copy)
    local v46 = u43[p45];

    if v46 then
        return v46;
    end;

    local v47 = BenchInfo[p45];

    if not v47 then
        return;
    end;

    local SnapPoints = v47.SnapPoints;

    if SnapPoints then
        local v48 = {};

        for i, v in pairs(SnapPoints) do
            if not v.Unsnappable then
                local AttachmentIndex = v.AttachmentIndex;
                local v49 = v;
                local v50 = i;

                for _, v2 in pairs(v.BenchNames) do
                    local v51 = v48[v2];

                    if not v51 then
                        v51 = {};
                        v48[v2] = v51;
                    end;

                    local v52 = v51[AttachmentIndex];

                    if not v52 then
                        v52 = {};
                        v51[AttachmentIndex] = v52;
                    end;

                    table.insert(v52, {
                        Index = v50,
                        SnapTable = v49
                    });
                end;
            end;
        end;

        u43[p45] = v48;

        return v48;
    end;
end;

local function _(p54, p55) -- Line: 192
    -- upvalues: NumberUtil (copy)
    local v56 = p54:FindFirstChild("Base Cabinet");

    if v56 then
        v56 = v56:FindFirstChild("Base Cabinet");
    end;

    if v56 then
        v56 = not NumberUtil:IsWithin(v56:GetPivot().Position, p55, 750);
    end;

    return not v56;
end;

local function u61(p57, p58) -- Line: 199
    local v59 = nil;

    for i, v in pairs(p58) do
        local v60 = p57:FindFirstChild("Connection" .. i);

        if not (v60 and (v60.Value and v60.Value.Parent)) then
            for _, v2 in pairs(v) do
                v59 = v59 or {};

                if v59[v2.Index] == nil then
                    v59[v2.Index] = p57.CFrame * v2.SnapTable.Offset;
                end;
            end;
        end;
    end;

    return v59;
end;

local function u70() -- Line: 215
    -- upvalues: u19 (ref), u53 (copy), u16 (ref), u37 (copy), u36 (ref), Bases (copy), NumberUtil (copy), u18 (ref), u61 (copy), u41 (ref), u44 (ref)
    local v62 = u19;
    local v63 = u53(u16);

    if not (v62 and v63) then
        return;
    end;

    local v64 = {};

    for i in pairs(u37) do
        table.insert(v64, i);
    end;

    for i in pairs(u36) do
        if not u37[i] then
            table.insert(v64, i);
        end;
    end;

    local v65 = {};

    for i, v in ipairs(v64) do
        u37[v] = nil;
        local Parent = v.Parent;
        local v66;

        if Parent then
            v66 = Parent.Parent;
        else
            v66 = Parent;
        end;

        if Parent then
            Parent = v63[Parent.Name];
        end;

        local v67;

        if Parent then
            v67 = v.PrimaryPart;
        else
            v67 = Parent;
        end;

        local v68;

        if v67 and (v66 and (v66.Parent == Bases and v66.Name ~= "Loners")) then
            if v65[v66] == nil then
                local v69 = v66:FindFirstChild("Base Cabinet");

                if v69 then
                    v69 = v69:FindFirstChild("Base Cabinet");
                end;

                if v69 then
                    v69 = not NumberUtil:IsWithin(v69:GetPivot().Position, v62, 750);
                end;

                v65[v66] = not v69;
            end;

            v68 = v65[v66] and NumberUtil:IsWithin(v67.Position, v62, 100);
        else
            v68 = false;
        end;

        if v68 then
            u36[v] = Parent;
            u18[v] = u61(v67, Parent);
        else
            u36[v] = nil;
            u18[v] = nil;
        end;

        if i % 80 == 0 then
            task.wait();
        end;
    end;

    if u41 then
        u41 = false;
        u44();
    end;
end;

local function u72(p71) -- Line: 257
    -- upvalues: LocalPlayer (copy), u4 (ref), u27 (ref), u19 (ref), NumberUtil (copy), u37 (copy), u44 (ref)
    local PrimaryPart = p71.PrimaryPart;

    if not PrimaryPart then
        return;
    end;

    local Attribute = LocalPlayer:GetAttribute("ArenaIndex");
    local Attribute2 = p71:GetAttribute("ArenaIndex");

    if Attribute ~= nil and (Attribute2 ~= nil and Attribute ~= Attribute2) then
        return;
    end;

    if not (u4 and u4.Parent) then
        u27 = true;

        return;
    end;

    if u19 and not NumberUtil:IsWithin(PrimaryPart.Position, u19, 200) then
        return;
    end;

    u37[p71] = true;
    u44();
end;

local function u74(u73) -- Line: 274
    -- upvalues: u38 (copy), u72 (copy)
    if u38[u73] or not u73:IsA("Model") then
        return;
    end;

    u38[u73] = true;
    u73:GetPropertyChangedSignal("PrimaryPart"):Connect(function() -- Line: 277
        -- upvalues: u72 (ref), u73 (copy)
        u72(u73);
    end);
end;

local function u76(p75) -- Line: 282
    -- upvalues: u4 (ref), u74 (copy), u72 (copy)
    if not (p75 and (p75.Parent and p75:IsA("Model"))) then
        return;
    end;

    if u4 and u4.Parent then
        u74(p75);
    end;

    u72(p75);
end;

local function _(p77) -- Line: 291
    -- upvalues: u39 (copy), u26 (copy), u76 (copy)
    if u39[p77] or not (p77:IsA("Folder") and u26[p77.Name]) then
        return false;
    end;

    u39[p77] = true;
    p77.ChildAdded:Connect(u76);

    return true;
end;

local function u87(p78) -- Line: 299
    -- upvalues: Humanoid (copy), script_Parent (copy), u19 (ref), u18 (ref), u53 (copy), u16 (ref), Bases (copy), NumberUtil (copy), u39 (copy), u26 (copy), u76 (copy), u74 (copy), u61 (copy), u36 (ref), u41 (ref), u37 (copy), u44 (ref)
    if not (Humanoid and (Humanoid.Parent and (script_Parent and (script_Parent.Parent and script_Parent.PrimaryPart)))) then
        return;
    end;

    local Position = script_Parent.PrimaryPart.Position;
    u19 = Position;

    if p78 then
        u18 = {};
    end;

    local v79 = u53(u16);

    if not v79 then
        return;
    end;

    local v80 = {};
    local v81 = 0;
    local v82 = 0;

    for _, child in pairs(Bases:GetChildren()) do
        if child.Name ~= "Loners" and child.Parent then
            local v83 = child:FindFirstChild("Base Cabinet");

            if v83 then
                v83 = v83:FindFirstChild("Base Cabinet");
            end;

            if v83 then
                v83 = not NumberUtil:IsWithin(v83:GetPivot().Position, Position, 750);
            end;

            if v83 then
                v82 = v82 + 1;

                if v82 % 120 == 0 then
                    task.wait();
                end;
            else
                local v84 = child;

                for i, v in pairs(v79) do
                    local v85 = v84:FindFirstChild(i);

                    if v85 then
                        if not u39[v85] and (v85:IsA("Folder") and u26[v85.Name]) then
                            u39[v85] = true;
                            v85.ChildAdded:Connect(u76);
                        end;

                        local v86 = v;

                        for _, child2 in pairs(v85:GetChildren()) do
                            if child2.Parent then
                                u74(child2);
                                local PrimaryPart = child2.PrimaryPart;

                                if PrimaryPart then
                                    if NumberUtil:IsWithin(PrimaryPart.Position, Position, 100) then
                                        v80[child2] = v86;
                                        u18[child2] = u61(PrimaryPart, v86);
                                    end;

                                    v81 = v81 + 1;

                                    if v81 % 80 == 0 then
                                        task.wait();
                                    end;
                                else
                                    v82 = v82 + 1;

                                    if v82 % 120 == 0 then
                                        task.wait();
                                    end;
                                end;
                            end;
                        end;
                    else
                        v82 = v82 + 1;

                        if v82 % 120 == 0 then
                            task.wait();
                        end;
                    end;
                end;
            end;
        end;
    end;

    for i in pairs(u18) do
        if not v80[i] then
            u18[i] = nil;
        end;
    end;

    u36 = v80;

    if u41 or next(u37) then
        u41 = false;
        u44();
    end;
end;

local function _(p88) -- Line: 356
    -- upvalues: u25 (ref), u4 (ref), u27 (ref), u87 (copy)
    if u25 then
        coroutine.close(u25);
        u25 = nil;
    end;

    if not (u4 and u4.Parent) then
        u27 = true;

        return;
    end;

    u25 = coroutine.create(u87);
    coroutine.resume(u25, p88);
end;

u44 = function() -- Line: 371
    -- upvalues: u4 (ref), u27 (ref), u40 (ref), u42 (ref), u25 (ref), u41 (ref), u70 (copy)
    if not (u4 and u4.Parent) then
        u27 = true;

        return;
    end;

    if u40 then
        return;
    end;

    u40 = true;
    local task_delay = task.delay;
    local v89 = u42 + 0.5 - os.clock();
    task_delay(math.max(0, v89), function() -- Line: 378
        -- upvalues: u40 (ref), u4 (ref), u27 (ref), u25 (ref), u41 (ref), u42 (ref), u70 (ref)
        u40 = false;

        if not (u4 and u4.Parent) then
            u27 = true;

            return;
        end;

        if u25 and coroutine.status(u25) ~= "dead" then
            u41 = true;

            return;
        end;

        u42 = os.clock();
        u25 = coroutine.create(u70);
        coroutine.resume(u25);
    end);
end;

local function u90() -- Line: 394
    -- upvalues: u10 (ref), u12 (ref), u6 (ref), u4 (ref), u5 (ref)
    u10 = nil;
    u12 = false;
    script:SetAttribute("Equipped", 0);
    script:SetAttribute("PlacingBlueprint", false);
    script:SetAttribute("CanRotate", false);

    if u6 then
        u6:Disconnect();
        u6 = nil;
    end;

    if u4 and u4.Parent then
        u4:Destroy();
        u4 = nil;
    end;

    if u5 and u5.Parent then
        u5:Destroy();
        u5 = nil;
    end;
end;

local function u144(p91) -- Line: 415
    -- upvalues: InventoryController (copy), Items (copy), u12 (ref), u4 (ref), u90 (copy), u15 (ref), Benches (copy), u10 (ref), BenchInfo (copy), u17 (ref), CFrame_new_ret (ref), u14 (ref), u7 (ref), u8 (ref), u9 (ref), u13 (ref), u20 (ref), u21 (ref), Benches2 (copy), u5 (ref), u16 (ref), u27 (ref), u25 (ref), u87 (copy), u6 (ref), RunService (copy), script_Parent (copy), Humanoid (copy), CameraController (copy), workspace_CurrentCamera (copy), RaycastUtil (copy), VFX (copy), u18 (ref), NumberUtil (copy), u22 (ref), u23 (ref), u11 (ref), ActiveBenchModule (copy), u19 (ref)
    local v92 = InventoryController.Fetch:Invoke();
    local v93;

    if v92 then
        local Toolbar = v92.Toolbar;

        if Toolbar then
            v93 = Toolbar[p91 or script:GetAttribute("Equipped")];

            if v93 == nil then
                v93 = false;
            elseif v93 == 0 then
                v93 = false;
            end;
        else
            v93 = nil;
        end;
    else
        v93 = nil;
    end;

    local v94;

    if v93 then
        v94 = Items[v93.ID];
    else
        v94 = v93;
    end;

    local Attribute = script:GetAttribute("Equipped");

    if Attribute > 0 and (u4 and (Attribute ~= p91 or v94 and u4.Name ~= v94.Name)) then
        u90();
    end;

    if not v93 then
        return;
    end;

    local v95 = v93.ID == 30;
    local u96 = v95 and u15 or v94.Name;
    local v97 = Benches:FindFirstChild(u96);
    u10 = BenchInfo[u96];

    if not (u10 and v97) then
        return;
    end;

    script:SetAttribute("Equipped", p91);
    script:SetAttribute("PlacingBlueprint", v95);
    local l_script = script;
    local v98;

    if typeof(u10.RotateOffset) == "CFrame" then
        v98 = u10.RotateOffset ~= CFrame.new();
    else
        v98 = false;
    end;

    l_script:SetAttribute("CanRotate", v98);

    if u17 ~= u96 or not u12 then
        CFrame_new_ret = CFrame.new();
        u14 = 0;
        u7 = nil;
        u8 = nil;
        u9 = nil;
        u13 = 0;
        u12 = false;
        u20 = nil;
        u21 = {};
    end;

    local v99 = v95 and v97 and v97 or (v97:FindFirstChild(v93.Skin) or v97:FindFirstChild("Default"));
    local u100 = v99:Clone();
    u100.Name = u96;
    u100.PrimaryPart = u100:FindFirstChild("Main");

    for _, descendant in pairs(u100:GetDescendants()) do
        if descendant and descendant.Parent then
            if descendant:IsA("BasePart") and descendant.Parent:IsA("Model") then
                descendant.Anchored = true;
                descendant.CanCollide = false;
                descendant.CastShadow = false;
                descendant.Color = script:GetAttribute("PlaceUnavailableColor");
                descendant.Material = Enum.Material.ForceField;

                if descendant:IsA("MeshPart") then
                    descendant.TextureID = "";
                end;
            elseif descendant:IsA("Highlight") or (descendant.Name == "NonBaseCollisionParts" or (descendant:IsA("Decal") or (descendant:IsA("Texture") or (descendant:IsA("SurfaceAppearance") or descendant.Name == "DetailDeleter")))) then
                descendant:Destroy();
            elseif descendant:IsA("Folder") then
                for _, child in pairs(descendant:GetChildren()) do
                    if child:IsA("BasePart") then
                        child.Transparency = 1;
                        child.CanCollide = false;
                        child.Anchored = true;
                    end;
                end;
            end;
        end;
    end;

    u100.Parent = Benches2;
    u4 = u100;
    u5 = v99:Clone();
    u5.Name = u96;
    u5.PrimaryPart = u5:FindFirstChild("Main");

    for _, child in pairs(u5:GetChildren()) do
        local v101;
        local v102 = 0;

        while true do
            if v102 == 0 then
                v102 = -1;

                if child == u5.PrimaryPart then
                    v102 = 1;
                    continue;
                end;

                if child.Name == "CollisionParts" or (child.Name == "RayParts" or (child.Name == "BaseCollisionParts" or child.Name == "NonBaseCollisionParts")) then
                    v101 = child;

                    for _, child2 in pairs(child:GetChildren()) do
                        if child2:IsA("BasePart") then
                            child2.Transparency = 1;
                            child2.CanCollide = false;
                            child2.Anchored = true;
                        end;
                    end;

                    v102 = 2;
                    continue;
                end;

                if child.Name == "Pole" then
                    v101 = child;
                    v102 = 2;
                    continue;
                end;

                child:Destroy();
                v102 = 3;
                continue;
            elseif v102 == 1 then
                v102 = -1;
                v101 = child;
                v102 = 2;
                continue;
            elseif v102 == 2 then
                v102 = -1;

                if v101:IsA("BasePart") then
                    v101.Transparency = 1;
                    v101.CanCollide = false;
                end;

                v102 = 3;
                continue;
            elseif v102 == 3 then
                v102 = -1;
                break;
            else
                break;
            end;
        end;
    end;

    u5.Parent = Benches2;
    local SnapPoints = u10.SnapPoints;
    local SnapOnly = u10.SnapOnly;
    local v103 = u16;
    u16 = u96;

    if u27 or (u17 ~= u16 or not v103) then
        if u25 then
            coroutine.close(u25);
            u25 = nil;
        end;

        if u4 and u4.Parent then
            u25 = coroutine.create(u87);
            coroutine.resume(u25, true);
        else
            u27 = true;
        end;
    end;

    u17 = u96;
    local OffsetSnappedFacingAway = u10.OffsetSnappedFacingAway;
    local MaxPerBase = u10.MaxPerBase;

    if u6 then
        u6:Disconnect();
    end;

    u6 = RunService.Heartbeat:Connect(function(p104) -- Line: 506
        -- upvalues: u4 (ref), u100 (copy), u5 (ref), script_Parent (ref), Humanoid (ref), u90 (ref), u13 (ref), CameraController (ref), workspace_CurrentCamera (ref), u10 (ref), RaycastUtil (ref), VFX (ref), SnapPoints (copy), SnapOnly (copy), u18 (ref), NumberUtil (ref), u20 (ref), u21 (ref), u8 (ref), CFrame_new_ret (ref), u22 (ref), OffsetSnappedFacingAway (copy), u23 (ref), u96 (copy), u12 (ref), u7 (ref), u9 (ref), MaxPerBase (copy), u11 (ref), ActiveBenchModule (ref), u19 (ref), u25 (ref), u27 (ref), u87 (ref)
        if u4 ~= u100 or not (u5 and (script_Parent and (script_Parent.PrimaryPart and (Humanoid and Humanoid.Health > 0)))) then
            u90();

            return;
        end;

        local v105 = tick() - u13 >= 0.1;
        local v106 = script_Parent.PrimaryPart.Position + Vector3.new(0, 1.5, 0);
        local v107 = CameraController:GetAttribute("ViewmodelCFrame") or workspace_CurrentCamera.CFrame;
        local v108 = u10.PlaceExtraDistance or 0;
        local v109, v110, v111, v112 = RaycastUtil:Raycast(v106, v107.LookVector * (8 + v108), "Blacklist", { script_Parent, VFX }, false, RaycastUtil:FilterFunction("View"), true);
        local v113 = v111 or Vector3.new(0, 1, 0);
        local math_acos_ret = math.acos(v113.Y);
        local math_deg_ret = math.deg(math_acos_ret);
        local v114 = nil;

        for i = 14, 8, -1.5 do
            if SnapPoints and SnapOnly ~= nil then
                v114 = CFrame.new((v107 * CFrame.new(0, 0, -(i + v108))).Position);
            elseif u10.RotateOnSurface then
                local CFrame_new_ret2 = CFrame.new(v110, v110 + Vector3.new(0, 1, 0));
                v114 = (((function(p115, p116, p117) -- Line: 523
                    local v118 = p115:Dot(p116);
                    local v119 = p115:Cross(p116);

                    if v118 < -0.99999 then
                        return CFrame.fromAxisAngle(p117, 3.141592653589793);
                    end;

                    return CFrame.new(0, 0, 0, v119.x, v119.y, v119.z, 1 + v118);
                end)(CFrame_new_ret2.UpVector, v113, Vector3.new(1, 0, 0)) * CFrame_new_ret2).Rotation + CFrame_new_ret2.Position) * CFrame.Angles(1.5707963267948966, 0, 0);
            else
                v114 = CFrame.new(v110, v110 + Vector3.new(0, 1, 0));
            end;

            if not (v105 and SnapPoints) then
                break;
            end;

            local v120 = nil;
            local v121 = nil;
            local v122 = nil;

            for i2, v in pairs(u18) do
                local v123 = i2;

                for i3, v2 in pairs(v) do
                    local v124, v125 = NumberUtil:IsWithin(v114.Position, v2.Position, 4);

                    if v124 then
                        local math_sqrt_ret = math.sqrt(v125);

                        if not v120 or v120 >= math_sqrt_ret then
                            v121 = v123;
                            v120 = math_sqrt_ret;
                            v122 = {
                                Index = i3,
                                Offset = v2
                            };
                        end;
                    end;
                end;
            end;

            if v121 then
                u20 = v121;
                u21 = v122;
                break;
            end;

            u20 = nil;
            u21 = {};

            if i == 8 and SnapOnly ~= nil then
                v114 = CFrame.new((v107 * CFrame.new(0, 0, -(14 + v108))).Position);
            end;
        end;

        local v126;

        if u20 and (u20.Parent and u21.Offset) then
            v114 = u21.Offset;
            v126 = true;
        else
            v126 = false;
        end;

        local v127 = v114 * u10.Offset;
        local v128, v129, v130 = (u10.FaceCamera and not v126 and CFrame.new(v127.Position, (Vector3.new(v106.X, v127.Position.Y, v106.Z))) or CFrame.new()):ToEulerAnglesXYZ();
        local v131 = v127 * (CFrame.Angles(v128, v129, v130) * ((SnapPoints ~= nil and not v126 or SnapPoints == nil and not v109) and u10.UnsnappedOffset or CFrame.new()));
        local v132 = u8;
        local v133 = CFrame_new_ret:Lerp(CFrame.new(), v126 and u10.RotateOffset == CFrame.Angles(0, 1.5707963267948966, 0) and 0.5 or 0);
        local v134 = v131 * v133;

        if not v132 then
            u22 = false;
            local v135;

            if v126 and (OffsetSnappedFacingAway and (v106 - v134.Position).Unit:Dot(v134.LookVector) < 0) then
                v135 = v134 * OffsetSnappedFacingAway;
                u22 = true;
            else
                v135 = v134;
            end;

            v132 = v135 * (v126 and v133 and v133 or CFrame.new());
        end;

        local CFrame2 = u5.PrimaryPart.CFrame;
        local v136 = false;
        u5:SetPrimaryPartCFrame(v132);

        if v105 then
            u23 = true;
            local shared_Beds = shared.Beds;

            if shared_Beds and u10.Type == "Bed" then
                for _, v in pairs(shared_Beds) do
                    local Vector3_new_ret = Vector3.new(v.Position.X, v132.Position.Y, v.Position.Z);

                    if NumberUtil:IsWithin(v132.Position, Vector3_new_ret, 150) then
                        u23 = false;
                        break;
                    end;
                end;
            end;

            local v137 = (v126 and u10.SnappedPlacingFunc or u10.PlacingFunc)(u96, v109, math_deg_ret, v109, v112);
            local v138;

            if u96 == "Foundation" or u96 == "Triangle Foundation" then
                v138 = not v126;
            else
                v138 = false;
            end;

            u13 = tick();
            local v139 = u10.CollisionFunc(u5, v138, nil, u10.Type, u10.LenientCollision, v126);
            u12 = v137 and v139;

            if u12 then
                u7 = v134;
                u9 = v109;
            end;

            if u12 == false and (u7 and (u9 and u9.Parent)) then
                if not u8 then
                    u13 = 0;
                end;

                u8 = u7;

                if not NumberUtil:IsWithin(u8.Position, v134.Position, 0.4) then
                    u7 = nil;
                    u9 = nil;
                    u8 = nil;
                end;
            end;

            if u8 then
                v136 = true;
                u5:SetPrimaryPartCFrame(v134);

                if v137 then
                    v137 = u10.CollisionFunc(u5, v138, nil, u10.Type, u10.LenientCollision, v126);
                end;

                if v137 then
                    u7 = v134;
                    u9 = v109;
                    u8 = nil;
                    u12 = true;
                elseif v139 then
                    u12 = true;
                    v134 = v132;
                else
                    v134 = v132;
                end;
            else
                v134 = v132;
            end;

            if SnapOnly and u12 then
                u12 = v126;
            end;

            local v140 = u12 and (MaxPerBase and (u9 and not v126)) and u9:FindFirstAncestor("Base");

            if v140 then
                local v141 = v140:FindFirstChild(u96);
                u12 = v141 == nil and true or #v141:GetChildren() < MaxPerBase;
            end;

            u11 = nil;

            if u12 then
                if u96 == "Base Cabinet" then
                    local v142 = { VFX };
                    u12 = RaycastUtil:Raycast(Vector3.new(v134.Position.X, 225.6, v134.Position.Z), Vector3.new(0, -0.2, 0), "Blacklist", v142, false, RaycastUtil:FilterFunction("BuildingPrivCheck")) == nil;
                else
                    local IgnoreBuildBlock = u10.IgnoreBuildBlock;
                    local BaseCabinetUnder, v143 = RaycastUtil:GetBaseCabinetUnder(v134.Position, IgnoreBuildBlock);

                    if BaseCabinetUnder and (BaseCabinetUnder:GetAttribute("Monument") and (IgnoreBuildBlock ~= "All" and (IgnoreBuildBlock ~= "Monument" or v143))) then
                        u11 = false;
                    elseif IgnoreBuildBlock and IgnoreBuildBlock ~= "Monument" then
                        u11 = nil;
                    else
                        local ClientInfo = ActiveBenchModule.GetClientInfo(BaseCabinetUnder);

                        if ClientInfo then
                            u11 = ClientInfo.Access;
                        end;
                    end;

                    u12 = u11 ~= false;
                end;
            end;
        else
            v134 = v132;
        end;

        u4:SetPrimaryPartCFrame(v134);

        for _, descendant in pairs(u4:GetDescendants()) do
            if descendant:IsA("BasePart") and descendant.Parent:IsA("Model") then
                descendant.Color = script:GetAttribute(u12 and ((u11 == false or not u23) and "PlaceBlockedColor" or "PlaceAvailableColor") or "PlaceUnavailableColor");
            end;
        end;

        if not v136 then
            u5:SetPrimaryPartCFrame(CFrame2);
        end;

        if u19 and not NumberUtil:IsWithin(v106, u19, 75) then
            if u25 then
                coroutine.close(u25);
                u25 = nil;
            end;

            if not (u4 and u4.Parent) then
                u27 = true;

                return;
            end;

            u25 = coroutine.create(u87);
            coroutine.resume(u25, nil);
        end;
    end);
end;

local function _() -- Line: 692
    -- upvalues: u10 (ref), CFrame_new_ret (ref), u14 (ref)
    if not u10 then
        return;
    end;

    CFrame_new_ret = CFrame_new_ret * u10.RotateOffset;
    u14 = u14 + 1;
end;

local function u166() -- Line: 700
    -- upvalues: InventoryController (copy), EquipController (copy), BasePartInfo (copy), u15 (ref), RecipeModule (copy), Values (copy), Items (copy), NumberUtil (copy), WheelController (copy), u144 (copy), InteractController (copy), BenchInfo (copy), RaycastUtil (copy), ActiveBenchModule (copy), u3 (copy), u2 (copy), u10 (ref), CFrame_new_ret (ref), u14 (ref)
    if InventoryController:GetAttribute("Open") then
        return;
    end;

    local Attribute = EquipController:GetAttribute("Equipped");
    local v145 = InventoryController.Fetch:Invoke();
    local v146;

    if v145 then
        local Toolbar = v145.Toolbar;

        if Toolbar then
            v146 = Toolbar[Attribute or script:GetAttribute("Equipped")];

            if v146 == nil then
                v146 = false;
            elseif v146 == 0 then
                v146 = false;
            end;
        else
            v146 = nil;
        end;
    else
        v146 = nil;
    end;

    if v146 then
        local v147 = InventoryController.Fetch:Invoke();
        local v148 = {};

        for _, v in pairs({ "Inventory", "Toolbar" }) do
            for _, v2 in pairs(v147[v]) do
                if v2 ~= 0 then
                    if not v148[v2.ID] then
                        v148[v2.ID] = 0;
                    end;

                    local ID = v2.ID;
                    v148[ID] = v148[ID] + v2.Amount;
                end;
            end;
        end;

        if v146.ID == 30 then
            local v149 = BasePartInfo:Fetch();

            for _, v in pairs(v149) do
                local v150 = v.Name:gsub(" ", "_"):gsub("-", "_");
                v.Image = script:GetAttribute("Build" .. v150);
                v.SelectFirst = u15 == v.Name;
                local v151 = RecipeModule:FetchRecipe("Twig", v.Name);

                if v151 then
                    if Values.UseBuildCosts.Value then
                        local v152 = v151.Costs[1];

                        if v152 then
                            local v153 = Items[v152.ID];
                            v.Selectable = (v148[v152.ID] or 0) >= v152.Amount;
                            v.Cost = NumberUtil:FormatNumber(v152.Amount) .. " " .. v153.Name .. " (" .. NumberUtil:FormatNumber(v148[v152.ID] or 0) .. " Left)";
                        end;
                    else
                        v.Selectable = true;
                    end;
                end;
            end;

            local v154 = WheelController.Open:Invoke(v149, "Blueprint", false);

            if not v154 then
                return;
            end;

            local v155 = v149[v154];

            if not v155 then
                return;
            end;

            u15 = v155.Name;
            u144(script:GetAttribute("Equipped"));

            return;
        end;

        if v146.ID == 31 then
            local v156 = InteractController.GetSelected:Invoke();

            if not (v156 and (v156.Parent and v156:IsA("Model"))) then
                return;
            end;

            local Name = v156.Name;

            if Name == "Wall Block" then
                return;
            end;

            local v157 = BenchInfo[Name];
            local PrimaryPart = v156.PrimaryPart;

            if not (v157 and (PrimaryPart and v157.Type == "BasePart")) then
                return;
            end;

            local RotateOffset = v157.RotateOffset;
            local Value = Values.ServerTick.Value;
            local Attribute2 = v156:GetAttribute("DamageType");

            if Value - (v156:GetAttribute("LastDamaged") or 0) < 60 then
                return;
            end;

            local BaseCabinetUnder = RaycastUtil:GetBaseCabinetUnder(PrimaryPart.Position);

            if BaseCabinetUnder and BaseCabinetUnder:GetAttribute("Monument") then
                return;
            end;

            local ClientInfo = ActiveBenchModule.GetClientInfo(BaseCabinetUnder);

            if ClientInfo and ClientInfo.Access == false then
                return;
            end;

            local v158 = {
                {
                    Name = "Upgrade to Wood",
                    Description = "Cheap way to fortify your base. Vulnerable to fire attacks.",
                    Image = script:GetAttribute("HammerWoodIcon")
                },
                {
                    Name = "Upgrade to Stone",
                    Description = "Hard and durable. Stronger than Wood.",
                    Image = script:GetAttribute("HammerStoneIcon")
                },
                {
                    Name = "Upgrade to Metal",
                    Description = "Resistant to explosive attacks. Stronger than Stone.",
                    Image = script:GetAttribute("HammerMetalIcon")
                },
                {
                    Name = "Upgrade to Steel",
                    Description = "Expensive but resilient material. Stronger than Metal.",
                    Image = script:GetAttribute("HammerSteelIcon")
                },
                {
                    Name = "Rotate",
                    Description = "Flip any misplaced parts.",
                    Image = script:GetAttribute("HammerRotateIcon")
                },
                {
                    Name = "Demolish",
                    Description = "Get rid of selected base part.",
                    Image = script:GetAttribute("HammerDemolishIcon")
                }
            };

            for _, v in pairs(v158) do
                local Name2 = v.Name;

                if Name2:sub(1, 7) == "Upgrade" then
                    local v159 = Name2:sub(12);
                    local v160 = RecipeModule:FetchRecipe(v159, Name);
                    local v161;

                    if v160 and Values.UseBuildCosts.Value then
                        local v162 = v160.Costs[1];
                        local v163 = Items[v162.ID];
                        v.Cost = NumberUtil:FormatNumber(v162.Amount) .. " " .. v163.Name .. " (" .. NumberUtil:FormatNumber(v148[v162.ID] or 0) .. " Left)";
                        v161 = (v148[v162.ID] or 0) >= v162.Amount;
                    else
                        v161 = true;
                    end;

                    if table.find(u3[Attribute2 or "Twig"], v159) == nil then
                        v161 = false;
                    end;

                    v.Selectable = v161;
                else
                    local v164;

                    if Value - (v156:GetAttribute(Name2 == "Demolish" and "Placed" or "Upgraded") or Value - 0.01) < Values.DemolishTimer.Value then
                        v164 = Values.SimpleDemolish.Value or Name2 == "Demolish" and ClientInfo ~= nil and ClientInfo.Access;

                        if not v164 then
                            if Name2 == "Rotate" then
                                if RotateOffset then
                                    v164 = RotateOffset ~= CFrame.new();
                                else
                                    v164 = RotateOffset;
                                end;
                            else
                                v164 = false;
                            end;
                        end;
                    else
                        v164 = false;
                    end;

                    v.Selectable = v164;
                end;

                v.SelectFirst = false;
            end;

            local v165 = WheelController.Open:Invoke(v158, "Hammer", true);

            if not v165 then
                return;
            end;

            if not v158[v165] then
                return;
            end;

            u2("Fire", "\190\1\170\166\166\2\128\169mg\208o*5\192a\199\19w\135", "\146\226a\244\7\195\236\195\139\142gE\175\196\249\152\1m\tg", v156 or "none", v165);
        end;
    else
        if not u10 then
            return;
        end;

        CFrame_new_ret = CFrame_new_ret * u10.RotateOffset;
        u14 = u14 + 1;
    end;
end;

local function _() -- Line: 822
    -- upvalues: WheelController (copy)
    WheelController.Close:Invoke("Blueprint");
    WheelController.Close:Invoke("Hammer");
end;

local function u169(p167) -- Line: 828
    -- upvalues: u39 (copy), u26 (copy), u76 (copy), u4 (ref), u74 (copy), u72 (copy)
    local v168;

    if u39[p167] or not (p167:IsA("Folder") and u26[p167.Name]) then
        v168 = false;
    else
        u39[p167] = true;
        p167.ChildAdded:Connect(u76);
        v168 = true;
    end;

    if not v168 then
        return;
    end;

    for _, child in pairs(p167:GetChildren()) do
        if child and child.Parent then
            if child:IsA("Model") then
                if u4 and u4.Parent then
                    u74(child);
                end;

                u72(child);
            end;
        end;
    end;
end;

UserInputService.InputBegan:Connect(function(p170, p171) -- Line: 847
    -- upvalues: SettingsModule (copy), script_Parent (copy), UserInputService (copy), u10 (ref), PreferredInputController (copy), u35 (copy), CFrame_new_ret (ref), u14 (ref), InteractController (copy), u166 (copy), EquipController (copy), InventoryController (copy)
    if SettingsModule.MainMenuOpen() then
        return;
    end;

    local UserInputType = p170.UserInputType;

    if UserInputType == Enum.UserInputType.Gamepad1 then
        local TeamNavigationController = script_Parent:FindFirstChild("TeamNavigationController");

        if TeamNavigationController and TeamNavigationController:GetAttribute("MapOpen") then
            return;
        end;
    end;

    local FocusedTextBox = UserInputService:GetFocusedTextBox();

    if u10 then
        local v172 = PreferredInputController and PreferredInputController:GetAttribute("PreferredInput") == "Gamepad";

        if v172 and UserInputType == Enum.UserInputType.Gamepad1 then
            local Name = p170.KeyCode.Name;

            if Name == SettingsModule.GetSetting("Gamepad", "Place Building") then
                u35();

                return;
            end;

            if Name == SettingsModule.GetSetting("Gamepad", "Rotate Building") then
                if not u10 then
                    return;
                end;

                CFrame_new_ret = CFrame_new_ret * u10.RotateOffset;
                u14 = u14 + 1;

                return;
            end;

            if Name == SettingsModule.GetSetting("Gamepad", "Change Building") then
                if not InteractController.GetSelected:Invoke() then
                    u166();
                end;

                return;
            end;
        elseif UserInputType == Enum.UserInputType.Keyboard and not FocusedTextBox then
            local Name = p170.KeyCode.Name;

            if Name == SettingsModule.GetSetting("Controls", "Rotate Building") then
                if not u10 then
                    return;
                end;

                CFrame_new_ret = CFrame_new_ret * u10.RotateOffset;
                u14 = u14 + 1;

                return;
            end;

            if Name == SettingsModule.GetSetting("Controls", "Change Building") then
                if not InteractController.GetSelected:Invoke() then
                    u166();
                end;

                return;
            end;
        end;
    end;

    local v173 = PreferredInputController and PreferredInputController:GetAttribute("PreferredInput") == "Gamepad";

    if v173 and (UserInputType == Enum.UserInputType.Gamepad1 and p170.KeyCode.Name == "ButtonL2") then
        local Attribute = EquipController:GetAttribute("Equipped");
        local v174 = InventoryController.Fetch:Invoke();
        local v175;

        if v174 then
            local Toolbar = v174.Toolbar;

            if Toolbar then
                v175 = Toolbar[Attribute or script:GetAttribute("Equipped")];

                if v175 == nil then
                    v175 = false;
                elseif v175 == 0 then
                    v175 = false;
                end;
            else
                v175 = nil;
            end;
        else
            v175 = nil;
        end;

        if v175 and v175.ID == 31 then
            u166();

            return;
        end;
    end;

    if FocusedTextBox or p171 then
        return;
    end;

    if UserInputType == Enum.UserInputType.MouseButton1 then
        u35();

        return;
    end;

    if UserInputType == Enum.UserInputType.MouseButton2 and SettingsModule.GetSetting("Controls", "Change Building") == "MB2" then
        u166();

        return;
    end;

    if UserInputType == Enum.UserInputType.Keyboard and p170.KeyCode.Name == SettingsModule.GetSetting("Controls", "Change Building") then
        u166();
    end;
end);
UserInputService.InputEnded:Connect(function(p176, p177) -- Line: 903
    -- upvalues: SettingsModule (copy), WheelController (copy)
    local UserInputType = p176.UserInputType;

    if UserInputType ~= Enum.UserInputType.MouseButton2 or SettingsModule.GetSetting("Controls", "Change Building") ~= "MB2" then
        if UserInputType == Enum.UserInputType.Keyboard then
            if p176.KeyCode.Name == SettingsModule.GetSetting("Controls", "Change Building") then
                WheelController.Close:Invoke("Blueprint");
                WheelController.Close:Invoke("Hammer");

                return;
            end;
        elseif UserInputType == Enum.UserInputType.Gamepad1 and p176.KeyCode.Name == SettingsModule.GetSetting("Gamepad", "Change Building") then
            WheelController.Close:Invoke("Blueprint");
            WheelController.Close:Invoke("Hammer");
        end;

        return;
    end;

    WheelController.Close:Invoke("Blueprint");
    WheelController.Close:Invoke("Hammer");
end);
script:WaitForChild("MobileUse").Event:Connect(function(p178) -- Line: 921
    -- upvalues: SettingsModule (copy), u35 (copy)
    if not p178 then
        return;
    end;

    if SettingsModule.MainMenuOpen() then
        return;
    end;

    u35();
end);
script:WaitForChild("MobileChange").Event:Connect(function(p179) -- Line: 929
    -- upvalues: SettingsModule (copy), InteractController (copy), u166 (copy), WheelController (copy)
    if SettingsModule.MainMenuOpen() then
        return;
    end;

    if p179 then
        if not InteractController.GetSelected:Invoke() then
            u166();
        end;
    elseif not WheelController:GetAttribute("Open") then
        WheelController.Close:Invoke("Blueprint");
        WheelController.Close:Invoke("Hammer");
    end;
end);
script:WaitForChild("MobileUpgrade").Event:Connect(function(p180) -- Line: 940
    -- upvalues: SettingsModule (copy), u166 (copy), WheelController (copy)
    if SettingsModule.MainMenuOpen() then
        return;
    end;

    if p180 then
        u166();

        return;
    end;

    if not WheelController:GetAttribute("Open") then
        WheelController.Close:Invoke("Blueprint");
        WheelController.Close:Invoke("Hammer");
    end;
end);
script:WaitForChild("MobileRotate").Event:Connect(function(p181) -- Line: 950
    -- upvalues: SettingsModule (copy), u10 (ref), CFrame_new_ret (ref), u14 (ref)
    if not p181 then
        return;
    end;

    if SettingsModule.MainMenuOpen() then
        return;
    end;

    if not u10 then
        return;
    end;

    CFrame_new_ret = CFrame_new_ret * u10.RotateOffset;
    u14 = u14 + 1;
end);
Bases.ChildAdded:Connect(function(p182) -- Line: 836
    -- upvalues: u169 (copy)
    if not p182:IsA("Folder") or p182.Name ~= "Base" then
        return;
    end;

    p182.ChildAdded:Connect(u169);

    for _, child in pairs(p182:GetChildren()) do
        u169(child);
    end;
end);

for _, child in pairs(Bases:GetChildren()) do
    if child:IsA("Folder") and child.Name == "Base" then
        child.ChildAdded:Connect(u169);
    end;
end;

EquipBench.Event:Connect(function(...) -- Line: 966
    -- upvalues: u144 (copy), WheelController (copy), u15 (ref), u16 (ref), u90 (copy)
    local v183 = ({ ... })[1];

    if v183 and v183 > 0 then
        u144(...);

        return;
    end;

    WheelController.Close:Invoke("Blueprint");
    WheelController.Close:Invoke("Hammer");

    if u15 ~= u16 then
        u16 = nil;
    end;

    u90();
end);
Build.OnClientEvent:Connect(function(p184, ...) -- Line: 984
    -- upvalues: u44 (ref)
    local v185 = { ... };

    if p184 == "UpdateSnaps" then
        local _ = v185[1];
        local _ = v185[2];
        u44();
    end;
end);

for _, v in pairs(BenchInfo) do
    local SnapPoints = v.SnapPoints;

    if SnapPoints then
        for _, v2 in pairs(SnapPoints) do
            local BenchNames = v2.BenchNames;

            if BenchNames then
                for _, v3 in pairs(BenchNames) do
                    u26[v3] = true;
                end;
            end;
        end;
    end;
end;

Benches2:ClearAllChildren();