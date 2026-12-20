-- ReplicatedStorage.Modules.ReloadLoop
-- Decompiled with Potassium's decompiler.

local RunService = game:GetService("RunService");
local u1 = {
    RightArm = true,
    LeftArm = true
};

return function(u2: userdata, p3: userdata) -- Line: 17
    -- upvalues: u1 (copy), RunService (copy)
    local Animation = u2.Animation;

    if Animation then
        Animation = Animation:GetAttribute("LoopEnd");
    end;

    u2.Looped = true;

    if type(Animation) ~= "number" or (Animation <= 0 or u2.Length > 0 and u2.Length <= Animation) then
        u2.Stopped:Once(function() -- Line: 22
            -- upvalues: u2 (copy)
            u2.Looped = false;
        end);

        return u2.Length;
    end;

    local u4 = {};

    for _, descendant in p3:GetDescendants() do
        if descendant:IsA("Motor6D") and (descendant.Part1 and u1[descendant.Part1.Name]) then
            table.insert(u4, {
                Motor = descendant
            });
        end;
    end;

    local u5 = nil;
    local u6 = false;
    local u11 = RunService.Stepped:Connect(function(p7, p8) -- Line: 35
        -- upvalues: u6 (ref), u5 (ref), u4 (copy), u2 (copy), Animation (copy)
        if u6 then
            u6 = false;
            u5 = os.clock();

            for _, v in u4 do
                v.Offset = v.Motor.Transform:Inverse() * v.Before;
            end;
        end;

        if u5 then
            local v9 = (os.clock() - u5) / 0.2;

            if v9 >= 1 then
                u5 = nil;
            else
                local v10 = v9 * v9 * (3 - 2 * v9);

                for _, v in u4 do
                    local Motor = v.Motor;
                    Motor.Transform = Motor.Transform * v.Offset:Lerp(CFrame.identity, v10);
                end;
            end;
        end;

        if Animation <= u2.TimePosition + p8 * u2.Speed then
            for _, v in u4 do
                v.Before = v.Motor.Transform;
            end;

            u2.TimePosition = 0;
            u6 = true;
        end;
    end);
    u2.Stopped:Once(function() -- Line: 63
        -- upvalues: u11 (copy), u2 (copy)
        u11:Disconnect();
        u2.Looped = false;
    end);

    return Animation;
end;