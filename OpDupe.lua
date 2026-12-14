
-- FINEZEZ HUB | RollBrawl Visual Gem Spoof
-- Made By Finezez

local Players = game:GetService("Players")
local UserInputService = game:GetService("UserInputService")

local plr = Players.LocalPlayer
local pg = plr:WaitForChild("PlayerGui")

local GUIParent = (gethui and gethui()) or game:GetService("CoreGui")

-- Remove previous GUI
local old = GUIParent:FindFirstChild("FinezezGemGUI")
if old then old:Destroy() end

local connections = {}

local function track(conn)
    connections[#connections + 1] = conn
    return conn
end

-- PREMIUM THEME
local BG = Color3.fromRGB(16, 17, 25)
local BORDER = Color3.fromRGB(135, 95, 255)
local DIVIDER = Color3.fromRGB(48, 46, 68)
local PURPLE = Color3.fromRGB(115, 75, 235)
local OFF = Color3.fromRGB(48, 45, 65)
local FIELD = Color3.fromRGB(30, 31, 44)
local TEXT = Color3.fromRGB(245, 245, 255)
local SUBTEXT = Color3.fromRGB(145, 140, 170)
local GOOD = Color3.fromRGB(100, 220, 155)
local BAD = Color3.fromRGB(255, 105, 115)

-- HELPERS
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

local function stroke(obj, color, thickness)
    local s = Instance.new("UIStroke")
    s.Color = color
    s.Thickness = thickness
    s.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
    s.Parent = obj
end

-- DRAG SYSTEM
local function makeDraggable(handle, target, onTap)
    local dragging, moved, dragStart, startPos

    track(handle.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1
        or input.UserInputType == Enum.UserInputType.Touch then

            dragging = true
            moved = false
            dragStart = input.Position
            startPos = target.Position

            local connection
            connection = input.Changed:Connect(function()
                if input.UserInputState == Enum.UserInputState.End then
                    dragging = false
                    connection:Disconnect()

                    if not moved and onTap then
                        onTap()
                    end
                end
            end)
        end
    end))

    track(UserInputService.InputChanged:Connect(function(input)
        if dragging and (
            input.UserInputType == Enum.UserInputType.MouseMovement
            or input.UserInputType == Enum.UserInputType.Touch
        ) then

            local delta = input.Position - dragStart

            if delta.Magnitude > 6 then
                moved = true
            end

            if moved then
                target.Position = UDim2.new(
                    startPos.X.Scale,
                    startPos.X.Offset + delta.X,
                    startPos.Y.Scale,
                    startPos.Y.Offset + delta.Y
                )
            end
        end
    end))
end

-- MAIN GUI
local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "FinezezGemGUI"
ScreenGui.ResetOnSpawn = false
ScreenGui.DisplayOrder = 999999
ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
ScreenGui.Parent = GUIParent

-- MAIN FRAME
local Main = make("Frame", {
    Size = UDim2.fromOffset(320, 235),
    Position = UDim2.new(0.5, -160, 0.5, -117),
    BackgroundColor3 = BG,
    BorderSizePixel = 0,
    Active = true,
    Parent = ScreenGui,
}, 16)

stroke(Main, BORDER, 2)

-- HEADER
make("TextLabel", {
    Size = UDim2.new(1, 0, 0, 32),
    Position = UDim2.fromOffset(0, 12),
    BackgroundTransparency = 1,
    Text = "FINEZEZ HUB",
    TextColor3 = TEXT,
    Font = Enum.Font.GothamBlack,
    TextSize = 23,
    Parent = Main,
})

make("TextLabel", {
    Size = UDim2.new(1, 0, 0, 18),
    Position = UDim2.fromOffset(0, 41),
    BackgroundTransparency = 1,
    Text = "ROLLBRAWL  |  VISUAL GEM",
    TextColor3 = BORDER,
    Font = Enum.Font.GothamBold,
    TextSize = 10,
    Parent = Main,
})

-- DIVIDER
make("Frame", {
    Size = UDim2.new(1, -36, 0, 1),
    Position = UDim2.fromOffset(18, 67),
    BackgroundColor3 = DIVIDER,
    BorderSizePixel = 0,
    Parent = Main,
})

-- INPUT
local GemValue = make("TextBox", {
    Size = UDim2.new(1, -40, 0, 40),
    Position = UDim2.fromOffset(20, 80),
    BackgroundColor3 = FIELD,
    PlaceholderText = "Enter gem amount...",
    PlaceholderColor3 = SUBTEXT,
    Text = "",
    TextColor3 = TEXT,
    Font = Enum.Font.GothamMedium,
    TextSize = 14,
    ClearTextOnFocus = false,
    Parent = Main,
}, 10)

