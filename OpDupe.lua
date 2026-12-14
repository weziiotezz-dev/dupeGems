
-- FINEZEZ HUB | RollBrawl Gem Display
-- Made By Finezez
-- RGB EDITION | LOCAL DISPLAY ONLY

local Players = game:GetService("Players")
local UserInputService = game:GetService("UserInputService")
local RunService = game:GetService("RunService")

local plr = Players.LocalPlayer
local pg = plr:WaitForChild("PlayerGui")
local GUIParent = (gethui and gethui()) or game:GetService("CoreGui")

local old = GUIParent:FindFirstChild("FinezezGemGUI")
if old then old:Destroy() end

local connections = {}

local function track(conn)
    connections[#connections + 1] = conn
    return conn
end

-- THEME
local BG = Color3.fromRGB(16,17,25)
local BORDER = Color3.fromRGB(135,95,255)
local DIVIDER = Color3.fromRGB(48,46,68)
local PURPLE = Color3.fromRGB(115,75,235)
local OFF = Color3.fromRGB(48,45,65)
local FIELD = Color3.fromRGB(30,31,44)
local TEXT = Color3.fromRGB(245,245,255)
local SUBTEXT = Color3.fromRGB(145,140,170)
local GOOD = Color3.fromRGB(100,220,155)
local BAD = Color3.fromRGB(255,105,115)

local INTERVAL = 0.10

local function make(class, props, radius)
    local obj = Instance.new(class)
    for k,v in pairs(props) do obj[k] = v end

    if radius then
        local c = Instance.new("UICorner")
        c.CornerRadius = UDim.new(0,radius)
        c.Parent = obj
    end

    return obj
end

local function stroke(obj,color,thickness)
    local s = Instance.new("UIStroke")
    s.Color = color
    s.Thickness = thickness
    s.Parent = obj
end

-- DRAG
local function makeDraggable(handle,target,onTap)
    local dragging,moved,dragStart,startPos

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
                    if not moved and onTap then onTap() end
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
            if delta.Magnitude > 6 then moved = true end

            if moved then
                target.Position = UDim2.new(
                    startPos.X.Scale,startPos.X.Offset+delta.X,
                    startPos.Y.Scale,startPos.Y.Offset+delta.Y
                )
            end
        end
    end))
end

-- GUI
local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "FinezezGemGUI"
ScreenGui.ResetOnSpawn = false
ScreenGui.DisplayOrder = 999999
ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
ScreenGui.Parent = GUIParent

local Main = make("Frame",{
    Size = UDim2.fromOffset(320,335),
    Position = UDim2.new(0.5,-160,0.5,-167),
    BackgroundColor3 = BG,
    BackgroundTransparency = 1,
    BorderSizePixel = 0,
    Active = true,
    Parent = ScreenGui
},16)

stroke(Main,BORDER,2)

-- BACKGROUND IMAGE
local Background = make("ImageLabel",{
    Size = UDim2.fromScale(1,1),
    Position = UDim2.fromScale(0,0),
    BackgroundTransparency = 1,
    BorderSizePixel = 0,
    ScaleType = Enum.ScaleType.Crop,
    Image = "rbxassetid://95360077626866",
    ImageTransparency = 0,
    ZIndex = 0,
    Parent = Main
},16)

local Title = make("TextLabel",{
    Size = UDim2.new(1,0,0,32),
    Position = UDim2.fromOffset(0,12),
    BackgroundTransparency = 1,
    Text = "FINEZEZ HUB",
    TextColor3 = TEXT,
    Font = Enum.Font.GothamBlack,
    TextSize = 23,
    Parent = Main
})

local Subtitle = make("TextLabel",{
    Size = UDim2.new(1,0,0,18),
    Position = UDim2.fromOffset(0,41),
    BackgroundTransparency = 1,
    Text = "ROLLBRAWL  |  DUPE GEMS",
    TextColor3 = BORDER,
    Font = Enum.Font.GothamBold,
    TextSize = 10,
    Parent = Main
})

make("Frame",{
    Size = UDim2.new(1,-36,0,1),
    Position = UDim2.fromOffset(18,67),
    BackgroundColor3 = DIVIDER,
    BorderSizePixel = 0,
    Parent = Main
})

local GemValue = make("TextBox",{
    Size = UDim2.new(1,-40,0,40),
    Position = UDim2.fromOffset(20,80),
    BackgroundColor3 = FIELD,
    PlaceholderText = "Enter starting gem amount...",
    PlaceholderColor3 = SUBTEXT,
    Text = "",
    TextColor3 = TEXT,
    Font = Enum.Font.GothamMedium,
    TextSize = 14,
    ClearTextOnFocus = false,
    Parent = Main
},10)

