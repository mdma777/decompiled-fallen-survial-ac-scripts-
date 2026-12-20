-- ReplicatedStorage.Modules.Client.ConfirmModule
-- Decompiled with Potassium's decompiler.

local ReplicatedStorage = game:GetService("ReplicatedStorage");
local PlayerScripts = game:GetService("Players").LocalPlayer:WaitForChild("PlayerScripts");
local shared_UIConstants = shared.UIConstants;
local Color3_new_ret = Color3.new(1, 1, 1);
local Client = ReplicatedStorage:WaitForChild("Modules"):WaitForChild("Client");
local SoundModule = require(Client:WaitForChild("SoundModule"));
local NumberUtil = require(ReplicatedStorage:WaitForChild("Modules"):WaitForChild("Shared"):WaitForChild("NumberUtil"));
local OpenCaps = PlayerScripts:WaitForChild("InterfaceController"):WaitForChild("NavBarUIModule"):WaitForChild("ShopUIModule"):WaitForChild("OpenCaps");
local u1 = nil;

return {
    Prompt = function(p2: string, p3: string, ...) -- Line: 39
        -- upvalues: u1 (ref), shared_UIConstants (copy), NumberUtil (copy), SoundModule (copy), Color3_new_ret (copy), OpenCaps (copy)
        if u1 ~= nil then
            return false;
        end;

        u1 = {};
        local u4 = nil;
        local u5 = shared_UIConstants.FRAME_CONFIRM:Clone();
        local u6 = false;
        local v7, v8, v9, u10 = ...;
        local u11 = p2 == "BuyCase";
        local u12 = p2 == "GiftCase";
        local v13 = p2 == "GiftBundle";
        local u14 = u11 or u12;
        local u15 = nil;
        local u16 = 0;
        local u17 = nil;
        local u18;

        if u12 then
            u17 = tostring(v7 or "");
            u16 = tonumber(v8) or 0;
            u18 = v9;
        elseif v13 then
            u17 = tostring(v7 or "");
            u18 = v9;
        else
            u15 = v7;
            u18 = v8;

            if u11 then
                u16 = tonumber(u15) or 0;
            end;
        end;

        local u19;

        if p2 == "Sell" then
            local v20 = select(4, ...);
            u19 = tonumber(v20);
        else
            u19 = nil;
        end;

        local u21;

        if u11 then
            u21 = p3;
        else
            u21 = nil;
        end;

        local u22;

        if u12 or v13 then
            u22 = p3;
        else
            u22 = nil;
        end;

        local u23 = 1;
        local u24;

        if u14 and u16 > 0 then
            local math_floor_ret = math.floor((shared.PlayerData and shared.PlayerData.BottleCaps or 0) / u16);
            u24 = math.max(1, math_floor_ret);
        else
            u24 = 1;
        end;

        if u12 then
            u24 = math.min(u24, 100);
        end;

        local function applyCount(p25: number) -- Line: 81
            -- upvalues: u23 (ref), u24 (ref), u11 (copy), u5 (copy), u21 (copy), NumberUtil (ref), u16 (ref), u12 (copy), u10 (copy), u22 (copy), u17 (ref)
            u23 = math.clamp(p25, 1, u24);

            if not u11 then
                if u12 then
                    u5.Message.Text = string.format("Gift %s (<font color=\"#FFDC5D\">%d</font>) to @%s", u10 or (u22 or ""), u23, u17 or "");
                    u5.BuyAmount.Text = "-" .. NumberUtil:FormatNumber(u16 * u23);
                end;

                return;
            end;

            u5.Message.Text = string.format("Purchasing (<font color=\"#FFDC5D\">%d</font>) %s", u23, u21 or "");
            u5.BuyAmount.Text = "-" .. NumberUtil:FormatNumber(u16 * u23);
        end;

        task.defer(function() -- Line: 94
            -- upvalues: u19 (copy), u4 (ref), u5 (copy), u6 (ref), u18 (ref)
            if u19 then
                for i = u19, 1, -1 do
                    if u4 ~= nil then
                        return;
                    end;

                    u5.Options.Yes.Detail.Frame.TextLabel.Text = "Yes(" .. i .. ")";
                    task.wait(1);
                    local _ = i;
                end;

                if u4 ~= nil then
                    return;
                end;

                u5.Options.Yes.Detail.Frame.TextLabel.Text = "Yes";
                u6 = true;

                return;
            end;

            if u18 then
                u5.Options.Yes.Detail.Frame.TextLabel.Text = "Yes";
                u6 = true;

                return;
            end;

            for i = 1, -1, -1 do
                if u4 ~= nil then
                    break;
                end;

                if i == -1 then
                    u5.Options.Yes.Detail.Frame.TextLabel.Text = "Yes";
                    break;
                end;

                u5.Options.Yes.Detail.Frame.TextLabel.Text = "Yes(" .. i .. ")";
                task.wait(1);
                local _ = i;
            end;

            u6 = true;
        end);
        table.insert(u1, u5.Options.Yes.MouseEnter:Connect(function() -- Line: 122
            -- upvalues: SoundModule (ref), u5 (copy), Color3_new_ret (ref)
            SoundModule.PlaySound("Hover");
            u5.Options.Yes.Detail.Frame.UIStroke.Color = Color3_new_ret;
        end));
        table.insert(u1, u5.Options.Yes.MouseLeave:Connect(function() -- Line: 127
            -- upvalues: u5 (copy)
            local UIStroke = u5.Options.Yes.Detail.Frame.UIStroke;
            UIStroke.Color = UIStroke:GetAttribute("ColorDefault");
        end));
        table.insert(u1, u5.Options.Yes.MouseButton1Click:Connect(function() -- Line: 131
            -- upvalues: u6 (ref), SoundModule (ref), u4 (ref), u14 (copy), u16 (ref), u23 (ref), u15 (ref), OpenCaps (ref)
            if not u6 then
                return;
            end;

            SoundModule.PlaySound("Click");
            u4 = true;
            local v26;

            if u14 then
                v26 = u16 * u23;
            else
                v26 = u15 or 0;
            end;

            if shared.PlayerData and (shared.PlayerData.BottleCaps and shared.PlayerData.BottleCaps < v26) then
                OpenCaps:Fire();
            end;
        end));
        table.insert(u1, u5.Options.No.MouseEnter:Connect(function() -- Line: 143
            -- upvalues: SoundModule (ref), u5 (copy), Color3_new_ret (ref)
            SoundModule.PlaySound("Hover");
            u5.Options.No.Detail.Frame.UIStroke.Color = Color3_new_ret;
        end));
        table.insert(u1, u5.Options.No.MouseLeave:Connect(function() -- Line: 148
            -- upvalues: u5 (copy)
            local UIStroke = u5.Options.No.Detail.Frame.UIStroke;
            UIStroke.Color = UIStroke:GetAttribute("ColorDefault");
        end));
        table.insert(u1, u5.Options.No.MouseButton1Click:Connect(function() -- Line: 152
            -- upvalues: SoundModule (ref), u4 (ref)
            SoundModule.PlaySound("Click");
            u4 = false;
        end));

        for _, descendant in ipairs(u5:GetDescendants()) do
            if descendant:IsA("GuiButton") then
                local v27 = tonumber(descendant.Name:match("Increase(%d+)"));
                local v28 = tonumber(descendant.Name:match("Decrease(%d+)"));

                if v27 or v28 then
                    descendant.Visible = u14;

                    if u14 then
                        local u29 = (v27 or 0) - (v28 or 0);
                        table.insert(u1, descendant.MouseButton1Click:Connect(function() -- Line: 167
                            -- upvalues: SoundModule (ref), applyCount (copy), u23 (ref), u29 (copy)
                            SoundModule.PlaySound("Click");
                            applyCount(u23 + u29);
                        end));
                    end;
                end;
            end;
        end;

        local SellBuyDetail = u5:FindFirstChild("SellBuyDetail");
        local BuyAmount = u5:FindFirstChild("BuyAmount");
        local SellAmount = u5:FindFirstChild("SellAmount");
        local GiftMessage = u5:FindFirstChild("GiftMessage");

        if v13 then
            if BuyAmount then
                BuyAmount.Visible = false;
            end;

            if SellAmount then
                SellAmount.Visible = false;
            end;

            if SellBuyDetail then
                SellBuyDetail.Visible = false;
            end;

            if GiftMessage then
                GiftMessage.Text = "DON\'T LEAVE WHILE GIFTING! - Do not gift bundles that are already owned by the receiver.";
                GiftMessage.Visible = true;
            end;
        elseif u12 then
            if BuyAmount then
                BuyAmount.Visible = true;
            end;

            if SellAmount then
                SellAmount.Visible = false;
            end;

            if SellBuyDetail then
                SellBuyDetail.Visible = true;
            end;

            if GiftMessage then
                GiftMessage.Text = "DON\'T LEAVE WHILE GIFTING!";
                GiftMessage.Visible = true;
            end;
        else
            local v30 = u11 and "Buy" or p2;

            for _, child in pairs(u5:GetChildren()) do
                if string.find(child.Name, v30) then
                    child.Visible = true;
                end;
            end;

            if p2 == "Sell" then
                u5.SellAmount.Text = "+" .. NumberUtil:FormatNumber(u15);
                u5.BuyAmount.Visible = false;
            end;

            if p2 == "Buy" then
                u5.BuyAmount.Text = "-" .. NumberUtil:FormatNumber(u15);
                u5.SellAmount.Visible = false;
            end;

            if p2 ~= "Buy" and (p2 ~= "Sell" and not u11) then
                if BuyAmount then
                    BuyAmount.Visible = false;
                end;

                if SellAmount then
                    SellAmount.Visible = false;
                end;

                if SellBuyDetail then
                    SellBuyDetail.Visible = false;
                end;
            end;

            if GiftMessage then
                if type(v9) ~= "string" or v9 == "" then
                    v9 = nil;
                end;

                GiftMessage.Text = v9 or GiftMessage.Text;
                GiftMessage.Visible = v9 ~= nil;

                if v9 and v9:find("\n", 1, true) then
                    GiftMessage.Size = UDim2.new(GiftMessage.Size.X, UDim.new(GiftMessage.Size.Y.Scale * 1.5, GiftMessage.Size.Y.Offset));
                end;
            end;
        end;

        if u11 or u12 then
            applyCount(1);
        elseif v13 then
            u5.Message.Text = string.format("Gift %s to @%s", u22 or "", u17 or "");
        else
            u5.Message.Text = p3;
        end;

        u5.Name = "c";
        u5.Parent = shared_UIConstants.FRAME_MAIN;
        u5.Visible = true;

        repeat
            task.wait(0.2);
        until u4 ~= nil;

        for _, v in pairs(u1) do
            v:Disconnect();
        end;

        u5:Destroy();
        u1 = nil;
        local v31;

        if u14 and u4 then
            v31 = u23;
        else
            v31 = nil;
        end;

        return u4, v31;
    end
};