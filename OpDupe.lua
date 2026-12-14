
-- FINEZEZ HUB | AYOTO RGB SHIMMER + AUTO EXECUTE
-- Made By Finezez | Delta Executor

local TweenService = game:GetService("TweenService")
local UserInputService = game:GetService("UserInputService")
local RunService = game:GetService("RunService")

local GUIParent = (gethui and gethui()) or game:GetService("CoreGui")

-- REMOVE OLD LOADER
local old = GUIParent:FindFirstChild("FinezezLoader")
if old then old:Destroy() end

-- SETTINGS
local TITLE = "FINEZEZ HUB"
local FOOTER = "MADE BY FINEZEZ"
local TOTAL_TIME = 10
local IMAGE_ID = "rbxassetid://95360077626866"

-- YOUR GEM SCRIPT
local SCRIPT_URL =
"https://raw.githubusercontent.com/weziiotezz-dev/dupeGems/refs/heads/main/OpDupe.lua"

-- COLORS
local BG = Color3.fromRGB(20, 16, 30)
local PURPLE = Color3.fromRGB(125, 65, 220)
local LIGHT = Color3.fromRGB(190, 135, 255)
local TRACK_COLOR = Color3.fromRGB(39, 32, 52)
local TEXT = Color3.fromRGB(245, 238, 255)
local SUBTEXT = Color3.fromRGB(155, 135, 180)

-- HELPER
local function make(class, props, radius)
    local obj = Instance.new(class)

    for k, v in pairs(props) do
        obj[k] = v
    end

    if radius then
        local corner = Instance.new("UICorner")
        corner.CornerRadius = UDim.new(0, radius)
        corner.Parent = obj
    end

    return obj
end

-- SCREEN GUI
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
    ClipsDescendants = false,
    Parent = ScreenGui,
}, 16)

-- MAIN BORDER
local border = Instance.new("UIStroke")
border.Thickness = 2
border.Parent = Main

-- RGB GLOW
local Glow = make("ImageLabel", {
    Name = "RGBGlow",
    Size = UDim2.new(1, 24, 1, 24),
    Position = UDim2.fromOffset(-12, -12),
    BackgroundTransparency = 1,
    Image = IMAGE_ID,
    ImageTransparency = 0.35,
    ScaleType = Enum.ScaleType.Crop,
    ZIndex = 0,
    Parent = Main,
}, 20)

local GlowStroke = Instance.new("UIStroke")
GlowStroke.Thickness = 5
GlowStroke.Parent = Glow

-- BACKGROUND IMAGE
local Background = make("ImageLabel", {
    Name = "BackgroundImage",
    Size = UDim2.fromScale(1, 1),
    BackgroundTransparency = 1,
    BorderSizePixel = 0,
    ScaleType = Enum.ScaleType.Crop,
    Image = IMAGE_ID,
    ImageTransparency = 0.35,
    ZIndex = 1,
    Parent = Main,
}, 16)

local ImageStroke = Instance.new("UIStroke")
ImageStroke.Thickness = 2
ImageStroke.Parent = Background

-- DARK OVERLAY
local Overlay = make("Frame", {
    Size = UDim2.fromScale(1, 1),
    BackgroundColor3 = Color3.new(0, 0, 0),
    BackgroundTransparency = 0.4,
    BorderSizePixel = 0,
    ZIndex = 2,
    Parent = Main,
}, 16)

-- FULL IMAGE SHIMMER
local ImageShine = make("Frame", {
    Name = "ImageShimmer",
    Size = UDim2.fromScale(1, 1),
    BackgroundColor3 = Color3.new(1, 1, 1),
    BackgroundTransparency = 0.15,
    BorderSizePixel = 0,
    ZIndex = 3,
    Parent = Main,
}, 16)

local ImageGradient = Instance.new("UIGradient")
ImageGradient.Rotation = 20
ImageGradient.Transparency = NumberSequence.new({
    NumberSequenceKeypoint.new(0, 1),
    NumberSequenceKeypoint.new(0.42, 1),
    NumberSequenceKeypoint.new(0.5, 0.1),
    NumberSequenceKeypoint.new(0.58, 1),
    NumberSequenceKeypoint.new(1, 1)
})
ImageGradient.Parent = ImageShine

-- TITLE
local Title = make("TextLabel", {
    Size = UDim2.new(1, 0, 0, 36),
    Position = UDim2.fromOffset(0, 12),
    BackgroundTransparency = 1,
    Text = TITLE,
    TextColor3 = TEXT,
    Font = Enum.Font.GothamBlack,
    TextSize = 21,
    ZIndex = 4,
    Parent = Main,
})

