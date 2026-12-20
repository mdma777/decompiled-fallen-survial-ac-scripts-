-- Players.Togglewidget0157.PlayerGui.MainMenu.Loading.GameController
-- Decompiled with Potassium's decompiler.

local Players = game:GetService("Players");
local UserInputService = game:GetService("UserInputService");
local RunService = game:GetService("RunService");
local _ = Players.LocalPlayer;
local script_Parent = script.Parent;
local Random_new_ret = Random.new();
local Attributes = script:GetAttributes();
local u1 = {
    Main = script_Parent:WaitForChild("Snake")
};
u1.Grid = u1.Main:WaitForChild("Grid");
u1.Presets = u1.Main:WaitForChild("Presets");
u1.MoveVector = Vector2.new(1, 0);
u1.Setup = false;
u1.Board = {};
u1.Score = 0;
u1.TargetLength = 0;
u1.Trail = {};
u1.FoodIndexes = {};
u1.PlayerPos = Vector2.new();
u1.Started = false;
u1.Moving = false;
u1.LastMoveVector = nil;
u1.QueuedInputs = {};
u1.Obstacles = {};
u1.CurrentPreset = "Normal";

function u1.SetupPreset(p2: string, p3) -- Line: 49
    -- upvalues: u1 (copy), Attributes (copy), Random_new_ret (copy)
    local Board = u1.Board;
    local Attribute = script:GetAttribute("SnakeGridSize");

    for i, v in pairs(Attributes) do
        script:SetAttribute(i, v);
    end;

    local v4 = p2 == "test";

    if p2 == "Fast" then
        script:SetAttribute("SnakeSpeed", 0.08);

        return;
    end;

    if p2 == "ReallyFast" then
        script:SetAttribute("SnakeSpeed", 0.04);

        return;
    end;

    if p2 == "ScreenWrap" then
        script:SetAttribute("SnakeScreenWrap", true);

        return;
    end;

    if p2 == "TripleApples" then
        script:SetAttribute("SnakeFoodCount", 3);

        return;
    end;

    if p2 == "Random" or v4 then
        if v4 then
            script:SetAttribute("SnakeColor", Color3.fromRGB(0, 0, 0));
            script:SetAttribute("SnakeEmptyColor", Color3.fromRGB(0, 255, 0));
            script:SetAttribute("SnakeFoodColor", Color3.fromRGB(255, 255, 255));
            script:SetAttribute("SnakeObstacleColor", Color3.fromRGB(255, 0, 0));
            script:SetAttribute("SnakeFoodCount", 200);
            script:SetAttribute("SnakeScreenWrap", true);
            script:SetAttribute("SnakeStartLength", 1);
            script:SetAttribute("SnakeIncreaseOnFoodEat", 1);
            script:SetAttribute("SnakeSpeed", 0.08);
        end;

        local v5 = u1.VectorToIndex(Attribute // 2);

        for i = 1, v4 and 1 or 10 do
            local _ = i;
            local v6;

            repeat
                v6 = Random_new_ret:NextInteger(1, #Board);
            until v6 ~= v5 and not table.find(u1.Obstacles, v6);

            u1.AddObstacle(v6);
        end;

        return;
    end;

    if p2 == "LineWithGap" then
        script:SetAttribute("SnakeFoodCount", 2);
        local v7 = {};

        for i = 1, 5 do
            local _ = i;
            local v8;

            repeat
                v8 = Random_new_ret:NextInteger(3, Attribute.X - 2);
            until not (v7[v8] or (v7[v8 - 2] or v7[v8 + 2]));

            local v9 = v7[v8 - 1] or (v7[v8 + 1] or Random_new_ret:NextInteger(1, Attribute.Y));
            v7[v8] = v9;

            for i2 = 1, Attribute.Y do
                local v10;

                if i2 == v9 then
                    v10 = i2;
                else
                    local Vector2_new_ret = Vector2.new(v8, i2);
                    local v11 = u1.VectorToIndex(Vector2_new_ret);
                    u1.AddObstacle(v11);

                    if Vector2_new_ret == p3 then
                        p3 = p3 + Vector2.new(1, 0);
                        v10 = i2;
                    else
                        v10 = i2;
                    end;
                end;
            end;
        end;

        return p3;
    end;

    if p2 == "Split" then
        script:SetAttribute("SnakeScreenWrap", true);
        local v12 = p3 + Vector2.new(6, 0);

        for i = 1, Attribute.Y do
            local Vector2_new_ret = Vector2.new(13, i);
            local v13 = u1.VectorToIndex(Vector2_new_ret);
            u1.AddObstacle(v13);
            local _ = i;
        end;

        return v12;
    end;

    if p2 ~= "Rings" then
        return;
    end;

    script:SetAttribute("SnakeFoodCount", 2);

    for _, v in pairs({
        {
            3,
            Attribute.X - 2,
            3,
            Attribute.Y - 2,
            66
        },
        {
            6,
            Attribute.X - 5,
            6,
            Attribute.Y - 5,
            42
        },
        {
            9,
            Attribute.X - 8,
            9,
            Attribute.Y - 8,
            18
        }
    }) do
        local v14 = Random_new_ret:NextInteger(1, v[5] / 2);
        local v15 = Random_new_ret:NextInteger(v[5] / 2 + 1, v[5]);
        local v16 = v;
        local v17 = 0;

        for i = v[3], v[4] do
            local v18 = i;

            for i2 = v16[1], v16[2] do
                local v19 = i2;
                local v20 = 0;

                for _, v2 in pairs({
                    i2 == v16[1],
                    v18 == v16[3],
                    i2 == v16[2],
                    v18 == v16[4]
                }) do
                    if v2 then
                        v20 = v20 + 1;
                    end;
                end;

                if v20 > 0 then
                    local v21, v22;

                    if v20 == 1 then
                        v17 = v17 + 1;

                        if v17 ~= v14 and v17 ~= v15 then
                            v21 = Vector2.new(v19, v18);
                            v22 = u1.VectorToIndex(v21);
                            u1.AddObstacle(v22);
                        end;
                    else
                        v21 = Vector2.new(v19, v18);
                        v22 = u1.VectorToIndex(v21);
                        u1.AddObstacle(v22);
                    end;
                end;
            end;
        end;
    end;
end;

function u1.SetFood() -- Line: 148
    -- upvalues: u1 (copy), Random_new_ret (copy)
    local FoodIndexes = u1.FoodIndexes;

    while #FoodIndexes < script:GetAttribute("SnakeFoodCount") do
        local Board = u1.Board;
        local v23 = {};

        for i, v in pairs(Board) do
            if v == 0 then
                table.insert(v23, i);
            end;
        end;

        if #v23 <= 0 then
            if #FoodIndexes <= 0 then
                u1.WinGame();

                return;
            end;

            break;
        end;

        local v24 = v23[Random_new_ret:NextInteger(1, #v23)];
        table.insert(FoodIndexes, v24);
        Board[v24] = 2;
        u1.UpdateGrid(v24);
    end;
end;

function u1.Start() -- Line: 170
    -- upvalues: u1 (copy), script_Parent (copy), RunService (copy)
    u1.Started = true;
    local Grid = u1.Grid;
    local Main = u1.Main;
    local Attribute = script:GetAttribute("SnakeGridSize");
    u1.GridSize = Attribute;
    local table_create_ret = table.create(Attribute.X * Attribute.Y, 0);
    u1.Board = table_create_ret;
    local v25 = not u1.Setup;
    u1.Setup = true;
    u1.Obstacles = {};
    local v26 = Attribute // 2;
    local v27, v28 = u1.SetupPreset(u1.CurrentPreset, v26);
    local v29 = v27 or v26;
    local v30 = u1.VectorToIndex(v29);
    local v31 = 0;

    for i = 1, Attribute.Y do
        local _ = i;

        for i2 = 1, Attribute.X do
            v31 = v31 + 1;

            if v25 then
                local v32 = v31 == 1 and Grid.Grid or Grid.Grid1:Clone();
                v32.Name = `Grid{v31}`;
                v32.Parent = Grid;
            else
                local _ = Grid[`Grid{v31}`];
            end;

            u1.UpdateGrid(v31);
            local _ = i2;
        end;

        task.wait();
    end;

    u1.Score = 0;
    u1.TargetLength = script:GetAttribute("SnakeStartLength");
    u1.MoveVector = v28 or Vector2.new(1, 0);
    u1.LastMoveVector = nil;
    u1.QueuedInputs = {};
    u1.FoodIndexes = {};
    table_create_ret[v30] = 1;
    local u33 = { v30 };
    u1.PlayerPos = v29;
    u1.Trail = u33;
    u1.UpdateGrid(v30);
    u1.SetFood();
    u1.UpdateLength();
    u1.UpdateTimer(0);
    script_Parent.PlaySnake.Visible = false;
    Main.StartGame.Visible = false;
    Main.Visible = true;
    task.wait(1);
    u1.Moving = true;
    local u34 = 0;
    local os_clock_ret = os.clock();
    RunService:BindToRenderStep("SnakeGame", Enum.RenderPriority.Input.Value + 1, function(p35) -- Line: 223
        -- upvalues: u1 (ref), os_clock_ret (copy), u34 (ref), Attribute (copy), table_create_ret (copy), u33 (copy)
        u1.UpdateTimer(os.clock() - os_clock_ret);
        u34 = u34 + p35;
        local Attribute2 = script:GetAttribute("SnakeSpeed");

        if u34 < Attribute2 then
            return;
        end;

        for i = 1, u34 // Attribute2 do
            u34 = u34 - Attribute2;
            local QueuedInputs = u1.QueuedInputs;
            local v36 = nil;
            local v37;

            if #QueuedInputs > 1 then
                v37 = i;

                while #QueuedInputs > 0 do
                    v36 = QueuedInputs[1];
                    table.remove(QueuedInputs, 1);

                    if u1.IsValidInput(v36) then
                        break;
                    end;

                    v36 = nil;
                end;
            else
                table.clear(QueuedInputs);
                v37 = i;
            end;

            local v38 = v36 or u1.MoveVector;

            if not u1.IsValidInput(v38) then
                v38 = u1.LastMoveVector;
            end;

            u1.LastMoveVector = v38;
            local v39 = u1;
            v39.PlayerPos = v39.PlayerPos + v38;
            local PlayerPos = u1.PlayerPos;
            local FoodIndexes = u1.FoodIndexes;

            if PlayerPos.X <= 0 or (PlayerPos.X > Attribute.X or (PlayerPos.Y <= 0 or PlayerPos.Y > Attribute.Y)) then
                if not script:GetAttribute("SnakeScreenWrap") then
                    u1.LoseGame();

                    return;
                end;

                PlayerPos = Vector2.new(PlayerPos.X <= 0 and Attribute.X or (PlayerPos.X > Attribute.X and 1 or PlayerPos.X), PlayerPos.Y <= 0 and Attribute.Y or (PlayerPos.Y > Attribute.Y and 1 or PlayerPos.Y));
                u1.PlayerPos = PlayerPos;
            end;

            local v40 = u1.VectorToIndex(PlayerPos);

            if table_create_ret[v40] == 1 or table_create_ret[v40] == 3 then
                u1.LoseGame();

                return;
            end;

            local v41 = table_create_ret[v40] == 2;
            table_create_ret[v40] = 1;
            u1.UpdateGrid(v40);
            table.insert(u33, v40);

            if #u33 > u1.TargetLength then
                local v42 = u33[1];
                table_create_ret[v42] = 0;
                u1.UpdateGrid(v42);
                table.remove(u33, 1);
            end;

            u1.UpdateLength();

            if v41 then
                local table_find_ret = table.find(FoodIndexes, v40);

                if table_find_ret then
                    table.remove(FoodIndexes, table_find_ret);
                    local v43 = u1;
                    v43.TargetLength = v43.TargetLength + script:GetAttribute("SnakeIncreaseOnFoodEat");
                    u1.IncreaseScore(1);
                    u1.SetFood();
                end;
            end;
        end;
    end);
end;

function u1.UpdateGrid(p44: number) -- Line: 288
    -- upvalues: u1 (copy)
    local v45 = u1.Grid[`Grid{p44}`];
    local v46 = u1.Board[p44];
    v45.BackgroundColor3 = script:GetAttribute((`Snake{v46 == 0 and "Empty" or (v46 == 1 and "" or (v46 == 2 and "Food" or "Obstacle"))}Color`));
end;

function u1.IndexToVector(p47: number) -- Line: 294
    -- upvalues: u1 (copy)
    local GridSize = u1.GridSize;

    return Vector2.new(1 + (p47 - 1) % GridSize.X, (math.ceil(p47 / GridSize.X)));
end;

function u1.VectorToIndex(p48) -- Line: 298
    -- upvalues: u1 (copy)
    return (p48.Y - 1) * u1.GridSize.X + p48.X;
end;

function u1.WinGame() -- Line: 302
    -- upvalues: u1 (copy)
    u1.Main.StartGame.Text = "YOU WON!!!";
end;

function u1.LoseGame() -- Line: 305
    -- upvalues: u1 (copy), RunService (copy)
    u1.Main.StartGame.Text = u1.Prompt("RESTART");
    u1.Started = false;
    u1.Moving = false;
    RunService:UnbindFromRenderStep("SnakeGame");
end;

function u1.IncreaseScore(p49: number) -- Line: 311
    -- upvalues: u1 (copy)
    local v50 = u1;
    v50.Score = v50.Score + p49;
    u1.Main.Score.Text = `SCORE: {u1.Score}`;
end;

function u1.UpdateLength() -- Line: 315
    -- upvalues: u1 (copy)
    u1.Main.Length.Text = `LENGTH: {#u1.Trail}`;
end;

function u1.UpdateTimer(p51: number) -- Line: 318
    -- upvalues: u1 (copy)
    local v52 = p51 // 60;
    local v53 = math.floor(p51) % 60;
    local v54 = (p51 - math.floor(p51)) * 1000;
    local math_floor_ret = math.floor(v54);
    u1.Main.Time.Text = `TIME: {(v52 <= 9 and "0" or "") .. v52}:{(v53 <= 9 and "0" or "") .. v53}:{(math_floor_ret <= 9 and "00" or (math_floor_ret <= 99 and "0" or "")) .. math_floor_ret}`;
end;

function u1.ChangeDirection(p55) -- Line: 324
    -- upvalues: u1 (copy)
    if not (u1.Started and (not u1.Moving or p55 * -1 ~= u1.MoveVector)) then
        return;
    end;

    u1.MoveVector = p55;

    if not u1.Moving then
        return;
    end;

    local QueuedInputs = u1.QueuedInputs;

    if QueuedInputs[#QueuedInputs] == p55 or #QueuedInputs >= script:GetAttribute("SnakeMaxBufferInputs") then
        return;
    end;

    table.insert(QueuedInputs, p55);
end;

function u1.IsValidInput(p56) -- Line: 332
    -- upvalues: u1 (copy)
    return u1.LastMoveVector == nil and true or p56 * -1 ~= u1.LastMoveVector;
end;

function u1.AddObstacle(p57: number) -- Line: 335
    -- upvalues: u1 (copy)
    u1.Board[p57] = 3;
    table.insert(u1.Obstacles, p57);
end;

for _, child in pairs(u1.Presets:GetChildren()) do
    if child:IsA("TextButton") then
        child.Activated:Connect(function() -- Line: 343
            -- upvalues: child (copy), u1 (copy)
            if child.Name == u1.CurrentPreset then
                return;
            end;

            u1.Presets[u1.CurrentPreset].BorderColor3 = Color3.new(1, 1, 1);
            child.BorderColor3 = Color3.fromRGB(0, 255, 0);
            u1.CurrentPreset = child.Name;
        end);
    end;
end;

local GamepadService = game:GetService("GamepadService");

local function InputKind() -- Line: 357
    -- upvalues: UserInputService (copy)
    local LastInputType = UserInputService:GetLastInputType();

    return LastInputType == Enum.UserInputType.Touch and "Touch" or (LastInputType.Name:sub(1, 7) == "Gamepad" and "Gamepad" or "Keyboard");
end;

local function PadY() -- Line: 364
    -- upvalues: UserInputService (copy)
    return UserInputService:GetStringForKeyCode(Enum.KeyCode.ButtonA) == "ButtonCross" and "TRIANGLE" or "Y";
end;

function u1.Prompt(p58: string) -- Line: 368
    -- upvalues: UserInputService (copy)
    local LastInputType = UserInputService:GetLastInputType();
    local v59 = LastInputType == Enum.UserInputType.Touch and "Touch" or (LastInputType.Name:sub(1, 7) == "Gamepad" and "Gamepad" or "Keyboard");

    if v59 == "Touch" then
        return `TAP TO {p58}`;
    end;

    if v59 == "Gamepad" then
        return `[{UserInputService:GetStringForKeyCode(Enum.KeyCode.ButtonA) == "ButtonCross" and "TRIANGLE" or "Y"}] TO {p58}`;
    end;

    return `[SPACE] TO {p58}`;
end;

local function RefreshPrompts() -- Line: 374
    -- upvalues: UserInputService (copy), script_Parent (copy), u1 (copy)
    local LastInputType = UserInputService:GetLastInputType();
    local v60 = LastInputType == Enum.UserInputType.Touch and "Touch" or (LastInputType.Name:sub(1, 7) == "Gamepad" and "Gamepad" or "Keyboard");
    script_Parent.PlaySnake.Text = v60 == "Touch" and "Tap here to play SNAKE in the meantime" or (v60 == "Gamepad" and (`Press [{UserInputService:GetStringForKeyCode(Enum.KeyCode.ButtonA) == "ButtonCross" and "TRIANGLE" or "Y"}] to play SNAKE in the meantime` or "Press [SPACE] to play SNAKE in the meantime") or "Press [SPACE] to play SNAKE in the meantime");

    if not u1.Started and u1.Setup then
        u1.Main.StartGame.Text = u1.Prompt("RESTART");
    end;
end;

RefreshPrompts();
UserInputService.LastInputTypeChanged:Connect(RefreshPrompts);
local u61 = false;

local function Play() -- Line: 387
    -- upvalues: u1 (copy), script_Parent (copy), u61 (ref), GamepadService (copy)
    if u1.Started or not script_Parent.Enabled then
        return;
    end;

    u61 = GamepadService.GamepadCursorEnabled;

    if u61 then
        pcall(function() -- Line: 390
            -- upvalues: GamepadService (ref)
            GamepadService:DisableGamepadCursor();
        end);
    end;

    u1.Start();

    while u1.Started do
        if not script_Parent.Enabled then
            u1.LoseGame();
            break;
        end;

        task.wait();
    end;

    if u61 and (script_Parent.Enabled and not GamepadService.GamepadCursorEnabled) then
        pcall(function() -- Line: 400
            -- upvalues: GamepadService (ref)
            GamepadService:EnableGamepadCursor(nil);
        end);
    end;

    while not u1.Started do
        u1.Main.StartGame.Visible = not u1.Main.StartGame.Visible;
        task.wait(1);
    end;
end;

local Vector2_new_ret = Vector2.new(0, -1);
local Vector2_new_ret2 = Vector2.new(0, 1);
local Vector2_new_ret3 = Vector2.new(-1, 0);
local Vector2_new_ret4 = Vector2.new(1, 0);

local function Inside(p62: userdata, p63: any) -- Line: 409
    if not p62.Visible then
        return false;
    end;

    local AbsolutePosition = p62.AbsolutePosition;
    local AbsoluteSize = p62.AbsoluteSize;
    local v64;

    if p63.X >= AbsolutePosition.X and (p63.Y >= AbsolutePosition.Y and p63.X <= AbsolutePosition.X + AbsoluteSize.X) then
        v64 = p63.Y <= AbsolutePosition.Y + AbsoluteSize.Y;
    else
        v64 = false;
    end;

    return v64;
end;

UserInputService.InputBegan:Connect(function(p65, p66) -- Line: 415
    -- upvalues: UserInputService (copy), u1 (copy), Vector2_new_ret (copy), Vector2_new_ret2 (copy), Vector2_new_ret4 (copy), Vector2_new_ret3 (copy), script_Parent (copy), Play (copy)
    if UserInputService:GetFocusedTextBox() then
        return;
    end;

    local UserInputType = p65.UserInputType;
    local KeyCode = p65.KeyCode;

    if UserInputType ~= Enum.UserInputType.Gamepad1 then
        if p66 then
            return;
        end;

        if UserInputType == Enum.UserInputType.Keyboard then
            if KeyCode == Enum.KeyCode.W or KeyCode == Enum.KeyCode.Up then
                u1.ChangeDirection(Vector2_new_ret);

                return;
            end;

            if KeyCode == Enum.KeyCode.S or KeyCode == Enum.KeyCode.Down then
                u1.ChangeDirection(Vector2_new_ret2);

                return;
            end;

            if KeyCode == Enum.KeyCode.D or KeyCode == Enum.KeyCode.Right then
                u1.ChangeDirection(Vector2_new_ret4);

                return;
            end;

            if KeyCode == Enum.KeyCode.A or KeyCode == Enum.KeyCode.Left then
                u1.ChangeDirection(Vector2_new_ret3);

                return;
            end;

            if KeyCode == Enum.KeyCode.Space then
                Play();
            end;
        end;

        return;
    end;

    if KeyCode == Enum.KeyCode.DPadUp then
        u1.ChangeDirection(Vector2_new_ret);

        return;
    end;

    if KeyCode == Enum.KeyCode.DPadDown then
        u1.ChangeDirection(Vector2_new_ret2);

        return;
    end;

    if KeyCode == Enum.KeyCode.DPadRight then
        u1.ChangeDirection(Vector2_new_ret4);

        return;
    end;

    if KeyCode == Enum.KeyCode.DPadLeft then
        u1.ChangeDirection(Vector2_new_ret3);

        return;
    end;

    if KeyCode == Enum.KeyCode.ButtonY and (script_Parent.Enabled and (script_Parent.PlaySnake.Visible or u1.Main.Visible)) then
        Play();
    end;
end);
local u67 = {};
UserInputService.InputBegan:Connect(function(p68) -- Line: 457
    -- upvalues: u67 (copy)
    if p68.UserInputType ~= Enum.UserInputType.Touch then
        return;
    end;

    local Vector2_new_ret5 = Vector2.new(p68.Position.X, p68.Position.Y);
    u67[p68] = {
        Start = Vector2_new_ret5,
        From = Vector2_new_ret5
    };
end);
UserInputService.InputChanged:Connect(function(p69) -- Line: 462
    -- upvalues: u67 (copy), u1 (copy), Vector2_new_ret4 (copy), Vector2_new_ret3 (copy), Vector2_new_ret2 (copy), Vector2_new_ret (copy)
    local v70 = u67[p69];

    if not (v70 and u1.Started) then
        return;
    end;

    local Vector2_new_ret5 = Vector2.new(p69.Position.X, p69.Position.Y);
    local v71 = Vector2_new_ret5 - v70.From;
    local math_abs_ret = math.abs(v71.X);
    local math_abs_ret2 = math.abs(v71.Y);

    if math.max(math_abs_ret, math_abs_ret2) < 26 then
        return;
    end;

    if math.abs(v71.X) > math.abs(v71.Y) then
        u1.ChangeDirection(v71.X > 0 and Vector2_new_ret4 or Vector2_new_ret3);
    else
        u1.ChangeDirection(v71.Y > 0 and Vector2_new_ret2 or Vector2_new_ret);
    end;

    v70.From = Vector2_new_ret5;
end);
UserInputService.InputEnded:Connect(function(p72) -- Line: 475
    -- upvalues: u67 (copy), u1 (copy), script_Parent (copy), Play (copy)
    local v73 = u67[p72];

    if not v73 then
        return;
    end;

    u67[p72] = nil;

    if u1.Started then
        return;
    end;

    local Vector2_new_ret5 = Vector2.new(p72.Position.X, p72.Position.Y);

    if (Vector2_new_ret5 - v73.Start).Magnitude <= 16 then
        local PlaySnake = script_Parent.PlaySnake;
        local v74;

        if PlaySnake.Visible then
            local AbsolutePosition = PlaySnake.AbsolutePosition;
            local AbsoluteSize = PlaySnake.AbsoluteSize;

            if Vector2_new_ret5.X >= AbsolutePosition.X and (Vector2_new_ret5.Y >= AbsolutePosition.Y and Vector2_new_ret5.X <= AbsolutePosition.X + AbsoluteSize.X) then
                v74 = Vector2_new_ret5.Y <= AbsolutePosition.Y + AbsoluteSize.Y;
            else
                v74 = false;
            end;
        else
            v74 = false;
        end;

        if v74 then
            task.spawn(Play);
        else
            local Main = u1.Main;
            local v75;

            if Main.Visible then
                local AbsolutePosition = Main.AbsolutePosition;
                local AbsoluteSize = Main.AbsoluteSize;

                if Vector2_new_ret5.X >= AbsolutePosition.X and (Vector2_new_ret5.Y >= AbsolutePosition.Y and Vector2_new_ret5.X <= AbsolutePosition.X + AbsoluteSize.X) then
                    v75 = Vector2_new_ret5.Y <= AbsolutePosition.Y + AbsoluteSize.Y;
                else
                    v75 = false;
                end;
            else
                v75 = false;
            end;

            if v75 then
                task.spawn(Play);
            end;
        end;
    end;
end);
UserInputService.InputChanged:Connect(function(p76) -- Line: 487
    -- upvalues: u1 (copy), Vector2_new_ret4 (copy), Vector2_new_ret3 (copy), Vector2_new_ret (copy), Vector2_new_ret2 (copy)
    if not (u1.Started and (p76.UserInputType == Enum.UserInputType.Gamepad1 and p76.KeyCode == Enum.KeyCode.Thumbstick1)) then
        return;
    end;

    local X = p76.Position.X;
    local Y = p76.Position.Y;
    local math_abs_ret = math.abs(X);
    local math_abs_ret2 = math.abs(Y);

    if math.max(math_abs_ret, math_abs_ret2) < 0.5 then
        return;
    end;

    if math.abs(X) > math.abs(Y) then
        u1.ChangeDirection(X > 0 and Vector2_new_ret4 or Vector2_new_ret3);

        return;
    end;

    u1.ChangeDirection(Y > 0 and Vector2_new_ret or Vector2_new_ret2);
end);