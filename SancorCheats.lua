
--==================================================
-- SANCOR CHEATS | SAVE INSTANCE PANEL
-- UI + AUDIO + SAVE SYSTEM
--==================================================

local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")
local UserInputService = game:GetService("UserInputService")
local RunService = game:GetService("RunService")
local SoundService = game:GetService("SoundService")

local player = Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")

--==================================================
-- CLEAN PREVIOUS GUI
--==================================================

local oldGui = playerGui:FindFirstChild("SancorCheatsPanel")

if oldGui then
    oldGui:Destroy()
end

--==================================================
-- THEME
--==================================================

local Theme = {
    Background = Color3.fromRGB(18, 12, 16),
    Red = Color3.fromRGB(210, 32, 54),
    RedHover = Color3.fromRGB(238, 46, 70),
    LightRed = Color3.fromRGB(255, 88, 110),
    White = Color3.fromRGB(252, 252, 255),
    Muted = Color3.fromRGB(215, 200, 206),
    Green = Color3.fromRGB(70, 235, 145),
    Yellow = Color3.fromRGB(255, 195, 70),
    Error = Color3.fromRGB(255, 65, 80)
}

--==================================================
-- AUDIO SYSTEM
--==================================================

local function createSound(name, assetId, volume)
    local sound = Instance.new("Sound")

    sound.Name = name
    sound.SoundId = "rbxassetid://" .. tostring(assetId)
    sound.Volume = volume
    sound.Parent = SoundService

    return sound
end

local clickSound = createSound(
    "SancorClick",
    103726139963049,
    0.55
)

local processSound = createSound(
    "SancorProcessing",
    137538699028808,
    0.65
)

local completeSound = createSound(
    "SancorComplete",
    79265118434163,
    0.70
)

local errorSound = createSound(
    "SancorError",
    92746228622205,
    0.65
)

local function playSound(sound)
    pcall(function()
        if sound.IsPlaying then
            sound:Stop()
        end

        sound.TimePosition = 0
        sound:Play()
    end)
end

--==================================================
-- HELPER FUNCTIONS
--==================================================

local function create(className, properties, parent)
    local object = Instance.new(className)

    for property, value in pairs(properties) do
        object[property] = value
    end

    object.Parent = parent
    return object
end

local function corner(parent, radius)
    return create("UICorner", {
        CornerRadius = UDim.new(0, radius)
    }, parent)
end

local function tween(object, properties, duration, style)
    local animation = TweenService:Create(
        object,
        TweenInfo.new(
            duration or 0.18,
            style or Enum.EasingStyle.Quad,
            Enum.EasingDirection.Out
        ),
        properties
    )

    animation:Play()
    return animation
end

--==================================================
-- MAIN GUI
--==================================================

local gui = create("ScreenGui", {
    Name = "SancorCheatsPanel",
    ResetOnSpawn = false,
    ZIndexBehavior = Enum.ZIndexBehavior.Sibling
}, playerGui)

--==================================================
-- SHADOW
--==================================================

local shadow = create("Frame", {
    Name = "Shadow",
    Size = UDim2.fromOffset(428, 224),
    Position = UDim2.fromScale(0.5, 0.5),
    AnchorPoint = Vector2.new(0.5, 0.5),
    BackgroundColor3 = Color3.fromRGB(0, 0, 0),
    BackgroundTransparency = 0.62,
    BorderSizePixel = 0,
    ZIndex = 1
}, gui)

corner(shadow, 24)

--==================================================
-- MAIN CARD
--==================================================

local card = create("Frame", {
    Name = "MainCard",
    Size = UDim2.fromOffset(416, 212),
    Position = UDim2.fromScale(0.5, 0.5),
    AnchorPoint = Vector2.new(0.5, 0.5),
    BackgroundColor3 = Theme.Background,
    BackgroundTransparency = 0.08,
    BorderSizePixel = 0,
    Active = true,
    ClipsDescendants = true,
    ZIndex = 2
}, gui)

corner(card, 20)

local cardGrad = create("UIGradient", {
    Color = ColorSequence.new({
        ColorSequenceKeypoint.new(
            0,
            Color3.fromRGB(68, 16, 26)
        ),
        ColorSequenceKeypoint.new(
            0.45,
            Color3.fromRGB(18, 14, 19)
        ),
        ColorSequenceKeypoint.new(
            1,
            Color3.fromRGB(92, 18, 30)
        )
    }),
    Rotation = 145
}, card)

local cardStroke = create("UIStroke", {
    Thickness = 1.6,
    Transparency = 0.15
}, card)