local TitleStroke = Instance.new("UIStroke")
TitleStroke.Thickness = 0.8
TitleStroke.Parent = Title

-- TITLE WHITE SHIMMER
local TitleShine = make("TextLabel", {
    Size = Title.Size,
    Position = Title.Position,
    BackgroundTransparency = 1,
    Text = TITLE,
    TextColor3 = Color3.new(1, 1, 1),
    TextTransparency = 0,
    Font = Title.Font,
    TextSize = Title.TextSize,
    ZIndex = 5,
    Parent = Main,
})

local TitleGradient = Instance.new("UIGradient")
TitleGradient.Rotation = 15
TitleGradient.Transparency = NumberSequence.new({
    NumberSequenceKeypoint.new(0, 1),
    NumberSequenceKeypoint.new(0.43, 1),
    NumberSequenceKeypoint.new(0.5, 0),
    NumberSequenceKeypoint.new(0.57, 1),
    NumberSequenceKeypoint.new(1, 1)
})
TitleGradient.Parent = TitleShine

-- DIVIDER
make("Frame", {
    Size = UDim2.new(1, -36, 0, 2),
    Position = UDim2.fromOffset(18, 54),
    BackgroundColor3 = Color3.fromRGB(65, 50, 85),
    BorderSizePixel = 0,
    ZIndex = 4,
    Parent = Main,
})

-- PERCENT
local Percent = make("TextLabel", {
    Size = UDim2.new(1, 0, 0, 34),
    Position = UDim2.fromOffset(0, 68),
    BackgroundTransparency = 1,
    Text = "0%",
    TextColor3 = TEXT,
    Font = Enum.Font.GothamBlack,
    TextSize = 28,
    ZIndex = 4,
    Parent = Main,
})

-- BAR TRACK
local Track = make("Frame", {
    Size = UDim2.new(1, -40, 0, 18),
    Position = UDim2.fromOffset(20, 112),
    BackgroundColor3 = TRACK_COLOR,
    BorderSizePixel = 0,
    ClipsDescendants = true,
    ZIndex = 4,
    Parent = Main,
}, 9)

-- BAR FILL
local Fill = make("Frame", {
    Size = UDim2.new(0, 0, 1, 0),
    BackgroundColor3 = PURPLE,
    BorderSizePixel = 0,
    ZIndex = 5,
    Parent = Track,
}, 9)

local BarGradient = Instance.new("UIGradient")
BarGradient.Color = ColorSequence.new({
    ColorSequenceKeypoint.new(0, PURPLE),
    ColorSequenceKeypoint.new(1, LIGHT),
})
BarGradient.Parent = Fill

-- BAR SHIMMER
local BarShine = make("Frame", {
    Size = UDim2.new(0.22, 0, 1, 0),
    Position = UDim2.new(-0.3, 0, 0, 0),
    BackgroundColor3 = Color3.new(1, 1, 1),
    BackgroundTransparency = 0.2,
    BorderSizePixel = 0,
    ZIndex = 6,
    Parent = Fill,
}, 9)

local BarShineGradient = Instance.new("UIGradient")
BarShineGradient.Transparency = NumberSequence.new({
    NumberSequenceKeypoint.new(0, 1),
    NumberSequenceKeypoint.new(0.5, 0),
    NumberSequenceKeypoint.new(1, 1)
})
BarShineGradient.Parent = BarShine

-- FOOTER
local Footer = make("TextLabel", {
    Size = UDim2.new(1, 0, 0, 18),
    Position = UDim2.new(0, 0, 1, -30),
    BackgroundTransparency = 1,
    Text = FOOTER,
    TextColor3 = SUBTEXT,
    Font = Enum.Font.GothamBold,
    TextSize = 13,
    ZIndex = 4,
    Parent = Main,
})

local FooterShine = make("TextLabel", {
    Size = Footer.Size,
    Position = Footer.Position,
    BackgroundTransparency = 1,
    Text = FOOTER,
    TextColor3 = Color3.new(1, 1, 1),
    Font = Footer.Font,
    TextSize = Footer.TextSize,
    ZIndex = 5,
    Parent = Main,
})

local FooterGradient = Instance.new("UIGradient")
FooterGradient.Transparency = NumberSequence.new({
    NumberSequenceKeypoint.new(0, 1),
    NumberSequenceKeypoint.new(0.43, 1),
    NumberSequenceKeypoint.new(0.5, 0),
    NumberSequenceKeypoint.new(0.57, 1),
    NumberSequenceKeypoint.new(1, 1)
})
FooterGradient.Parent = FooterShine

