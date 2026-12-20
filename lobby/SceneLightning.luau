-- ReplicatedStorage.Modules.Client.SceneLightning
-- Decompiled with Potassium's decompiler.

local Lighting = game:GetService("Lighting");
local RunService = game:GetService("RunService");
local v1 = {};
local Color3_fromRGB_ret = Color3.fromRGB(246, 246, 250);
local Color3_fromRGB_ret2 = Color3.fromRGB(235, 240, 255);
local u2 = {};
local u3 = {};
local u4 = nil;
local u5 = nil;
local u6 = nil;
local u7 = nil;
local u8 = nil;
local u9 = { {
        prop = "OutdoorAmbient",
        color = true,
        add = 0.2,
        capNight = 0.2,
        capDay = 0.74
    }, {
        prop = "Ambient",
        color = true,
        add = 0.17,
        capNight = 0.22,
        capDay = 0.37
    }, {
        prop = "Brightness",
        add = 1.3,
        capNight = 1.9,
        capDay = 1.95
    }, {
        prop = "ExposureCompensation",
        add = 2.4,
        capNight = 3,
        capDay = 2
    }, {
        prop = "Intensity",
        inst = "Bloom",
        add = 1.5,
        capNight = 3,
        capDay = 2.5
    }, {
        prop = "Threshold",
        inst = "Bloom",
        add = -1.4,
        floor = 0.7
    } };

local function getTargets() -- Line: 43
    -- upvalues: Lighting (copy), u5 (ref), u6 (ref)
    local v10 = Lighting:FindFirstChildOfClass("Atmosphere");

    if u5 and u6 == v10 then
        return u5;
    end;

    u5 = {};
    u6 = v10;
    local v11 = workspace.Terrain:FindFirstChildOfClass("Clouds");

    if v10 then
        table.insert(u5, { v10, "Color", Vector3.new(1, 1, 1) });
        table.insert(u5, { v10, "Decay", Vector3.new(0.95, 0.95, 0.95) });
    end;

    if v11 then
        table.insert(u5, { v11, "Color", Vector3.new(1, 1, 1) });
    end;

    return u5;
end;

local function getLights() -- Line: 61
    -- upvalues: u7 (ref), Color3_fromRGB_ret (copy), u8 (ref)
    if u7 and u7.Parent then
        return;
    end;

    local v12 = workspace:FindFirstChild("VFX") or workspace;
    u7 = Instance.new("Folder");
    u7.Name = "LightningLights";
    local Part = Instance.new("Part");
    Part.Name = "StrikeLight";
    Part.Anchored = true;
    Part.CanCollide = false;
    Part.CanQuery = false;
    Part.CanTouch = false;
    Part.CastShadow = false;
    Part.Transparency = 1;
    Part.Size = Vector3.new(1, 1, 1);
    local PointLight = Instance.new("PointLight");
    PointLight.Color = Color3_fromRGB_ret;
    PointLight.Range = 60;
    PointLight.Brightness = 0;
    PointLight.Shadows = true;
    PointLight.Enabled = false;
    PointLight.Parent = Part;
    Part.Parent = u7;
    u8 = PointLight;
    u7.Parent = v12;
end;

local function close(p13, p14) -- Line: 85
    local v15;

    if math.abs(p13.R - p14.R) < 0.006 and math.abs(p13.G - p14.G) < 0.006 then
        v15 = math.abs(p13.B - p14.B) < 0.006;
    else
        v15 = false;
    end;

    return v15;
end;

local function addColor(p16, p17: vector, p18: number) -- Line: 89
    return Color3.new(math.min(1, p16.R + p17.X * p18), math.min(1, p16.G + p17.Y * p18), (math.min(1, p16.B + p17.Z * p18)));
end;

