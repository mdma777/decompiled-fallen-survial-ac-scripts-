-- ReplicatedStorage.Modules.ArmorModule
-- Decompiled with Potassium's decompiler.

local u1 = {
    All = { "Helmet", "Face", "Hat", "Chestplate", "Wetsuit", "Shirt", "Kilt", "Pants", "Boots", "Gloves" },
    Helmet = { "Face", "Hat", "All" },
    Hat = { "Helmet", "All" },
    Face = { "Helmet", "All" },
    Chestplate = { "All" },
    Wetsuit = { "Shirt", "Pants", "All" },
    Shirt = { "All", "Wetsuit" },
    Kilt = { "All" },
    Pants = { "All", "Wetsuit" },
    Boots = { "All" },
    Gloves = { "All" }
};
local u2 = {
    ["Steel Helmet"] = {
        ["Phantom Rider"] = true
    }
};
local ReplicatedStorage = game:GetService("ReplicatedStorage");
local Players = game:GetService("Players");
game:GetService("RunService");
local Modules = ReplicatedStorage:WaitForChild("Modules");
local Armors = ReplicatedStorage:WaitForChild("Armors");
local Sleeves = ReplicatedStorage:WaitForChild("Sleeves");
local WeldModule = require(Modules:WaitForChild("WeldModule"));
local Items = require(Modules:WaitForChild("Items"));
local LocalPlayer = Players.LocalPlayer;