local AddValue = make("TextBox",{
    Size = UDim2.new(1,-40,0,40),
    Position = UDim2.fromOffset(20,128),
    BackgroundColor3 = FIELD,
    PlaceholderText = "Enter amount to add each 0.10 sec...",
    PlaceholderColor3 = SUBTEXT,
    Text = "1000",
    TextColor3 = TEXT,
    Font = Enum.Font.GothamMedium,
    TextSize = 13,
    ClearTextOnFocus = false,
    Parent = Main
},10)

local MainButton = make("TextButton",{
    Size = UDim2.new(1,-40,0,40),
    Position = UDim2.fromOffset(20,176),
    BackgroundColor3 = OFF,
    Text = "DUPE GEMS : OFF",
    TextColor3 = TEXT,
    Font = Enum.Font.GothamBold,
    TextSize = 14,
    AutoButtonColor = false,
    Parent = Main
},10)

local AutoButton = make("TextButton",{
    Size = UDim2.new(1,-40,0,40),
    Position = UDim2.fromOffset(20,224),
    BackgroundColor3 = OFF,
    Text = "AUTO ADD : OFF",
    TextColor3 = TEXT,
    Font = Enum.Font.GothamBold,
    TextSize = 14,
    AutoButtonColor = false,
    Parent = Main
},10)

local Status = make("TextLabel",{
    Size = UDim2.new(1,-40,0,30),
    Position = UDim2.fromOffset(20,273),
    BackgroundTransparency = 1,
    Text = "Status: Ready",
    TextColor3 = SUBTEXT,
    Font = Enum.Font.Gotham,
    TextSize = 10,
    TextWrapped = true,
    Parent = Main
})

local Footer = make("TextLabel",{
    Size = UDim2.new(1,0,0,18),
    Position = UDim2.fromOffset(0,310),
    BackgroundTransparency = 1,
    Text = "MADE BY FINEZEZ",
    TextColor3 = BORDER,
    Font = Enum.Font.GothamBold,
    TextSize = 11,
    Parent = Main
})

local Toggle = make("TextButton",{
    Size = UDim2.fromOffset(52,52),
    Position = UDim2.new(0,15,0.5,0),
    BackgroundColor3 = BG,
    Text = "FZ",
    TextColor3 = TEXT,
    Font = Enum.Font.GothamBlack,
    TextSize = 17,
    AutoButtonColor = false,
    Active = true,
    Parent = ScreenGui
},26)

stroke(Toggle,BORDER,2)

makeDraggable(Toggle,Toggle,function()
    Main.Visible = not Main.Visible
end)

makeDraggable(Main,Main)

-- STATUS
local function setStatus(msg,color)
    Status.Text = "Status: "..msg
    Status.TextColor3 = color or SUBTEXT
end

-- GEM DISPLAY
local PATH = {"RollBrawl","HUD","Gems","BlueGems"}

local fakeAmount
local boundLabel
local textConn
local ancConn

local active = false
local autoActive = false
local autoToken = 0

local currentAmount = 0
local savedAmount = 0
local autoAdded = 0
local hasStarted = false
local ADD_AMOUNT = 1000

local function formatNumber(number)
    local s = tostring(math.floor(number))
    local formatted = s:reverse():gsub("(%d%d%d)","%1,"):reverse()
    return formatted:gsub("^,","")
end

local function findGemLabel()
    local node = pg

    for _,name in ipairs(PATH) do
        node = node and node:FindFirstChild(name)
    end

    if not node then return nil end
    if node:IsA("TextLabel") then return node end

    return node:FindFirstChildWhichIsA("TextLabel",true)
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

local function updateDisplay()
    fakeAmount = formatNumber(currentAmount)

    if boundLabel and boundLabel.Parent then
        boundLabel.Text = fakeAmount
    end
end

local function bindLabel(label)
    if boundLabel == label then
        updateDisplay()
        return
    end

    unbind()
    boundLabel = label
    updateDisplay()

    textConn = label:GetPropertyChangedSignal("Text"):Connect(function()
        if hasStarted and fakeAmount and label.Text ~= fakeAmount then
            label.Text = fakeAmount
        end
    end)

    ancConn = label.AncestryChanged:Connect(function(_,parent)
        if not parent then
            unbind()
        end
    end)
end

local function setActive(state)
    active = state

    MainButton.Text = state
        and "DUPE GEMS : ON"
        or "DUPE GEMS : OFF"

    MainButton.BackgroundColor3 = state and PURPLE or OFF
end