local function makeKeys(p19: userdata) -- Line: 94
    local v20 = 0;
    local v21 = { { 0, 0 } };

    for i = 1, p19:NextInteger(1, 3) do
        local v22 = v20 + 0.02;
        local v23 = { v22, i == 1 and 1 or p19:NextNumber(0.55, 0.95) };
        table.insert(v21, v23);
        local v24 = v22 + p19:NextNumber(0.04, 0.08);
        local v25 = { v24, p19:NextNumber(0.08, 0.3) };
        table.insert(v21, v25);
        v20 = v24 + p19:NextNumber(0.03, 0.09);
        local _ = i;
    end;

    local v26 = { v20 + 0.02, p19:NextNumber(0.5, 0.8) };
    table.insert(v21, v26);
    local v27 = { v20 + p19:NextNumber(0.35, 0.6), 0 };
    table.insert(v21, v27);

    return v21;
end;

local function sample(p28: any, p29: number) -- Line: 110
    if p28[#p28][1] <= p29 then
        return nil;
    end;

    for i = 2, #p28 do
        local v30 = p28[i - 1];
        local v31 = p28[i];

        if p29 <= v31[1] then
            local v32 = (p29 - v30[1]) / math.max(v31[1] - v30[1], 0.0001);

            return v30[2] + (v31[2] - v30[2]) * v32;
        end;

        local _ = i;
    end;

    return 0;
end;

local function step() -- Line: 124
    -- upvalues: u2 (copy), sample (copy), getTargets (copy), Lighting (copy), u9 (copy), u8 (ref), u3 (copy), u4 (ref)
    local os_clock_ret = os.clock();
    local v33 = 0;
    local v34 = 0;

    for i = #u2, 1, -1 do
        local v35 = u2[i];
        local v36 = sample(v35.keys, os_clock_ret - v35.t0);
        local v37;

        if v36 == nil then
            table.remove(u2, i);
            v37 = i;
        else
            v33 = math.max(v33, v36 * v35.strength);
            v34 = math.max(v34, v36 * v35.near);
            v37 = i;
        end;
    end;

    for _, v in getTargets() do
        local v38 = v[1];
        local v39 = v[2];
        local v40 = v[3];
        local v41 = v38[v39];

        if v.written == nil then
            v.base = v41;
        else
            local written = v.written;
            local v42;

            if math.abs(v41.R - written.R) < 0.006 and math.abs(v41.G - written.G) < 0.006 then
                v42 = math.abs(v41.B - written.B) < 0.006;
            else
                v42 = false;
            end;

            if not v42 then
                v.base = v41;
            end;
        end;

        if v33 > 0.001 then
            local base = v.base;
            local math_min_ret = math.min(v33, 1);
            v38[v39] = Color3.new(math.min(1, base.R + v40.X * math_min_ret), math.min(1, base.G + v40.Y * math_min_ret), (math.min(1, base.B + v40.Z * math_min_ret)));
            v.written = v38[v39];
        else
            if v.written ~= nil then
                v38[v39] = v.base;
            end;

            v.written = nil;
        end;
    end;

    local u43 = v33 * v33;
    local ClockTime = Lighting.ClockTime;
    local v44 = ClockTime >= 18.5 and true or ClockTime < 5.5;

    for _, v in u9 do
        local prop = v.prop;
        local v45;

        if v.inst then
            v45 = Lighting:FindFirstChild(v.inst);
        else
            v45 = Lighting;
        end;

        if v45 then
            local v46 = v45[prop];
            local v47;

            if v.written == nil then
                v47 = false;
            elseif v.color then
                local written = v.written;

                if math.abs(v46.R - written.R) < 0.006 and math.abs(v46.G - written.G) < 0.006 then
                    v47 = math.abs(v46.B - written.B) < 0.006;
                else
                    v47 = false;
                end;
            else
                v47 = math.abs(v46 - v.written) < 0.002;
            end;

            if not v47 then
                v.base = v46;
            end;

            if u43 > 0.001 then
                local u48;

                if v44 then
                    u48 = v.capNight;
                else
                    u48 = v.capDay;
                end;

                if v.color then
                    local base = v.base;

                    local function ch(p49) -- Line: 172
                        -- upvalues: u48 (copy), v (copy), u43 (copy)
                        local math_min_ret = math.min(u48, p49 + v.add * u43);

                        return math.max(p49, math_min_ret);
                    end;

                    local Color3_new = Color3.new;
                    local R = base.R;
                    local math_min_ret = math.min(u48, R + v.add * u43);
                    local math_max_ret = math.max(R, math_min_ret);
                    local G = base.G;
                    local math_min_ret2 = math.min(u48, G + v.add * u43);
                    local math_max_ret2 = math.max(G, math_min_ret2);
                    local B = base.B;
                    local math_min_ret3 = math.min(u48, B + v.add * u43);
                    v45[prop] = Color3_new(math_max_ret, math_max_ret2, (math.max(B, math_min_ret3)));
                elseif v.floor then
                    local base = v.base;
                    local math_max_ret = math.max(v.floor, v.base + v.add * u43);
                    v45[prop] = math.min(base, math_max_ret);
                else
                    local base = v.base;
                    local math_min_ret = math.min(u48, v.base + v.add * u43);
                    v45[prop] = math.max(base, math_min_ret);
                end;

                v.written = v45[prop];
            else
                if v.written ~= nil and v47 then
                    v45[prop] = v.base;
                end;

                v.written = nil;
            end;
        end;
    end;

    if u8 then
        u8.Brightness = v34 * 20;
        u8.Enabled = v34 > 0.01;
    end;

    for i = #u3, 1, -1 do
        local v50 = u3[i];
        local v51 = sample(v50.keys, os_clock_ret - v50.t0);
        local v52;

        if v51 == nil then
            v50.model:Destroy();
            table.remove(u3, i);
            v52 = i;
        else
            local v53 = 1 - math.clamp(v51 * 1.6, 0, 1);
            v52 = i;

            for _, v in v50.parts do
                v.Transparency = v53;
            end;

            v50.glow.FillTransparency = v53;
            v50.glow.OutlineTransparency = math.min(1, v53 + 0.55);
        end;
    end;

    if #u2 == 0 and (#u3 == 0 and v33 <= 0.001) then
        if u4 then
            u4:Disconnect();
            u4 = nil;
        end;

        if u8 then
            u8.Enabled = false;
        end;
    end;
end;

local function ensureRunning() -- Line: 219
    -- upvalues: u4 (ref), RunService (copy), step (copy)
    if not u4 then
        u4 = RunService.RenderStepped:Connect(step);
    end;
end;

local function buildBolt(u54: userdata, p55: vector, p56: number) -- Line: 226
    -- upvalues: Color3_fromRGB_ret2 (copy)
    local Model = Instance.new("Model");
    Model.Name = "LightningBolt";
    local u57 = {};

    local function segment(p58: vector, p59: vector, p60: number) -- Line: 230
        -- upvalues: Color3_fromRGB_ret2 (ref), Model (copy), u57 (copy)
        local Magnitude = (p59 - p58).Magnitude;

        if Magnitude < 0.05 then
            return;
        end;

        local Part = Instance.new("Part");
        Part.Anchored = true;
        Part.CanCollide = false;
        Part.CanQuery = false;
        Part.CanTouch = false;
        Part.CastShadow = false;
        Part.Material = Enum.Material.Neon;
        Part.Color = Color3_fromRGB_ret2;
        Part.Transparency = 1;
        Part.Size = Vector3.new(p60, p60, Magnitude);
        Part.CFrame = CFrame.lookAt((p58 + p59) / 2, p59);
        Part.Parent = Model;
        table.insert(u57, Part);
    end;

    local function zigzag(p61: vector, p62: vector, p63: number, p64: number, p65: number) -- Line: 245
        -- upvalues: u54 (copy), segment (copy)
        local v66 = p62 - p61;
        local v67 = v66:Cross(Vector3.new(1, 0, 0));
        local Unit = (v67.Magnitude < 0.001 and Vector3.new(0, 0, 1) or v67).Unit;
        local v68 = v66.Unit:Cross(Unit);
        local v69 = { p61 };

        for i = 1, p63 - 1 do
            local v70 = i / p63;
            local v71 = p64 * math.sin(v70 * 3.141592653589793) ^ 0.5;
            local v72 = p61 + v66 * v70 + Unit * u54:NextNumber(-v71, v71) + v68 * u54:NextNumber(-v71, v71);
            table.insert(v69, v72);
            local _ = i;
        end;

        table.insert(v69, p62);

        for i = 1, #v69 - 1 do
            segment(v69[i], v69[i + 1], p65);
            local _ = i;
        end;

        return v69;
    end;

    local v73 = u54:NextNumber(-80, 80);
    local v74 = zigzag(p55 + Vector3.new(v73, 650, u54:NextNumber(-80, 80)), p55, u54:NextInteger(14, 20), 40, p56);

    for i = 1, u54:NextInteger(1, 3) do
        local math_floor_ret = math.floor(#v74 * 0.6);
        local v75 = v74[u54:NextInteger(2, (math.max(2, math_floor_ret)))];
        local v76 = u54:NextNumber(80, 220);
        local v77 = u54:NextNumber(-1, 1);
        local v78 = -u54:NextNumber(0.6, 1.4);
        zigzag(v75, v75 + Vector3.new(v77, v78, u54:NextNumber(-1, 1)).Unit * v76, u54:NextInteger(5, 8), 18, p56 * 0.55);
        local _ = i;
    end;

    Model.Parent = workspace:FindFirstChild("VFX") or workspace;

    return Model, u57;
end;

function v1.Play(p79: vector, p80: number?) -- Line: 277
    -- upvalues: makeKeys (copy), getLights (copy), u8 (ref), u2 (copy), buildBolt (copy), u3 (copy), u4 (ref), RunService (copy), step (copy)
    if typeof(p79) ~= "Vector3" then
        return;
    end;

    local workspace_CurrentCamera = workspace.CurrentCamera;

    if not workspace_CurrentCamera then
        return;
    end;

    local Position = workspace_CurrentCamera.CFrame.Position;
    local Magnitude = Vector3.new(p79.X - Position.X, 0, p79.Z - Position.Z).Magnitude;

    if Magnitude > 2600 then
        return;
    end;

    local Random_new_ret = Random.new(p80 or os.clock() * 1000);
    local math_clamp_ret = math.clamp(1.3 - Magnitude / 2000, 0.3, 1);
    local v81 = makeKeys(Random_new_ret);
    getLights();

    if u8 then
        u8.Parent.Position = p79 + Vector3.new(0, 25, 0);
    end;

    local v82 = {
        t0 = os.clock(),
        keys = v81,
        strength = math_clamp_ret,
        near = Magnitude < 300 and (1 - Magnitude / 300 or 0) or 0
    };
    table.insert(u2, v82);

    if Random_new_ret:NextNumber() < 0.75 then
        local v83, v84 = buildBolt(Random_new_ret, p79, (math.clamp(0.35 + Magnitude / 600, 0.4, 3)));
        local Highlight = Instance.new("Highlight");
        Highlight.Name = "BoltGlow";
        Highlight.FillColor = Color3.new(1, 1, 1);
        Highlight.OutlineColor = Color3.new(1, 1, 1);
        Highlight.FillTransparency = 1;
        Highlight.OutlineTransparency = 1;
        Highlight.DepthMode = Enum.HighlightDepthMode.Occluded;
        Highlight.Adornee = v83;
        Highlight.Parent = v83;
        local v85 = {
            model = v83,
            parts = v84,
            glow = Highlight,
            t0 = os.clock(),
            keys = v81
        };
        table.insert(u3, v85);
    end;

    if not u4 then
        u4 = RunService.RenderStepped:Connect(step);
    end;
end;

return v1;