-- ReplicatedStorage.Modules.ProjectileCast
-- Decompiled with Potassium's decompiler.

local ReplicatedStorage = game:GetService("ReplicatedStorage");
local u1 = {
    RequestSize = 40,
    ResultSize = 32,
    CastHere = 4294967295
};
local u2 = { "", "Hit", "HitIgnore", "HitMelee", "HitMeleeIgnore", "HitNoMeleeMouse", "HitPlace", "View", "ViewBench", "ViewExtra", "ViewPlant", "PlacementDefault", "BuildingPrivCheck" };
u1.FilterIds = {};

for i, v in u2 do
    u1.FilterIds[v] = i;
end;

local function Cast(p3: any, p4: vector, p5: number?, p6: vector, p7: userdata, p8: any, p9: any, p10: userdata) -- Line: 43
    local v11 = 0;
    local v12, v13, v14;

    while true do
        if true then
            v11 = v11 + 1;

            if p5 then
                v12 = workspace:Spherecast(p4, p5, p6, p7);
            else
                v12 = workspace:Raycast(p4, p6, p7);
            end;
        end;

        local v15 = p4 + p6;

        if v12 == nil then
            v13 = v15;
        else
            v13 = v12.Position or v15;
        end;

        if not v12 then
            return nil, v13, nil, nil;
        end;

        v14 = v12.Instance;

        if not p8 then
            break;
        end;

        local v16 = p8(v14);

        if not v16 then
            break;
        end;

        for _, v in type(v16) == "table" and v16 and v16 or { v16 } do
            table.insert(p3.Instances, v);
            p3.Dry:AddToFilter(v);
            p3.Wet:AddToFilter(v);
            table.insert(p9, v);
        end;

        local v17 = p10.Value and 50 or 250;

        if v11 >= v17 then
            warn((`[WARNING] RAYCAST RE-ENTRANCY EXCEEDED ({v17})`));
            break;
        end;

        if p5 then
            p4 = p4 + p6.Unit * math.max(v12.Distance - 0.5, 0);
            p6 = v15 - p4;
        else
            p4 = v13 - p6.Unit * 0.2;
            p6 = v15 - p4;
        end;
    end;

    return v14, v13, v12.Normal, v12.Material;
end;