local strokeGrad = create("UIGradient", {
    Color = ColorSequence.new({
        ColorSequenceKeypoint.new(
            0,
            Color3.fromRGB(255, 88, 110)
        ),
        ColorSequenceKeypoint.new(
            0.5,
            Color3.fromRGB(95, 35, 48)
        ),
        ColorSequenceKeypoint.new(
            1,
            Color3.fromRGB(255, 145, 160)
        )
    })
}, cardStroke)

--==================================================
-- TOP BAR
--==================================================

local topBar = create("Frame", {
    Name = "TopBar",
    Size = UDim2.new(1, -16, 0, 44),
    Position = UDim2.fromOffset(8, 8),
    BackgroundColor3 = Color3.fromRGB(255, 255, 255),
    BackgroundTransparency = 0.95,
    BorderSizePixel = 0,
    Active = true,
    ZIndex = 3
}, card)

corner(topBar, 14)

local dot = create("Frame", {
    Size = UDim2.fromOffset(10, 10),
    Position = UDim2.new(0, 14, 0.5, -5),
    BackgroundColor3 = Theme.LightRed,
    BorderSizePixel = 0,
    ZIndex = 4
}, topBar)

corner(dot, 10)

local title = create("TextLabel", {
    Size = UDim2.new(1, -155, 1, 0),
    Position = UDim2.fromOffset(32, 0),
    BackgroundTransparency = 1,
    Font = Enum.Font.GothamBold,
    TextSize = 14,
    TextColor3 = Theme.White,
    TextXAlignment = Enum.TextXAlignment.Left,
    Text = "SANCOR CHEATS",
    ZIndex = 4
}, topBar)

local badge = create("TextLabel", {
    Size = UDim2.fromOffset(66, 24),
    Position = UDim2.new(1, -148, 0.5, -12),
    BackgroundColor3 = Theme.LightRed,
    BackgroundTransparency = 0.82,
    Font = Enum.Font.GothamBold,
    TextSize = 11,
    TextColor3 = Color3.fromRGB(255, 175, 186),
    Text = "0 SAVES",
    ZIndex = 4
}, topBar)

corner(badge, 20)

local function makeCtrlBtn(text, xOffset)
    local button = create("TextButton", {
        Size = UDim2.fromOffset(28, 28),
        Position = UDim2.new(1, xOffset, 0.5, -14),
        BackgroundColor3 = Color3.fromRGB(255, 255, 255),
        BackgroundTransparency = 0.91,
        AutoButtonColor = false,
        Font = Enum.Font.GothamBold,
        TextSize = 15,
        TextColor3 = Color3.fromRGB(245, 245, 250),
        Text = text,
        ZIndex = 4
    }, topBar)

    corner(button, 9)
    return button
end

local minBtn = makeCtrlBtn("-", -72)
local closeBtn = makeCtrlBtn("×", -38)

--==================================================
-- STATUS LABEL
--==================================================

local status = create("TextLabel", {
    Size = UDim2.new(1, -36, 0, 20),
    Position = UDim2.fromOffset(18, 64),
    BackgroundTransparency = 1,
    Font = Enum.Font.GothamMedium,
    TextSize = 12,
    TextColor3 = Theme.Muted,
    TextXAlignment = Enum.TextXAlignment.Left,
    Text = "Sancor Cheats listo para snapshot local",
    ZIndex = 3
}, card)

--==================================================
-- PROGRESS BAR
--==================================================

local progressBg = create("Frame", {
    Size = UDim2.new(1, -36, 0, 6),
    Position = UDim2.fromOffset(18, 90),
    BackgroundColor3 = Color3.fromRGB(255, 255, 255),
    BackgroundTransparency = 0.9,
    BorderSizePixel = 0,
    ClipsDescendants = true,
    ZIndex = 3
}, card)

corner(progressBg, 10)

local progressFill = create("Frame", {
    Size = UDim2.new(0, 0, 1, 0),
    Position = UDim2.new(0, 0, 0, 0),
    BackgroundColor3 = Theme.LightRed,
    BorderSizePixel = 0,
    ZIndex = 4
}, progressBg)

corner(progressFill, 10)

--==================================================
-- MAIN SAVE BUTTON
--==================================================

local button = create("TextButton", {
    Name = "SaveButton",
    Size = UDim2.new(1, -36, 0, 62),
    Position = UDim2.new(0, 18, 1, -82),
    BackgroundColor3 = Theme.Red,
    AutoButtonColor = false,
    ClipsDescendants = true,
    Font = Enum.Font.GothamBold,
    TextSize = 19,
    TextColor3 = Color3.fromRGB(255, 255, 255),
    Text = "SAVE SNAPSHOT",
    ZIndex = 4
}, card)