-- TOGGLE
local MainButton = make("TextButton", {
    Size = UDim2.new(1, -40, 0, 45),
    Position = UDim2.fromOffset(20, 132),
    BackgroundColor3 = OFF,
    Text = "VISUAL SPOOF : OFF",
    TextColor3 = TEXT,
    Font = Enum.Font.GothamBold,
    TextSize = 14,
    AutoButtonColor = false,
    Parent = Main,
}, 11)

-- STATUS
local Status = make("TextLabel", {
    Size = UDim2.new(1, -40, 0, 18),
    Position = UDim2.fromOffset(20, 182),
    BackgroundTransparency = 1,
    Text = "Status: Ready",
    TextColor3 = SUBTEXT,
    Font = Enum.Font.Gotham,
    TextSize = 11,
    Parent = Main,
})

-- FOOTER
make("TextLabel", {
    Size = UDim2.new(1, 0, 0, 18),
    Position = UDim2.fromOffset(0, 207),
    BackgroundTransparency = 1,
    Text = "MADE BY FINEZEZ",
    TextColor3 = BORDER,
    Font = Enum.Font.GothamBold,
    TextSize = 11,
    Parent = Main,
})

-- FLOATING TOGGLE
local Toggle = make("TextButton", {
    Size = UDim2.fromOffset(52, 52),
    Position = UDim2.new(0, 15, 0.5, 0),
    BackgroundColor3 = BG,
    Text = "FZ",
    TextColor3 = TEXT,
    Font = Enum.Font.GothamBlack,
    TextSize = 17,
    AutoButtonColor = false,
    Active = true,
    Parent = ScreenGui,
}, 26)

stroke(Toggle, BORDER, 2)

makeDraggable(Toggle, Toggle, function()
    Main.Visible = not Main.Visible
end)

makeDraggable(Main, Main)

-- STATUS HELPERS
local function setStatus(text, color)
    Status.Text = "Status: " .. text
    Status.TextColor3 = color or SUBTEXT
end

local active = false

local function setActive(state)
    active = state

    MainButton.Text = state
        and "VISUAL SPOOF : ON"
        or "VISUAL SPOOF : OFF"

    MainButton.BackgroundColor3 = state and PURPLE or OFF
end

-- VISUAL GEM DISPLAY
local PATH = {
    "RollBrawl",
    "HUD",
    "Gems",
    "BlueGems"
}

local fakeAmount, boundLabel, originalText
local textConn, ancConn

local function findGemLabel()
    local node = pg

    for _, name in ipairs(PATH) do
        node = node and node:FindFirstChild(name)
    end

    if not node then return nil end

    if node:IsA("TextLabel") then
        return node
    end

    return node:FindFirstChildWhichIsA("TextLabel", true)
end

local function unbind()
    if textConn then
        textConn:Disconnect()
        textConn = nil
    end

    if ancConn then
        ancConn:Disconnect()
        ancConn = nil
    end

    boundLabel = nil
end

local function bindLabel(label)
    if boundLabel == label then
        label.Text = fakeAmount
        return
    end

    unbind()

    boundLabel = label
    originalText = originalText or label.Text

    label.Text = fakeAmount

    textConn = label:GetPropertyChangedSignal("Text"):Connect(function()
        if fakeAmount and label.Text ~= fakeAmount then
            label.Text = fakeAmount
        end
    end)

    ancConn = label.AncestryChanged:Connect(function(_, parent)
        if not parent then
            unbind()
        end
    end)
end

local function applySpoof()
    local amount = GemValue.Text:gsub("[,%s]", "")

    if not amount:match("^%d+$") then
        setStatus("Invalid number", BAD)
        return
    end

    amount = amount:gsub("^0+(%d)", "%1")
    fakeAmount = amount

    local label = findGemLabel()

    if not label then
        fakeAmount = nil
        setStatus("Gem label not found", BAD)
        return
    end

    bindLabel(label)
    setActive(true)
    setStatus("Visual only: " .. fakeAmount, GOOD)
end

local function resetSpoof()
    if boundLabel and originalText then
        boundLabel.Text = originalText
    end

    fakeAmount = nil
    originalText = nil

    unbind()
    setActive(false)
    setStatus("Reset", SUBTEXT)
end

track(MainButton.MouseButton1Click:Connect(function()
    if active then
        resetSpoof()
    else
        applySpoof()
    end
end))

track(GemValue.FocusLost:Connect(function()
    if active then
        applySpoof()
    end
end))

-- HUD REBUILD WATCHER
task.spawn(function()
    while ScreenGui.Parent do
        task.wait(1)

        if fakeAmount and not boundLabel then
            local label = findGemLabel()

            if label then
                bindLabel(label)
            end
        end
    end
end)

-- CLEANUP
ScreenGui.Destroying:Connect(function()
    unbind()

    for _, connection in ipairs(connections) do
        connection:Disconnect()
    end
end)

print("FINEZEZ HUB | Loaded Successfully")
