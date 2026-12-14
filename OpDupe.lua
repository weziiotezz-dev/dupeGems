
-- FINEZEZ HUB | Loading Screen + Auto Execute
-- Delta Executor

local TweenService = game:GetService("TweenService")
local UserInputService = game:GetService("UserInputService")

local GUIParent = (gethui and gethui()) or game:GetService("CoreGui")

-- Remove previous GUI
local old = GUIParent:FindFirstChild("FinezezLoader")
if old then old:Destroy() end

-- SETTINGS
local TITLE      = "FINEZEZ HUB"
local FOOTER     = "MADE BY FINEZEZ"
local TOTAL_TIME = 120
local SCRIPT_URL = "https://raw.githubusercontent.com/weziiotezz-dev/dupeGems/refs/heads/main/OpDupe.lua"

-- PURPLE THEME
local BG      = Color3.fromRGB(20, 16, 30)
local BORDER  = Color3.fromRGB(155, 95, 255)
local DIVIDER = Color3.fromRGB(65, 50, 85)
local PURPLE  = Color3.fromRGB(125, 65, 220)
local LIGHT   = Color3.fromRGB(190, 135, 255)
local TRACK   = Color3.fromRGB(39, 32, 52)
local TEXT    = Color3.fromRGB(245, 238, 255)
local SUBTEXT = Color3.fromRGB(155, 135, 180)

local function make(class, props, radius)
    local obj = Instance.new(class)
    for k, v in pairs(props) do
        obj[k] = v
    end
    if radius then
        local c = Instance.new("UICorner")
        c.CornerRadius = UDim.new(0, radius)
        c.Parent = obj
    end
    return obj
end

-- GUI
local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "FinezezLoader"
ScreenGui.ResetOnSpawn = false
ScreenGui.DisplayOrder = 999999
ScreenGui.IgnoreGuiInset = true
ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
ScreenGui.Parent = GUIParent

-- MAIN FRAME
local Main = make("Frame", {
    Size = UDim2.fromOffset(320, 190),
    Position = UDim2.new(0.5, -160, 0.5, -95),
    BackgroundColor3 = BG,
    BorderSizePixel = 0,
    Active = true,
    Parent = ScreenGui,
}, 16)

local border = Instance.new("UIStroke")
border.Color = BORDER
border.Thickness = 2
border.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
border.Parent = Main

-- TITLE
make("TextLabel", {
    Size = UDim2.new(1, 0, 0, 36),
    Position = UDim2.fromOffset(0, 12),
    BackgroundTransparency = 1,
    Text = TITLE,
    TextColor3 = TEXT,
    Font = Enum.Font.GothamBold,
    TextSize = 21,
    Parent = Main,
})

-- DIVIDER
make("Frame", {
    Size = UDim2.new(1, -36, 0, 2),
    Position = UDim2.fromOffset(18, 54),
    BackgroundColor3 = DIVIDER,
    BorderSizePixel = 0,
    Parent = Main,
})

-- PERCENT TEXT
local Percent = make("TextLabel", {
    Size = UDim2.new(1, 0, 0, 34),
    Position = UDim2.fromOffset(0, 68),
    BackgroundTransparency = 1,
    Text = "0%",
    TextColor3 = TEXT,
    Font = Enum.Font.GothamBlack,
    TextSize = 28,
    Parent = Main,
})

-- BAR TRACK
local Track = make("Frame", {
    Size = UDim2.new(1, -40, 0, 18),
    Position = UDim2.fromOffset(20, 112),
    BackgroundColor3 = TRACK,
    BorderSizePixel = 0,
    ClipsDescendants = true,
    Parent = Main,
}, 9)

-- BAR FILL
local Fill = make("Frame", {
    Size = UDim2.new(0, 0, 1, 0),
    BackgroundColor3 = PURPLE,
    BorderSizePixel = 0,
    Parent = Track,
}, 9)

local grad = Instance.new("UIGradient")
grad.Color = ColorSequence.new({
    ColorSequenceKeypoint.new(0, PURPLE),
    ColorSequenceKeypoint.new(1, LIGHT),
})
grad.Parent = Fill

-- FOOTER
make("TextLabel", {
    Size = UDim2.new(1, 0, 0, 18),
    Position = UDim2.new(0, 0, 1, -30),
    BackgroundTransparency = 1,
    Text = FOOTER,
    TextColor3 = SUBTEXT,
    Font = Enum.Font.Gotham,
    TextSize = 13,
    Parent = Main,
})

-- DRAGGING (MOUSE + TOUCH)
do
    local dragging, dragStart, startPos

    Main.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1
            or input.UserInputType == Enum.UserInputType.Touch then

            dragging = true
            dragStart = input.Position
            startPos = Main.Position

            local c
            c = input.Changed:Connect(function()
                if input.UserInputState == Enum.UserInputState.End then
                    dragging = false
                    c:Disconnect()
                end
            end)
        end
    end)

    UserInputService.InputChanged:Connect(function(input)
        if dragging and (
            input.UserInputType == Enum.UserInputType.MouseMovement
            or input.UserInputType == Enum.UserInputType.Touch
        ) then
            local d = input.Position - dragStart

            Main.Position = UDim2.new(
                startPos.X.Scale, startPos.X.Offset + d.X,
                startPos.Y.Scale, startPos.Y.Offset + d.Y
            )
        end
    end)
end

-- LOADING (0 -> 100 OVER 120 SECONDS)
task.spawn(function()
    local stepTime = TOTAL_TIME / 100

    for i = 1, 100 do
        if not ScreenGui.Parent then return end

        task.wait(stepTime)
        Percent.Text = i .. "%"

        TweenService:Create(
            Fill,
            TweenInfo.new(stepTime, Enum.EasingStyle.Linear),
            {Size = UDim2.new(i / 100, 0, 1, 0)}
        ):Play()
    end

    Percent.Text = "100%"
    Fill.Size = UDim2.new(1, 0, 1, 0)

    -- LOAD LINKED SCRIPT
    local ok, err = pcall(function()
        local source = game:HttpGet(SCRIPT_URL)
        local loadedScript = loadstring(source)

        assert(loadedScript, "Script compilation failed")
        loadedScript()
    end)

    if not ok then
        warn("FINEZEZ HUB: Failed to load script - " .. tostring(err))
    end
end)