corner(button, 15)

local btnStroke = create("UIStroke", {
    Color = Color3.fromRGB(255, 165, 178),
    Transparency = 0.45,
    Thickness = 1.2
}, button)

local sheen = create("Frame", {
    Size = UDim2.new(0.35, 0, 1.8, 0),
    Position = UDim2.new(-0.5, 0, -0.4, 0),
    Rotation = 22,
    BackgroundColor3 = Color3.fromRGB(255, 255, 255),
    BackgroundTransparency = 0.78,
    BorderSizePixel = 0,
    ZIndex = 5
}, button)

--==================================================
-- FOOTER
--==================================================

local footer = create("TextLabel", {
    Size = UDim2.new(1, -36, 0, 15),
    Position = UDim2.new(0, 18, 1, -15),
    BackgroundTransparency = 1,
    Font = Enum.Font.GothamMedium,
    TextSize = 9,
    TextColor3 = Color3.fromRGB(160, 140, 148),
    Text = "SANCOR CHEATS  •  SAVE SYSTEM",
    ZIndex = 3
}, card)

--==================================================
-- STATUS SYSTEM
--==================================================

local function updateStatus(message, color)
    status.Text = message
    status.TextColor3 = color
    dot.BackgroundColor3 = color
end

--==================================================
-- ACTIVITY ANIMATION
--==================================================

local activityTween = nil

local function startActivity()
    progressFill.Size = UDim2.new(0.28, 0, 1, 0)
    progressFill.Position = UDim2.new(0, 0, 0, 0)

    activityTween = TweenService:Create(
        progressFill,
        TweenInfo.new(
            0.8,
            Enum.EasingStyle.Sine,
            Enum.EasingDirection.InOut,
            -1,
            true
        ),
        {
            Position = UDim2.new(0.72, 0, 0, 0)
        }
    )

    activityTween:Play()
end

local function stopActivity(success)
    if activityTween then
        activityTween:Cancel()
        activityTween = nil
    end

    progressFill.Position = UDim2.new(0, 0, 0, 0)

    if success then
        progressFill.Size = UDim2.new(1, 0, 1, 0)
    else
        progressFill.Size = UDim2.new(0, 0, 1, 0)
    end
end

--==================================================
-- BUTTON HOVER EFFECTS
--==================================================

button.MouseEnter:Connect(function()
    if busy then return end

    tween(button, {
        BackgroundColor3 = Theme.RedHover
    }, 0.15)

    sheen.Position = UDim2.new(-0.5, 0, -0.4, 0)

    tween(sheen, {
        Position = UDim2.new(1.3, 0, -0.4, 0)
    }, 0.45)
end)

button.MouseLeave:Connect(function()
    if not busy then
        tween(button, {
            BackgroundColor3 = Theme.Red
        }, 0.15)
    end
end)

closeBtn.MouseEnter:Connect(function()
    tween(closeBtn, {
        BackgroundColor3 = Color3.fromRGB(100, 38, 54)
    }, 0.15)
end)

closeBtn.MouseLeave:Connect(function()
    tween(closeBtn, {
        BackgroundColor3 = Color3.fromRGB(255, 255, 255)
    }, 0.15)
end)

--==================================================
-- SAVEINSTANCE SYSTEM + THREE SOUND CUES
--==================================================

local saves = 0
local busy = false

