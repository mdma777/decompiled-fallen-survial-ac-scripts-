-- ReplicatedStorage.Modules.RaycastUtil
-- Decompiled with Potassium's decompiler.

local ReplicatedStorage = game:GetService("ReplicatedStorage");
local Players = game:GetService("Players");
local Debris = game:GetService("Debris");
local VFX = ReplicatedStorage:WaitForChild("VFX");
local VFX2 = workspace:WaitForChild("VFX");
local Animals = workspace:WaitForChild("Animals");
local Events = workspace:WaitForChild("Events");
local Values = ReplicatedStorage:WaitForChild("Values");
local LocalPlayer = Players.LocalPlayer;
local u1 = setmetatable({}, {
    __mode = "k"
});
local u26 = {
    LastEnter = setmetatable({}, {
        __mode = "k"
    }),
    Shared = setmetatable({}, {
        __mode = "k"
    }),

    FilterFunction = function(p2, u3) -- Line: 27, Name: FilterFunction
        -- upvalues: Animals (copy), Events (copy)
        return (u3 == "Hit" or (u3 == "HitIgnore" or (u3 == "HitMelee" or (u3 == "HitMeleeIgnore" or u3 == "HitNoMeleeMouse")))) and function(p4) -- Line: 28
            -- upvalues: Animals (ref), Events (ref), u3 (copy)
            local Parent = p4.Parent;

            if not Parent then
                return;
            end;

            if Parent.Parent:FindFirstChild("Humanoid") and not (Parent:IsDescendantOf(Animals) or Parent:IsDescendantOf(Events)) or (Parent.Parent.Name == "Attachments" and Parent.Parent:IsA("Folder") or (Parent.Name == "Jail Wall" or p4:FindFirstAncestor("Jail Door")) and u3 == "Hit") or p4.CollisionGroup == "Items" and (u3 == "Hit" and (Parent.Name == "Body Bag" or (Parent.Name == "Contents" or (Parent.Name == "Salvaged Backpack" or Parent.Name == "Military Backpack")))) then
                return Parent;
            end;

            if Parent:FindFirstChild("Humanoid") and (p4.Name == "HumanoidRootPart" or p4.Name == "CollisionPart") or not (p4.Transparency < 1 or u3 == "HitMelee" and (Parent.Name == "NodeSpark" or Parent.Name == "TreeX") or p4.CanCollide) or (p4.Name == "LeafPart" or (p4.CollisionGroup == "VehicleFake" or p4.Name == "CactusPart" and u3 == "Hit") or not ((p4.Name ~= "SignPart" or u3:find("Melee")) and ((u3 == "HitNoMeleeMouse" or p4:GetAttribute("BulletsPass") ~= true) and (u3 == "HitNoMeleeMouse" or (u3:find("Melee") or Parent:GetAttribute("PlayerCorpse") ~= true and Parent.Parent:GetAttribute("PlayerCorpse") ~= true))))) then
                return p4;
            end;
        end or (u3 == "HitPlace" and function(p5) -- Line: 38
            local Parent = p5.Parent;

            if Parent.Parent.Name == "Attachments" and Parent.Parent:IsA("Folder") then
                return Parent;
            end;

            if p5.Transparency >= 1 and (Parent.Name ~= "CollisionParts" and (p5.Name ~= "SpawnPart" and not p5.CanCollide)) or (Parent:FindFirstChild("CollisionParts") or Parent.Parent:FindFirstChild("CollisionParts") and Parent.Name ~= "CollisionParts" or (p5.Name == "LeafPart" or (p5.CollisionGroup == "VehicleFake" or (Parent:GetAttribute("Decor") or p5.Name == "InteractBox")))) then
                return p5;
            end;

            if Parent:FindFirstChild("Humanoid") and (p5.Name ~= "HumanoidRootPart" and p5.Name ~= "CollisionPart") then
                return p5;
            end;

            if Parent.Parent:FindFirstChild("Humanoid") then
                return Parent;
            end;
        end or (u3 == "View" or (u3 == "ViewBench" or (u3 == "ViewExtra" or u3 == "ViewPlant"))) and function(p6) -- Line: 55
            -- upvalues: u3 (copy)
            local Parent = p6.Parent;
            local v7 = Parent:FindFirstChild("Humanoid") or Parent.Parent:FindFirstChild("Humanoid");

            if v7 and (u3 == "View" or (u3 == "ViewPlant" or v7.Parent.Name ~= "Sleeper")) and (u3 ~= "ViewBench" or v7.Parent.Name ~= "Contents") then
                return v7.Parent;
            end;

            if Parent.Parent.Name == "Attachments" and Parent.Parent:IsA("Folder") or (u3 == "ViewPlant" and (Parent.Name == "Floor Grill" or Parent.Name == "Barrel Light") or u3 == "ViewExtra" and (Parent.Name == "Wooden Boat" or (Parent.Name == "Military Boat" or Parent:GetAttribute("Helicopter") == true))) then
                return Parent;
            end;

            if ((u3 == "View" or u3 == "ViewPlant") and p6.Transparency >= 1 or u3 == "ViewBench" and p6.Transparency == 1) and not p6.CanCollide or (p6.Name == "LeafPart" or (u3 == "View" or u3 == "ViewExtra") and p6.CollisionGroup == "VehicleFake" or (p6.Name == "CactusPart" or p6.Name == "SignPart" or (u3 == "View" or u3 == "ViewPlant") and p6.CollisionGroup == "Items" or (p6.Name == "InteractBox" or u3 ~= "ViewBench" and (Parent:GetAttribute("PlayerCorpse") == true or Parent.Parent:GetAttribute("PlayerCorpse") == true)))) then
                return p6;
            end;

            if u3 == "ViewExtra" and (p6.CollisionGroup == "Items" or not p6.CanCollide) then
                return p6;
            end;

            if Parent and u3 == "ViewExtra" then
                local Parent2 = Parent.Parent;

                if Parent2 and Parent2:GetAttribute("Helicopter") == true then
                    return Parent2;
                end;
            end;
        end or (u3 == "PlacementDefault" and function(p8) -- Line: 72
            if not p8 then
                return;
            end;

            local Parent = p8.Parent;

            if not Parent then
                return;
            end;

            if p8.Name == "LeafPart" or p8.CollisionGroup == "VehicleFake" then
                return p8;
            end;

            if p8.Transparency == 1 and (p8.Position.Y == 478 or (p8.Position.Y == 578 or p8.Name == "RadiationPart")) or Parent.Parent.Name == "Attachments" and Parent.Parent:IsA("Folder") then
                return p8.Parent;
            end;

            if p8.Transparency == 1 and p8.Name == "BuildingPriv" then
                return p8;
            end;

            local v9 = Parent:FindFirstChild("Humanoid") or Parent.Parent:FindFirstChild("Humanoid");

            if v9 then
                return v9.Parent;
            end;
        end or (u3 == "BuildingPrivCheck" and function(p10) -- Line: 88
            local v11 = p10.Name == "BuildingPriv" and p10:FindFirstAncestor("Base");

            if v11 then
                local v12 = v11:FindFirstChild("Base Cabinet");

                if v12 and #v12:GetChildren() > 0 then
                    return;
                end;
            end;

            return p10;
        end or false)));
    end,

    MouseRaycast = function(p13, p14, p15, p16, p17, p18, p19) -- Line: 100, Name: MouseRaycast
        -- upvalues: LocalPlayer (ref)
        if not LocalPlayer then
            return;
        end;

        local v20 = {};

        for i = 1, 10 do
            local debug_info_ret = debug.info(i, "s");

            if not debug_info_ret then
                break;
            end;

            table.insert(v20, debug_info_ret);
            local _ = i;
        end;

        if v20[1] == "ReplicatedStorage.Modules.RaycastUtil" and (v20[2] == "ReplicatedStorage.Modules.VectorUtil" and (v20[3] == "[C]" and (v20[4] == v20[2] and (v20[6] == v20[2] and v20[9] == nil))) or v20[2] == `Workspace .{LocalPlayer.Name}.ViewmodelController` and (v20[3] == nil and #v20 == 2)) then
            local workspace_CurrentCamera = workspace.CurrentCamera;
            local v21 = workspace_CurrentCamera:ViewportPointToRay(workspace_CurrentCamera.ViewportSize.X * 0.5, workspace_CurrentCamera.ViewportSize.Y * 0.5);
            local v22, v23, v24, v25 = p13:Raycast(v21.Origin, v21.Direction * (p16 or 1024), p17 or "Blacklist", p15, p18, p14, p19);

            return v23, v22, v24, v25, nil, "sigma";
        end;

        if LocalPlayer then
            print("`");
        end;

        LocalPlayer = nil;
    end
};

function u26.GetBaseCabinetUnder(p27, p28, p29, p30) -- Line: 127
    -- upvalues: VFX2 (copy), Animals (copy), LocalPlayer (ref), u26 (copy)
    local u31 = { VFX2, Animals };
    local u32 = nil;
    local u33 = nil;
    local v34;

    while true do
        v34 = p27:Raycast(Vector3.new(p28.X, 225.6, p28.Z), Vector3.new(0, -0.2, 0), "Blacklist", u31, false, function(p35) -- Line: 131
            -- upvalues: u31 (copy), u32 (ref), u33 (ref)
            if p35.Name ~= "BuildingPriv" then
                return p35;
            end;

            local v36 = p35:FindFirstAncestor("Base");

            if v36 and not table.find(u31, v36) then
                table.insert(u31, v36);
                local v37 = v36:FindFirstChild("Base Cabinet");
                local v38 = v37 and v37:FindFirstChild("Base Cabinet");

                if v38 then
                    if v38:GetAttribute("Monument") then
                        u32 = v38;

                        return;
                    end;

                    local Attribute = v38:GetAttribute("Placed");
                    local v39 = u33 and u33.Parent and u33:GetAttribute("Placed");

                    if not v39 or Attribute < v39 then
                        u33 = v38;
                    end;
                end;
            end;
        end);

        if u32 and v34 then
            break;
        end;

        if p29 or not v34 then
            return u33;
        end;
    end;

    if p30 and not LocalPlayer then
        u26.LastEnter[v34] = os.time();
    end;

    return u32, v34:GetAttribute("Safe");
end;

function u26.Raycast(p40: table, p41: any, p42: vector, p43: string, p44: table, p45: string?, p46: any, p47: boolean?, p48: number, p49: any) -- Line: 167
    -- upvalues: u1 (copy), VFX (copy), VFX2 (copy), Debris (copy), u26 (copy), Values (copy)
    local v50 = type(p44) == "table" and p44 and p44 or { p44 };
    local v51 = (p48 or 0) + 1;
    local v52 = u1[v50];
    local v53;

    if type(v52) == "table" then
        v53 = v52.Params or v52;
    else
        v53 = v52;
    end;

    if v53 then
        if type(v52) ~= "table" then
            v52 = {
                Count = -1,
                Type = false,
                Params = v53,
                Water = u1
            };
            u1[v50] = v52;
        end;

        local v54 = #v50;
        local Count = v52.Count;

        for i = 1, Count do
            if v52[i] ~= v50[i] then
                Count = -1;
                break;
            end;

            local _ = i;
        end;

        if Count < 0 then
            v53.FilterDescendantsInstances = v50;

            for i = v54 + 1, v52.Count do
                v52[i] = nil;
                local _ = i;
            end;
        end;

        for i = math.max(Count, 0) + 1, v54 do
            if Count >= 0 and typeof(v50[i]) == "Instance" then
                v53:AddToFilter(v50[i]);
            end;

            v52[i] = v50[i];
            local _ = i;
        end;

        v52.Count = v54;

        if v52.Type ~= p43 then
            v53.FilterType = Enum.RaycastFilterType[p43];
            v52.Type = p43;
        end;

        if v52.Water ~= p47 then
            v53.IgnoreWater = p47;
            v52.Water = p47;
        end;
    else
        v53 = RaycastParams.new();
        v53.FilterType = Enum.RaycastFilterType[p43];
        v53.FilterDescendantsInstances = v50;
        v53.IgnoreWater = p47;
        u1[v50] = v53;
    end;

    local v55;

    if type(p41) == "table" then
        v55 = p41.Type == "Block";
    else
        v55 = false;
    end;

    local v56;

    if type(p41) == "table" then
        v56 = p41.Type == "Sphere";
    else
        v56 = false;
    end;

    local v57;

    if v55 then
        v57 = workspace:Blockcast(p41.CF, p41.Size, p42, v53);
    elseif v56 then
        v57 = workspace:Spherecast(p41.Position, p41.Size, p42, v53);
    else
        v57 = workspace:Raycast(p41, p42, v53);
    end;

    local v58 = v55 and p41.CF.Position;

    if not v58 then
        if v56 then
            v58 = p41.Position or p41;
        else
            v58 = p41;
        end;
    end;

    local v59 = v58 + p42;
    local v60;

    if v57 == nil then
        v60 = v59;
    else
        v60 = v57.Position or v59;
    end;

    local v61 = nil;

    if p45 then
        local v62 = VFX:FindFirstChild(p45) or VFX:FindFirstChild("DefaultRay");

        if v62 then
            local Magnitude = (p41 - v60).Magnitude;
            v61 = v62:Clone();

            for _, child in pairs(v61:GetChildren()) do
                if child:IsA("BasePart") then
                    local Size = child.Size;
                    child.Size = Vector3.new(Magnitude, Size.Y, Size.Z);
                end;
            end;

            v61:SetPrimaryPartCFrame(CFrame.lookAt(p41, v60) * CFrame.Angles(0, -1.5707963267948966, 0) * CFrame.new(-Magnitude / 2, 0, 0));
            v61.Parent = VFX2;

            if v61.Name == "GreenRay" or v61.Name == "BlueRay" then
                Debris:AddItem(v61, 5);
            end;
        end;
    end;

    if not v57 then
        return nil, v60, nil, nil, v61, p49;
    end;

    local Instance = v57.Instance;

    if p46 and type(p46) == "function" then
        local v63, v64 = p46(Instance);
        p49 = p49 or v64;

        if v63 then
            if u26.Shared[v50] then
                v50 = table.clone(v50);
            end;

            for _, v in pairs(type(v63) == "table" and v63 and v63 or { v63 }) do
                table.insert(v50, v);
            end;

            local v65 = Values.Loading.Value and 50 or 250;

            if v51 < v65 then
                if not (v55 or v56) then
                    local v66 = v60 - p42.Unit * 0.2;

                    return p40:Raycast(v66, v59 - v66, p43, v50, p45, p46, p47, v51, p49);
                end;

                local _ = p41.Size;
                local v67 = v55 and p41.CF or CFrame.new(p41.Position);
                local Distance = v57.Distance;
                local v68, v69, v70 = v67:ToEulerAnglesXYZ();
                local v71 = v58 + p42.Unit * math.max(Distance - 0.5, 0);
                local v72 = CFrame.new(v71) * CFrame.Angles(v68, v69, v70);

                if v55 then
                    p41.CF = v72;
                elseif v56 then
                    p41.Position = v72.Position;
                end;

                return p40:Raycast(p41, v59 - v71, p43, v50, p45, p46, p47, v51, p49);
            end;

            warn((`[WARNING] RAYCAST RE-ENTRANCY EXCEEDED ({v65})`));
        end;
    end;

    return Instance, v60, v57.Normal, v57.Material, v61, p49;
end;

function u26.GetClosestPointFromRay(p73: table, p74: vector, p75: vector, p76: vector) -- Line: 285
    local v77 = p75 - p74;
    local Magnitude = v77.Magnitude;
    local Unit = v77.Unit;
    local v78 = (p76 - p74):Dot(Unit);
    local v79 = (Magnitude <= 0.0001 or v78 <= 0) and 0 or math.clamp(v78, 0, Magnitude);

    return p74 + Unit * v79, v79, Magnitude;
end;

function u26.NormalToFace(p80, p81, p82) -- Line: 295
    for _, v in pairs(Enum.NormalId:GetEnumItems()) do
        if p82.CFrame:VectorToWorldSpace(Vector3.FromNormalId(v)):Dot(p81) > 0.999 then
            return v;
        end;
    end;
end;

return u26;