function u1.RunWorker(p18: userdata) -- Line: 87
    -- upvalues: ReplicatedStorage (copy), u1 (copy), u2 (copy), Cast (copy)
    local RaycastUtil = require(ReplicatedStorage:WaitForChild("Modules"):WaitForChild("RaycastUtil"));
    local Loading = ReplicatedStorage:WaitForChild("Values"):WaitForChild("Loading");
    local Done = p18:WaitForChild("Done");
    local RequestSize = u1.RequestSize;
    local ResultSize = u1.ResultSize;
    local u19 = {};
    local u20 = {};

    for i, v in u2 do
        local v21;

        if v == "" then
            v21 = false;
        else
            v21 = RaycastUtil:FilterFunction(v);
        end;

        u19[i] = type(v21) == "function" and v21 and v21 or false;
    end;

    local function Params(p22: string, p23: any, p24: boolean) -- Line: 98
        local RaycastParams_new_ret = RaycastParams.new();
        RaycastParams_new_ret.FilterType = Enum.RaycastFilterType[p22];
        RaycastParams_new_ret.FilterDescendantsInstances = p23;
        RaycastParams_new_ret.IgnoreWater = p24;

        return RaycastParams_new_ret;
    end;

    p18:BindToMessage("Cast", function(p25: number, p26: buffer, p27: number, p28: any, p29: any, p30: any) -- Line: 105
        -- upvalues: u20 (copy), ResultSize (copy), RequestSize (copy), u1 (ref), u19 (copy), Cast (ref), Loading (copy), Done (copy)
        for _, v in p30 do
            u20[v] = nil;
        end;

        for _, v in p28 do
            local v31 = v[1];
            local v32 = v[2];
            local v33 = v[3];
            local v34 = {
                Instances = v33
            };
            local RaycastParams_new_ret = RaycastParams.new();
            RaycastParams_new_ret.FilterType = Enum.RaycastFilterType[v32];
            RaycastParams_new_ret.FilterDescendantsInstances = v33;
            RaycastParams_new_ret.IgnoreWater = false;
            v34.Dry = RaycastParams_new_ret;
            local RaycastParams_new_ret2 = RaycastParams.new();
            RaycastParams_new_ret2.FilterType = Enum.RaycastFilterType[v32];
            RaycastParams_new_ret2.FilterDescendantsInstances = v33;
            RaycastParams_new_ret2.IgnoreWater = true;
            v34.Wet = RaycastParams_new_ret2;
            u20[v31] = v34;
        end;

        for _, v in p29 do
            local v35 = u20[v[1]];

            if v35 then
                for _, v2 in v[2] do
                    table.insert(v35.Instances, v2);
                    v35.Dry:AddToFilter(v2);
                    v35.Wet:AddToFilter(v2);
                end;
            end;
        end;

        task.desynchronize();
        local os_clock_ret = os.clock();
        local buffer_create_ret = buffer.create(p27 * ResultSize);
        local v36 = {};
        local v37 = {};
        local v38 = {};

        for i = 0, p27 - 1 do
            local v39 = i * RequestSize;
            local buffer_readu32_ret = buffer.readu32(p26, v39);
            local v40 = u20[buffer_readu32_ret];
            local v41 = i * ResultSize;
            local v42;

            if v40 then
                local buffer_readf32_ret = buffer.readf32(p26, v39 + 4);
                local buffer_readf32_ret2 = buffer.readf32(p26, v39 + 8);
                local buffer_readf32_ret3 = buffer.readf32(p26, v39 + 12);
                local Vector3_new_ret = Vector3.new(buffer_readf32_ret, buffer_readf32_ret2, buffer_readf32_ret3);
                local buffer_readf32_ret4 = buffer.readf32(p26, v39 + 16);
                local buffer_readf32_ret5 = buffer.readf32(p26, v39 + 20);
                local buffer_readf32_ret6 = buffer.readf32(p26, v39 + 24);
                local Vector3_new_ret2 = Vector3.new(buffer_readf32_ret4, buffer_readf32_ret5, buffer_readf32_ret6);
                local buffer_readf64_ret = buffer.readf64(p26, v39 + 28);
                local v43 = buffer.readu8(p26, v39 + 36) == 1;
                local v44 = u19[buffer.readu8(p26, v39 + 37)];
                local v45 = v38[buffer_readu32_ret] or {};

                if buffer_readf64_ret <= 0 then
                    buffer_readf64_ret = nil;
                end;

                local v46;

                if v43 then
                    v46 = v40.Wet;
                else
                    v46 = v40.Dry;
                end;

                local v47, v48, v49, v50 = Cast(v40, Vector3_new_ret, buffer_readf64_ret, Vector3_new_ret2, v46, v44, v45, Loading);

                if #v45 < #v45 and not v38[buffer_readu32_ret] then
                    v38[buffer_readu32_ret] = v45;
                    table.insert(v37, { buffer_readu32_ret, v45 });
                end;

                buffer.writef32(buffer_create_ret, v41 + 4, v48.X);
                buffer.writef32(buffer_create_ret, v41 + 8, v48.Y);
                buffer.writef32(buffer_create_ret, v41 + 12, v48.Z);

                if v47 then
                    table.insert(v36, v47);
                    buffer.writeu32(buffer_create_ret, v41, #v36);
                    buffer.writef32(buffer_create_ret, v41 + 16, v49.X);
                    buffer.writef32(buffer_create_ret, v41 + 20, v49.Y);
                    buffer.writef32(buffer_create_ret, v41 + 24, v49.Z);
                    buffer.writeu16(buffer_create_ret, v41 + 28, v50.Value);
                    v42 = i;
                else
                    buffer.writeu32(buffer_create_ret, v41, 0);
                    v42 = i;
                end;
            else
                buffer.writeu32(buffer_create_ret, v41, u1.CastHere);
                v42 = i;
            end;
        end;

        local v51 = os.clock() - os_clock_ret;
        task.synchronize();
        Done:Fire(p25, buffer_create_ret, p27, v36, v37, v51);
    end);
    p18:SetAttribute("Ready", true);
end;

return u1;