-- AUTO ADD
local function setAuto(state)
    autoActive = state

    AutoButton.Text = state
        and "AUTO ADD : ON"
        or "AUTO ADD : OFF"

    AutoButton.BackgroundColor3 = state and PURPLE or OFF

    autoToken += 1
    local token = autoToken

    if state then
        if not active then
            autoActive = false
            AutoButton.Text = "AUTO ADD : OFF"
            AutoButton.BackgroundColor3 = OFF
            setStatus("Turn on DUPE GEMS first",BAD)
            return
        end

        local amountText = AddValue.Text:gsub("[,%s]","")
        if not amountText:match("^%d+$") then
            autoActive = false
            AutoButton.Text = "AUTO ADD : OFF"
            AutoButton.BackgroundColor3 = OFF
            setStatus("Enter a valid add amount",BAD)
            return
        end

        ADD_AMOUNT = tonumber(amountText)
        if not ADD_AMOUNT or ADD_AMOUNT <= 0 then
            autoActive = false
            AutoButton.Text = "AUTO ADD : OFF"
            AutoButton.BackgroundColor3 = OFF
            setStatus("Add amount must be above zero",BAD)
            return
        end

        task.spawn(function()
            while autoActive and autoToken == token do
                currentAmount += ADD_AMOUNT
                savedAmount = currentAmount
                autoAdded += ADD_AMOUNT
                updateDisplay()

                setStatus(
                    "Gems: "..fakeAmount
                    .." | Added: +"..formatNumber(autoAdded),
                    GOOD
                )

                task.wait(INTERVAL)
            end
        end)
    else
        savedAmount = currentAmount
        if active then
            setStatus("Auto OFF | Saved: "..formatNumber(savedAmount),SUBTEXT)
        end
    end
end

-- APPLY / RESUME
local function applySpoof()
    if not hasStarted then
        local amount = GemValue.Text:gsub("[,%s]","")
        if not amount:match("^%d+$") then
            setStatus("Invalid starting amount",BAD)
            return
        end

        local number = tonumber(amount)
        if not number then
            setStatus("Invalid number",BAD)
            return
        end

        currentAmount = number
        savedAmount = number
        autoAdded = 0
        hasStarted = true
    else
        currentAmount = savedAmount
    end

    local label = findGemLabel()
    if not label then
        setStatus("Gem label not found",BAD)
        return
    end

    bindLabel(label)
    updateDisplay()
    savedAmount = currentAmount
    setActive(true)

    setStatus("Current Gems: "..fakeAmount,GOOD)
end

-- OFF WITHOUT RESETTING
local function resetSpoof()
    setAuto(false)
    savedAmount = currentAmount
    fakeAmount = formatNumber(savedAmount)

    if boundLabel and boundLabel.Parent then
        boundLabel.Text = fakeAmount
    end

    setActive(false)

    setStatus(
        "Saved: "..fakeAmount
        .." | Added: +"..formatNumber(autoAdded),
        GOOD
    )
end

-- BUTTONS
track(MainButton.MouseButton1Click:Connect(function()
    if active then
        resetSpoof()
    else
        applySpoof()
    end
end))

track(AutoButton.MouseButton1Click:Connect(function()
    if not active then
        setStatus("Turn on DUPE GEMS first",BAD)
        return
    end

    setAuto(not autoActive)
end))

track(GemValue.FocusLost:Connect(function()
    if active or hasStarted then
        setStatus("Starting amount locked",SUBTEXT)
    end
end))

track(AddValue.FocusLost:Connect(function()
    local amount = AddValue.Text:gsub("[,%s]","")
    if amount:match("^%d+$") and tonumber(amount) > 0 then
        ADD_AMOUNT = tonumber(amount)
        setStatus("Add amount set: +"..formatNumber(ADD_AMOUNT),GOOD)
    else
        setStatus("Enter a valid positive add amount",BAD)
    end
end))

-- HUD REBUILD WATCHER
task.spawn(function()
    while ScreenGui.Parent do
        task.wait(0.5)

        if hasStarted then
            local label = findGemLabel()
            if label and label ~= boundLabel then
                bindLabel(label)
            elseif label and boundLabel == label then
                if label.Text ~= fakeAmount then
                    label.Text = fakeAmount
                end
            end
        end
    end
end)

-- RGB RAINBOW EFFECT
local rgbHue = 0

local rgbConnection = RunService.Heartbeat:Connect(function(dt)
    if not ScreenGui.Parent then
        rgbConnection:Disconnect()
        return
    end

    rgbHue = (rgbHue + dt * 0.25) % 1
    local rainbow = Color3.fromHSV(rgbHue,1,1)

    -- RGB BACKGROUND IMAGE
    Background.ImageColor3 = rainbow

    -- RGB UI STROKES
    for _,obj in ipairs(ScreenGui:GetDescendants()) do
        if obj:IsA("UIStroke") then
            obj.Color = rainbow
        end
    end

    Title.TextColor3 = rainbow
    Subtitle.TextColor3 = rainbow
    Footer.TextColor3 = rainbow
    Toggle.BackgroundColor3 = rainbow
end)

-- CLEANUP
ScreenGui.Destroying:Connect(function()
    setAuto(false)
    unbind()

    if rgbConnection then
        rgbConnection:Disconnect()
    end

    for _,connection in ipairs(connections) do
        connection:Disconnect()
    end
end)

print("FINEZEZ HUB | RGB Loaded Successfully")
