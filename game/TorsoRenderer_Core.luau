-- Players.Togglewidget0157.PlayerScripts.TorsoRenderer.Core
-- Decompiled with Potassium's decompiler.

local u1 = {};
local u2 = { { 30, 60 }, { 75, 40 }, { 150, 30 }, { 300, 15 }, { 500, 10 }, { (1 / 0), 5 } };
local u3 = { { 0.10471975511965978, 2 }, { 0.2617993877991494, 1.5 } };
u1.MaxHz = 60;

local function Rotations(p4: number, p5: number, p6: boolean) -- Line: 29
    local CFrame_Angles_ret = CFrame.Angles(p6 and 0 or -p4, p5, 0);

    if p6 then
        return CFrame_Angles_ret, CFrame.identity;
    end;

    return CFrame_Angles_ret, CFrame.Angles(-p4, p5 * 0.5, 0);
end;

local Random_new_ret = Random.new();

local function NextOnRhythm(p7: number, p8: number, p9: number) -- Line: 41
    if p9 < p7 then
        return p7;
    end;

    return p7 + (math.floor((p9 - p7) / p8) + 1) * p8;
end;

function u1.SetLook(p10: any, p11: userdata, p12: number, p13: number, p14: boolean, p15: number, p16: boolean?) -- Line: 46
    -- upvalues: Random_new_ret (copy)
    local v17 = p10[p11];

    if v17 then
        if not v17.Moving then
            local NextDraw = v17.NextDraw;
            local Interval = v17.Interval;

            if p15 >= NextDraw then
                NextDraw = NextDraw + (math.floor((p15 - NextDraw) / Interval) + 1) * Interval;
            end;

            v17.NextDraw = NextDraw;
        end;
    else
        v17 = {
            Neck = nil,
            Waist = nil,
            NeckC0 = nil,
            WaistC0 = nil,
            Head = nil,
            LookedAt = 0,
            NextStep = (1 / 0),
            Moving = false,
            Interval = 0.016666666666666666,
            NeckRot = CFrame.identity,
            WaistRot = CFrame.identity,
            NeckPrev = CFrame.identity,
            WaistPrev = CFrame.identity,
            NeckTarget = CFrame.identity,
            WaistTarget = CFrame.identity,
            Own = p16 == true,
            NextDraw = p15 + Random_new_ret:NextNumber() / 60
        };
        p10[p11] = v17;
    end;

    local CFrame_Angles_ret = CFrame.Angles(p14 and 0 or -p12, p13, 0);
    local v18;

    if p14 then
        v18 = CFrame.identity;
    else
        v18 = CFrame.Angles(-p12, p13 * 0.5, 0);
    end;

    v17.NeckTarget = CFrame_Angles_ret;
    v17.WaistTarget = v18;
    v17.LookedAt = p15;

    if v17.NextStep == (1 / 0) then
        v17.NextStep = p15;
    end;

    v17.Moving = true;
end;

local function FindJoints(p19: userdata, p20: any) -- Line: 72
    if p20.Neck and (p20.Neck.Parent and (p20.Waist and p20.Waist.Parent)) then
        return true;
    end;

    local Head = p19:FindFirstChild("Head");
    local UpperTorso = p19:FindFirstChild("UpperTorso");
    local v21;

    if Head then
        v21 = Head:FindFirstChild("NewNeck");
    else
        v21 = Head;
    end;

    local v22;

    if UpperTorso then
        v22 = UpperTorso:FindFirstChild("NewWaist");
    else
        v22 = UpperTorso;
    end;

    local v23;

    if Head then
        v23 = Head:FindFirstChild("Neck");
    else
        v23 = Head;
    end;

    if UpperTorso then
        UpperTorso = UpperTorso:FindFirstChild("Waist");
    end;

    if not (v21 and (v22 and (v23 and UpperTorso))) then
        return false;
    end;

    p20.Neck = v21;
    p20.Waist = v22;
    p20.Head = Head;
    local C0 = UpperTorso.C0;
    p20.NeckC0 = v23.C0;
    p20.WaistC0 = C0;

    return true;
end;