-- DRAGGING
do
    local dragging = false
    local dragStart
    local startPos

    Main.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1
        or input.UserInputType == Enum.UserInputType.Touch then
            dragging = true
            dragStart = input.Position
            startPos = Main.Position
        end
    end)

    UserInputService.InputChanged:Connect(function(input)
        if dragging and (
            input.UserInputType == Enum.UserInputType.MouseMovement
            or input.UserInputType == Enum.UserInputType.Touch
        ) then
            local delta = input.Position - dragStart

            Main.Position = UDim2.new(
                startPos.X.Scale,
                startPos.X.Offset + delta.X,
                startPos.Y.Scale,
                startPos.Y.Offset + delta.Y
            )
        end
    end)

    UserInputService.InputEnded:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1
        or input.UserInputType == Enum.UserInputType.Touch then
            dragging = false
        end
    end)
end

-- RGB + SHIMMER ANIMATION
local hue = 0
local pulse = 0
local shimmerPosition = -1.5
local shimmerWait = 0
local shimmerActive = false

local RGBConnection

RGBConnection = RunService.RenderStepped:Connect(function(dt)
    if not ScreenGui.Parent then
        RGBConnection:Disconnect()
        return
    end

    hue = (hue + dt * 0.35) % 1
    pulse = (pulse + dt * 2) % (math.pi * 2)

    local color = Color3.fromHSV(hue, 1, 1)
    local nextColor = Color3.fromHSV((hue + 0.15) % 1, 1, 1)
    local shine = 0.5 + math.sin(pulse) * 0.5

    -- RGB IMAGE
    Background.ImageColor3 = color
    Background.ImageTransparency = 0.35 + (1 - shine) * 0.15

    -- RGB GLOW
    Glow.ImageColor3 = color
    Glow.ImageTransparency = 0.2 + (1 - shine) * 0.35

    -- RGB BORDERS
    ImageStroke.Color = color
    border.Color = color
    GlowStroke.Color = nextColor
    TitleStroke.Color = nextColor

    -- RGB TITLE + FOOTER
    Title.TextColor3 = color
    Footer.TextColor3 = nextColor

    -- RGB BAR
    Fill.BackgroundColor3 = color

    -- REPEATING SHIMMER
    if not shimmerActive then
        shimmerWait = shimmerWait + dt

        if shimmerWait >= 1.1 then
            shimmerActive = true
            shimmerPosition = -1.5
            shimmerWait = 0
        end
    else
        shimmerPosition = shimmerPosition + dt * 1.5

        if shimmerPosition >= 1.5 then
            shimmerActive = false
            shimmerWait = 0
        end
    end

    -- FULL IMAGE SHIMMER
    ImageGradient.Offset = Vector2.new(shimmerPosition, 0)

    -- TITLE SHIMMER
    TitleGradient.Offset = Vector2.new(shimmerPosition, 0)

    -- FOOTER SHIMMER
    FooterGradient.Offset = Vector2.new(shimmerPosition, 0)

    -- GLOW PULSE
    GlowStroke.Thickness = 4 + shine * 2
    border.Thickness = 1.5 + shine

    -- LOADING BAR HIGHLIGHT
    BarShine.Position = UDim2.new(
        (os.clock() * 0.8) % 1.5 - 0.25,
        0, 0, 0
    )
end)

-- LOADING + GITHUB EXECUTION
task.spawn(function()
    local startTime = os.clock()

    while os.clock() - startTime < TOTAL_TIME do
        if not ScreenGui.Parent then return end

        local progress = math.clamp(
            (os.clock() - startTime) / TOTAL_TIME,
            0,
            1
        )

        Percent.Text = math.floor(progress * 100) .. "%"

        Fill.Size = UDim2.new(progress, 0, 1, 0)

        task.wait(0.05)
    end

    Percent.Text = "100%"
    Fill.Size = UDim2.new(1, 0, 1, 0)

    -- KEEP RGB + SHIMMER RUNNING
    warn("FINEZEZ HUB: Loading complete!")

    -- EXECUTE YOUR GITHUB GEM DISPLAY SCRIPT
    local success, err = pcall(function()
        local source = game:HttpGet(SCRIPT_URL)
        local loadedFunction, compileError = loadstring(source)

        if not loadedFunction then
            error(compileError or "Could not compile GitHub script")
        end

        loadedFunction()
    end)

    if success then
        warn("FINEZEZ HUB: Gem display loaded successfully!")
    else
        warn("FINEZEZ HUB: Execution failed: " .. tostring(err))
        Percent.Text = "LOAD ERROR"
    end
end)