return {
    UpdateArmors = function(p3, p4, p5, p6) -- Line: 51, Name: UpdateArmors
        -- upvalues: Items (copy), LocalPlayer (copy), Sleeves (copy), u2 (copy), Armors (copy), WeldModule (copy)
        if not (p4 and p4.Parent) then
            return;
        end;

        local v7 = p4:GetAttribute("HasCorpse") == true;
        local v8 = {};

        for _, child in pairs(p4:GetChildren()) do
            local Name = child.Name;

            if child:IsA("Model") and Name:sub(1, 6) == "Armor_" then
                local string_find_ret = string.find(Name, "/");

                if string_find_ret then
                    local v9 = tonumber(Name:sub(7, string_find_ret - 1));

                    if v9 then
                        local v10 = Name:sub(string_find_ret + 1);
                        local v11 = v8[v9];

                        if not v11 then
                            v11 = {
                                Skin = v10,
                                Models = {}
                            };
                            v8[v9] = v11;
                        end;

                        table.insert(v11.Models, child);
                    end;
                end;
            end;
        end;

        local Armors2 = p3:GetArmors(p5);
        local v12 = false;

        for i, v in pairs(v8) do
            local Skin = v.Skin;
            local v13 = v;
            local v14 = i;
            local v15 = false;

            for _, v2 in pairs(Armors2) do
                if v2.ID == v14 and v2.Skin == Skin then
                    v2.Found = true;
                    v15 = true;
                    break;
                end;
            end;

            if not v15 then
                v12 = true;

                for _, v2 in pairs(v13.Models) do
                    v2:Destroy();
                end;
            end;
        end;

        local v16 = {};
        local v17 = false;
        local v18 = {};
        local v19 = {};
        local v20 = false;
        local v21 = false;

        for _, v in pairs(Armors2) do
            local ID = v.ID;
            local Skin = v.Skin;
            local v22 = Items[ID];

            if v22 then
                local v23, v24;
                local v25 = 0;

                while true do
                    if v25 == 0 then
                        v25 = -1;
                        local ArmorType = v22.ArmorType;
                        v23 = v22.Name;

                        if LocalPlayer then
                            local v26 = Sleeves:FindFirstChild(v23);

                            if v26 and v26:FindFirstChild(Skin) then
                                local v24, v17;
                                local v27 = 0;

                                while true do
                                    if v27 == 0 then
                                        v27 = -1;

                                        if ArmorType == "Chestplate" then
                                            v27 = 1;
                                            continue;
                                        end;

                                        v27 = 3;
                                        continue;
                                    elseif v27 == 1 then
                                        v27 = -1;
                                        v24 = v;

                                        for i = #v18, 1, -1 do
                                            local v28;

                                            if v19[i] == "Shirt" then
                                                table.remove(v18, i);
                                                table.remove(v19, i);
                                                v28 = i;
                                            else
                                                v28 = i;
                                            end;
                                        end;

                                        v17 = true;
                                        v27 = 2;
                                        continue;
                                    elseif v27 == 2 then
                                        v27 = -1;
                                        table.insert(v18, v23 .. "/" .. Skin);
                                        table.insert(v19, ArmorType);
                                        v25 = 1;
                                        break;
                                    elseif v27 == 3 then
                                        v27 = -1;

                                        if ArmorType ~= "Shirt" or not v17 then
                                            v24 = v;
                                            v27 = 2;
                                            continue;
                                        end;

                                        v24 = v;
                                        break;
                                    else
                                        break;
                                    end;
                                end;

                                if v25 ~= -1 then
                                    continue;
                                end;
                            else
                                v24 = v;
                            end;
                        else
                            v24 = v;
                        end;

                        v25 = 1;
                        continue;
                    elseif v25 == 1 then
                        v25 = -1;
                        v20 = v22.HideHair and true or v20;

                        if u2[v23] then
                            v21 = u2[v23][Skin] ~= nil;
                        end;

                        local Attribute = v22.Attribute;

                        if p6 and (Attribute and not table.find(v16, Attribute)) then
                            table.insert(v16, "Armor_" .. Attribute);
                        end;

                        local Attachments = v24.Attachments;

                        if Attachments then
                            for _, v2 in Attachments do
                                local v29 = Items[v2.ID];

                                if v29 then
                                    local Attribute2 = v29.Attribute;

                                    if (not v29.MaxDurability or (tonumber(v2.Durability) or 0) > 0) and (p6 and (Attribute2 and not table.find(v16, Attribute2))) then
                                        table.insert(v16, "Armor_" .. Attribute2);
                                    end;
                                end;
                            end;
                        end;

                        if v24.Found then
                            v24.Found = nil;
                        else
                            v12 = true;

                            if not v7 then
                                local v30 = Armors:FindFirstChild(v23);

                                if v30 then
                                    local v31 = v30:FindFirstChild(Skin);

                                    if v31 then
                                        local v32 = WeldModule:FullyWeldModels(v31:Clone(), p4, true);

                                        for _, v2 in pairs(v32) do
                                            v2.Name = "Armor_" .. ID .. "/" .. Skin;
                                        end;
                                    end;
                                end;
                            end;
                        end;

                        break;
                    else
                        break;
                    end;
                end;
            end;
        end;

        for _, child in pairs(p4:GetChildren()) do
            if child.Name == "Hair" and child:IsA("Model") then
                local HairPart = child:FindFirstChild("HairPart");

                if HairPart then
                    HairPart.Transparency = (v20 or v7) and 1 or 0;
                end;
            end;
        end;

        if p4.Name ~= "Rig" then
            local Head = p4:FindFirstChild("Head");

            if Head then
                Head.Transparency = v7 and 1 or (v21 and 0.99 or 0);

                for _, child in Head:GetChildren() do
                    if child:IsA("Decal") then
                        child.Transparency = (v21 or v7) and 1 or 0;
                    end;
                end;
            end;
        end;

        if LocalPlayer then
            LocalPlayer:SetAttribute("ArmorSleeves", table.concat(v18, "^"));
        end;

        if p6 then
            for i, v in pairs(p6:GetAttributes()) do
                if i:sub(1, 6) == "Armor_" then
                    local v33 = v and table.find(v16, i);

                    if v33 then
                        table.remove(v16, v33);
                    else
                        p6:SetAttribute(i, nil);
                    end;
                end;
            end;

            for _, v in pairs(v16) do
                p6:SetAttribute(v, true);
            end;
        end;

        return v12;
    end,

    GetArmors = function(p34: table, p35: any, p36: string?, p37: string?) -- Line: 215, Name: GetArmors
        -- upvalues: Items (copy)
        if not p35 then
            return;
        end;

        local v38 = {};
        local v39 = {};

        for i, v in pairs(p35) do
            if v and (v ~= 0 and v.Amount > 0) then
                local v40 = Items[v.ID];

                if v40 ~= nil and (not v40.MaxDurability or (v.Durability or 0) > 0) then
                    local Resistances = v40.Resistances;
                    local v41, v42, v43;

                    if p36 then
                        if Resistances then
                            local v44 = Resistances[p36];

                            if v44 then
                                v41 = i;
                                v42 = v;
                                local v45 = false;

                                for _, v2 in pairs(type(v44) == "table" and v44 and v44 or { v44 }) do
                                    if v2 > 0 then
                                        v45 = true;
                                        break;
                                    end;
                                end;

                                if v45 then
                                    v43 = v40.Attribute;

                                    if not (p37 and (v43 == nil or not v43:find(p37))) then
                                        table.insert(v38, v42);
                                        table.insert(v39, v41);
                                    end;
                                end;
                            end;
                        end;
                    else
                        v41 = i;
                        v42 = v;
                        v43 = v40.Attribute;

                        if not (p37 and (v43 == nil or not v43:find(p37))) then
                            table.insert(v38, v42);
                            table.insert(v39, v41);
                        end;
                    end;
                end;
            end;
        end;

        return v38, v39;
    end,

    GetArmorTypes = function(p46) -- Line: 244, Name: GetArmorTypes
        -- upvalues: u1 (copy)
        return u1;
    end
};