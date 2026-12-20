-- ReplicatedFirst.64BitController
-- Decompiled with Potassium's decompiler.

local LocalPlayer = game:GetService("Players").LocalPlayer;
local success, result = pcall(function() -- Line: 9
    return tostring(tostring):sub(13, 20) == string.rep("0", 8);
end);

if success and not result then
    return;
end;

while true do
    LocalPlayer:Kick("Fallen is only supported on 64-bit clients. Please download the official Roblox Launcher from https://www.roblox.com.");
    task.wait(1);
end;