local function Step(p24: any, p25: number) -- Line: 86
    while p24.NextStep <= p25 do
        local math_clamp_ret = math.clamp((p24.NextStep - p24.LookedAt) / 0.5, 0, 1);
        local WaistRot = p24.WaistRot;
        p24.NeckPrev = p24.NeckRot;
        p24.WaistPrev = WaistRot;
        p24.NeckRot = p24.NeckRot:Lerp(p24.NeckTarget, math_clamp_ret);
        p24.WaistRot = p24.WaistRot:Lerp(p24.WaistTarget, math_clamp_ret);

        if math_clamp_ret >= 1 then
            local WaistTarget = p24.WaistTarget;
            p24.NeckRot = p24.NeckTarget;
            p24.WaistRot = WaistTarget;
            p24.NextStep = (1 / 0);

            return;
        end;

        p24.NextStep = p24.NextStep + 0.05;
    end;
end;

function u1.Rate(p26: any, p27: vector, p28: boolean) -- Line: 102
    -- upvalues: u2 (copy), u3 (copy)
    if p28 then
        return 60;
    end;

    local v29 = p27 - p26.Position;
    local Magnitude = v29.Magnitude;
    local v30 = 5;

    for _, v in u2 do
        if Magnitude <= v[1] then
            v30 = v[2];
            break;
        end;
    end;

    if Magnitude > 0.001 then
        local v31 = p26.Look:Dot(v29 / Magnitude);
        local math_clamp_ret = math.clamp(v31, -1, 1);
        local math_acos_ret = math.acos(math_clamp_ret);

        if p26.HalfFov + 0.17453292519943295 < math_acos_ret then
            return math.min(v30, 5);
        end;

        for _, v in u3 do
            if math_acos_ret <= v[1] then
                v30 = v30 * v[2];
                break;
            end;
        end;
    end;

    return math.min(v30, 60);
end;

function u1.View(p32: userdata) -- Line: 123
    local CFrame2 = p32.CFrame;
    local ViewportSize = p32.ViewportSize;
    local v33 = math.rad(p32.FieldOfView) / 2;
    local v34 = math.tan(v33) * ViewportSize.X / math.max(ViewportSize.Y, 1);
    local math_atan_ret = math.atan(v34);

    return {
        Position = CFrame2.Position,
        Look = CFrame2.LookVector,
        HalfFov = math.max(v33, math_atan_ret)
    };
end;

function u1.Compute(p35: any, p36: number, p37: any, p38: boolean, p39: any) -- Line: 133
    -- upvalues: FindJoints (copy), Step (copy), u1 (copy)
    local v40 = 0;
    local v41 = 0;

    for i, v in p35 do
        if i.Parent then
            if (not p38 or p36 >= v.NextDraw) and (v.Moving and FindJoints(i, v)) then
                Step(v, p36);
                local v42 = v.NextStep == (1 / 0);

                if not v42 and p38 then
                    local v43 = 1 / u1.Rate(p37, v.Head.Position, v.Own);
                    v.Interval = v43;
                    local v44 = v.NextDraw + v43;

                    if p36 >= v44 then
                        v44 = v44 + (math.floor((p36 - v44) / v43) + 1) * v43;
                    end;

                    v.NextDraw = v44;
                end;

                local v45, v46;

                if v42 then
                    v45 = v.NeckRot;
                    v46 = v.WaistRot;
                    v.Moving = false;
                else
                    local v47 = 1 - math.clamp((v.NextStep - p36) / 0.05, 0, 1);
                    v45 = v.NeckPrev:Lerp(v.NeckRot, v47);
                    v46 = v.WaistPrev:Lerp(v.WaistRot, v47);
                end;

                local v48 = v.NeckC0 * v45;
                p39[v41 + 1] = v.Neck;
                p39[v41 + 2] = v48;
                local v49 = v.WaistC0 * v46;
                p39[v41 + 3] = v.Waist;
                p39[v41 + 4] = v49;
                v41 = v41 + 4;
                v40 = v40 + 1;
            end;
        else
            p35[i] = nil;
        end;
    end;

    p39.n = v41;

    return v40;
end;

function u1.Write(p50) -- Line: 174
    for i = 1, p50.n, 2 do
        p50[i].C0 = p50[i + 1];
        local _ = i;
    end;
end;

return u1;