button.MouseButton1Click:Connect(function()

    if busy then
        return
    end

    -- SOUND 1: BUTTON CLICK
    playSound(clickSound)

    -- Check function availability
    if typeof(saveinstance) ~= "function" then

        button.Text = "NOT AVAILABLE"

        playSound(errorSound)

        updateStatus(
            "saveinstance no esta disponible en este entorno",
            Theme.Error
        )

        return
    end

    busy = true

    local finished = false

    button.Text = "SAVING..."

    updateStatus(
        "Iniciando respaldo...",
        Theme.Yellow
    )

    tween(button, {
        BackgroundColor3 = Theme.RedHover
    }, 0.15)

    startActivity()

    -- SOUND 2: PROCESSING CUE
    -- Plays after 2 seconds if the operation is still running.
    task.delay(2, function()

        if busy and not finished and gui.Parent then

            playSound(processSound)

            updateStatus(
                "Respaldo en proceso...",
                Theme.Yellow
            )
        end
    end)

    -- Execute saveinstance
    task.spawn(function()

        local success, err = pcall(function()
            saveinstance()
        end)

        finished = true

        if success then

            saves += 1

            badge.Text = tostring(saves) ..
                (saves == 1 and " SAVE" or " SAVES")

            stopActivity(true)

            -- SOUND 3: COMPLETED
            playSound(completeSound)

            button.Text = "SNAPSHOT COMPLETED"

            updateStatus(
                "Comando finalizado. Comprueba el archivo.",
                Theme.Green
            )

        else

            stopActivity(false)

            -- ERROR SOUND
            playSound(errorSound)

            button.Text = "EXECUTION ERROR"

            updateStatus(
                "Error: " .. tostring(err):sub(1, 75),
                Theme.Error
            )
        end

        task.wait(1.5)

        if gui.Parent then

            button.Text = "SAVE SNAPSHOT"

            tween(button, {
                BackgroundColor3 = Theme.Red
            }, 0.2)

            if success then

                updateStatus(
                    "Sancor Cheats listo para snapshot local",
                    Theme.Muted
                )

            else

                updateStatus(
                    "Revisa el error e intenta nuevamente",
                    Theme.Error
                )
            end
        end

        busy = false
    end)
end)

--==================================================
-- MINIMIZE / RESTORE
--==================================================

local minimized = false

minBtn.MouseButton1Click:Connect(function()

    minimized = not minimized

    local height = minimized and 60 or 212

    status.Visible = not minimized
    progressBg.Visible = not minimized
    button.Visible = not minimized
    footer.Visible = not minimized

    minBtn.Text = minimized and "+" or "-"

    tween(card, {
        Size = UDim2.fromOffset(416, height)
    }, 0.22)

    tween(shadow, {
        Size = UDim2.fromOffset(428, height + 12)
    }, 0.22)
end)

--==================================================
-- CLOSE
--==================================================

closeBtn.MouseButton1Click:Connect(function()
    gui:Destroy()
end)

--==================================================
-- RIGHT SHIFT: SHOW / HIDE
--==================================================

local visible = true

UserInputService.InputBegan:Connect(function(input, processed)

    if processed then
        return
    end

    if input.KeyCode == Enum.KeyCode.RightShift then

        visible = not visible

        card.Visible = visible
        shadow.Visible = visible
    end
end)

--==================================================
-- DRAG SYSTEM
--==================================================

local dragging = false
local dragStart
local startPos

topBar.InputBegan:Connect(function(input)

    if input.UserInputType == Enum.UserInputType.MouseButton1
        or input.UserInputType == Enum.UserInputType.Touch then

        dragging = true
        dragStart = input.Position
        startPos = card.Position

        input.Changed:Connect(function()

            if input.UserInputState == Enum.UserInputState.End then
                dragging = false
            end
        end)
    end
end)

UserInputService.InputChanged:Connect(function(input)

    if not dragging then
        return
    end

    if input.UserInputType ~= Enum.UserInputType.MouseMovement
        and input.UserInputType ~= Enum.UserInputType.Touch then
        return
    end

    local camera = workspace.CurrentCamera

    local viewport = camera and camera.ViewportSize
        or Vector2.new(1920, 1080)

    local delta = input.Position - dragStart

    local targetX = startPos.X.Offset + delta.X
    local targetY = startPos.Y.Offset + delta.Y

    local halfW = card.AbsoluteSize.X * 0.5
    local halfH = card.AbsoluteSize.Y * 0.5

    local centerX = viewport.X * startPos.X.Scale + targetX
    local centerY = viewport.Y * startPos.Y.Scale + targetY

    centerX = math.clamp(
        centerX,
        halfW + 12,
        viewport.X - halfW - 12
    )

    centerY = math.clamp(
        centerY,
        halfH + 12,
        viewport.Y - halfH - 12
    )

    card.Position = UDim2.fromOffset(centerX, centerY)
end)

--==================================================
-- VISUAL EFFECTS
--==================================================

local renderConnection

renderConnection = RunService.RenderStepped:Connect(function(dt)

    if not gui.Parent then

        renderConnection:Disconnect()
        return
    end

    strokeGrad.Rotation = (strokeGrad.Rotation + dt * 45) % 360

    shadow.Position = UDim2.new(
        card.Position.X.Scale,
        card.Position.X.Offset,
        card.Position.Y.Scale,
        card.Position.Y.Offset + 7
    )
end)

--==================================================
-- INITIALIZATION
--==================================================

updateStatus(
    "Sancor Cheats listo para snapshot local",
    Theme.Muted
)

print("[SANCOR CHEATS] Panel loaded successfully.")
