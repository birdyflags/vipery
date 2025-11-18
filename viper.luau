local UI = {}

local TweenService = game:GetService("TweenService")
local UserInputService = game:GetService("UserInputService")
local RunService = game:GetService("RunService")
local TextService = game:GetService("TextService")

UI.Theme = {
    Background = Color3.fromRGB(16, 16, 19),
    BackgroundSecondary = Color3.fromRGB(24, 24, 27),
    BackgroundTertiary = Color3.fromRGB(32, 32, 36),
    Text = Color3.fromRGB(255, 255, 255),
    TextSecondary = Color3.fromRGB(202, 202, 207),
    TextTertiary = Color3.fromRGB(150, 150, 155),
    Accent = Color3.fromRGB(181, 126, 220),
    AccentSecondary = Color3.fromRGB(160, 100, 200),
    Success = Color3.fromRGB(46, 204, 113),
    Error = Color3.fromRGB(231, 76, 60),
    Warning = Color3.fromRGB(241, 196, 15),
    Info = Color3.fromRGB(52, 152, 219),
    Border = Color3.fromRGB(60, 60, 65),
    Hover = Color3.fromRGB(45, 45, 50),
    Active = Color3.fromRGB(55, 55, 60),
    Shadow = Color3.fromRGB(0, 0, 0),
    
    AccentGradient = {
        ColorSequenceKeypoint.new(0, Color3.fromRGB(181, 126, 220)),
        ColorSequenceKeypoint.new(1, Color3.fromRGB(140, 90, 200))
    },
    
    Dropdown = {
        Background = Color3.fromRGB(30, 30, 35),
        Hover = Color3.fromRGB(40, 40, 45),
        Selected = Color3.fromRGB(60, 60, 70)
    },
    
    Tab = {
        Active = Color3.fromRGB(200, 200, 200),
        Inactive = Color3.fromRGB(150, 150, 150),
        Hover = Color3.fromRGB(230, 230, 230)
    },
    
    Tooltip = {
        Background = Color3.fromRGB(30, 30, 35),
        Text = Color3.fromRGB(240, 240, 240)
    },
    
    Modal = {
        Overlay = Color3.fromRGB(0, 0, 0),
        Background = Color3.fromRGB(30, 30, 35),
        Border = Color3.fromRGB(60, 60, 65)
    },
    
    TweenInfo = {
        Default = TweenInfo.new(0.2, Enum.EasingStyle.Quad, Enum.EasingDirection.Out),
        Hover = TweenInfo.new(0.15, Enum.EasingStyle.Quad, Enum.EasingDirection.Out),
        Toggle = TweenInfo.new(0.15, Enum.EasingStyle.Quad, Enum.EasingDirection.Out),
        Notification = TweenInfo.new(0.3, Enum.EasingStyle.Back, Enum.EasingDirection.Out)
    }
    
    -- Animation settings
    TweenSpeed = 0.2,
    HoverTweenInfo = TweenInfo.new(0.2, EasingStyle.Quad, EasingDirection.Out),
    ToggleTweenInfo = TweenInfo.new(0.15, EasingStyle.Quad, EasingDirection.Out)
}

-- Helper function to create tween
local function tween(instance, properties, tweenInfo)
    local tween = TweenService:Create(instance, tweenInfo or UI.Theme.HoverTweenInfo, properties)
    tween:Play()
    return tween
end

-- Create a new UI instance
function UI.new()
    local self = setmetatable({}, { __index = UI })
    
    -- Create main UI elements
    self.screenGui = Instance.new("ScreenGui")
    self.screenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
    self.screenGui.Parent = game.StarterGui
    
    -- Initialize other properties
    self.tabs = {}
    self.currentTab = nil
    
    -- Create main frame
    self:createMainFrame()
    
    return self
end

-- Apply theme to an instance
function UI:applyTheme(instance, elementType)
    if not instance then return end
    
    if elementType == "Frame" then
        instance.BackgroundColor3 = self.Theme.Background
    elseif elementType == "TextLabel" then
        instance.TextColor3 = self.Theme.Text
    elseif elementType == "TextButton" then
        instance.TextColor3 = self.Theme.Text
        instance.BackgroundColor3 = self.Theme.BackgroundSecondary
    end
end

-- Create main application frame
function UI:createMainFrame()
    -- Main container
    self.mainFrame = Instance.new("Frame")
    self.mainFrame.ClipsDescendants = true
    self.mainFrame.AnchorPoint = Vector2.new(0.5, 0.5)
    self.mainFrame.Position = UDim2.new(0.5, 0, 0.5, 0)
    self.mainFrame.Size = UDim2.new(0, 674, 0, 560)
    self.mainFrame.BackgroundColor3 = self.Theme.Background
    self.mainFrame.Parent = self.screenGui
    
    -- Add corner radius
    local corner = Instance.new("UICorner")
    corner.CornerRadius = UDim.new(0, 4)
    corner.Parent = self.mainFrame
    
    -- Create bottom bar
    self:createBottomBar()
    
    -- Create tab container
    self:createTabContainer()
end

-- Create bottom bar with title and tabs
function UI:createBottomBar()
    -- Bottom bar container
    local bottomBar = Instance.new("Frame")
    bottomBar.AnchorPoint = Vector2.new(0.5, 1)
    bottomBar.Position = UDim2.new(0.5, 0, 1, 0)
    bottomBar.Size = UDim2.new(1, 0, 0, 39)
    bottomBar.BackgroundColor3 = self.Theme.Background
    bottomBar.Parent = self.mainFrame
    
    -- Add corner radius to bottom corners only
    local corner = Instance.new("UICorner")
    corner.CornerRadius = UDim.new(0, 4)
    corner.Parent = bottomBar
    
    -- Top border
    local border = Instance.new("Frame")
    border.AnchorPoint = Vector2.new(0.5, 0)
    border.Position = UDim2.new(0.5, 0, 0, 0)
    border.Size = UDim2.new(1, 1, 0, 1)
    border.BackgroundColor3 = self.Theme.Border
    border.Parent = bottomBar
    
    -- Title
    local title = Instance.new("TextLabel")
    title.Text = "<font color="..tostring(self.Theme.Accent)">VIPER</font><font color="..tostring(self.Theme.Text)">HUB</font>"
    title.RichText = true
    title.AnchorPoint = Vector2.new(1, 0.5)
    title.Position = UDim2.new(1, -12, 0.5, 0)
    title.Font = Enum.Font.GothamSemibold
    title.TextSize = 15
    title.BackgroundTransparency = 1
    title.TextXAlignment = Enum.TextXAlignment.Right
    title.Parent = bottomBar
    
    -- Tabs container
    self.tabContainer = Instance.new("Frame")
    self.tabContainer.BackgroundTransparency = 1
    self.tabContainer.Size = UDim2.new(0, 500, 1, 0)
    self.tabContainer.Position = UDim2.new(0, 10, 0, 0)
    self.tabContainer.Parent = bottomBar
    
    -- Tabs layout
    local layout = Instance.new("UIListLayout")
    layout.Padding = UDim.new(0, 10)
    layout.FillDirection = Enum.FillDirection.Horizontal
    layout.VerticalAlignment = Enum.VerticalAlignment.Center
    layout.Parent = self.tabContainer
end

-- Create tab container
function UI:createTabContainer()
    -- Tab content container
    self.tabContent = Instance.new("Frame")
    self.tabContent.BackgroundTransparency = 1
    self.tabContent.Size = UDim2.new(1, 0, 1, -40)
    self.tabContent.Position = UDim2.new(0, 0, 0, 0)
    self.tabContent.Parent = self.mainFrame
    
    -- Left section
    self.leftSection = Instance.new("ScrollingFrame")
    self.leftSection.ScrollBarThickness = 4
    self.leftSection.ScrollBarImageColor3 = self.Theme.Accent
    self.leftSection.BackgroundTransparency = 1
    self.leftSection.Size = UDim2.new(0.5, -5, 1, -10)
    self.leftSection.Position = UDim2.new(0, 5, 0, 5)
    self.leftSection.Parent = self.tabContent
    
    -- Right section
    self.rightSection = Instance.new("ScrollingFrame")
    self.rightSection.ScrollBarThickness = 4
    self.rightSection.ScrollBarImageColor3 = self.Theme.Accent
    self.rightSection.BackgroundTransparency = 1
    self.rightSection.Size = UDim2.new(0.5, -5, 1, -10)
    self.rightSection.Position = UDim2.new(0.5, 0, 0, 5)
    self.rightSection.Parent = self.tabContent
end

-- Add a new tab to the UI
function UI:addTab(icon, name, content)
    -- Create tab button
    local tabButton = Instance.new("TextButton")
    tabButton.Text = name
    tabButton.Size = UDim2.new(0, 60, 0, 30)
    tabButton.BackgroundColor3 = self.Theme.BackgroundSecondary
    tabButton.TextColor3 = self.Theme.TextSecondary
    tabButton.Font = Enum.Font.GothamMedium
    tabButton.TextSize = 14
    tabButton.Parent = self.tabContainer
    
    -- Store tab data
    local tab = {
        button = tabButton,
        content = content or {},
        name = name
    }
    
    table.insert(self.tabs, tab)
    
    -- Set first tab as active if none selected
    if #self.tabs == 1 then
        self:setActiveTab(tab)
    end
    
    -- Connect click event
    tabButton.MouseButton1Click:Connect(function()
        self:setActiveTab(tab)
    end)
    
    return tab
end

-- Set the active tab
function UI:setActiveTab(tab)
    -- Deactivate current tab
    if self.currentTab then
        -- Update button appearance
        self.currentTab.button.BackgroundColor3 = self.Theme.BackgroundSecondary
        self.currentTab.button.TextColor3 = self.Theme.TextSecondary
        
        -- Hide content
        for _, element in pairs(self.currentTab.content) do
            if element and element.Parent then
                element.Visible = false
            end
        }
    end
    
    -- Activate new tab
    if tab then
        -- Update button appearance
        tab.button.BackgroundColor3 = self.Theme.Accent
        tab.button.TextColor3 = Color3.new(1, 1, 1)
        
        -- Show content
        for _, element in pairs(tab.content) do
            if element and element.Parent then
                element.Visible = true
            end
        }
        
        self.currentTab = tab
    end
end

-- Create a new button
function UI:createButton(parent, text, callback)
    local button = Instance.new("TextButton")
    button.Text = text
    button.Size = UDim2.new(1, -10, 0, 30)
    button.Position = UDim2.new(0, 5, 0, 5)
    button.BackgroundColor3 = self.Theme.BackgroundSecondary
    button.TextColor3 = self.Theme.Text
    button.Font = Enum.Font.GothamMedium
    button.TextSize = 14
    button.Parent = parent
    
    -- Add hover effects
    button.MouseEnter:Connect(function()
        button.BackgroundColor3 = self.Theme.Hover
    end)
    
    button.MouseLeave:Connect(function()
        button.BackgroundColor3 = self.Theme.BackgroundSecondary
    end)
    
    button.MouseButton1Click:Connect(function()
        if callback then
            callback()
        end
    end)
    
    return button
end

function UI:createToggle(parent, text, defaultValue, callback)
    local toggle = {}
    local value = defaultValue or false
    
    local container = Instance.new("Frame")
    container.Size = UDim2.new(1, -10, 0, 30)
    container.Position = UDim2.new(0, 5, 0, #parent:GetChildren() * 35 + 5)
    container.BackgroundTransparency = 1
    container.Parent = parent
    
    local label = Instance.new("TextLabel")
    label.Text = text
    label.Size = UDim2.new(0.7, 0, 1, 0)
    label.Position = UDim2.new(0, 0, 0, 0)
    label.TextColor3 = self.Theme.Text
    label.TextXAlignment = Enum.TextXAlignment.Left
    label.BackgroundTransparency = 1
    label.Font = Enum.Font.GothamMedium
    label.TextSize = 13
    label.Parent = container
    
    local toggleFrame = Instance.new("Frame")
    toggleFrame.Size = UDim2.new(0, 50, 0, 24)
    toggleFrame.Position = UDim2.new(1, -50, 0.5, -12)
    toggleFrame.BackgroundColor3 = self.Theme.BackgroundSecondary
    toggleFrame.Parent = container
    
    local corner = Instance.new("UICorner")
    corner.CornerRadius = UDim.new(0, 12)
    corner.Parent = toggleFrame
    
    -- Add gradient to toggle frame
    local gradient = Instance.new("UIGradient")
    gradient.Color = ColorSequence.new({
        ColorSequenceKeypoint.new(0, Color3.fromRGB(50, 50, 55)),
        ColorSequenceKeypoint.new(1, Color3.fromRGB(30, 30, 35))
    })
    gradient.Rotation = 90
    gradient.Parent = toggleFrame
    
    local toggleButton = Instance.new("Frame")
    toggleButton.Size = UDim2.new(0, 20, 0, 20)
    toggleButton.Position = UDim2.new(0, 2, 0.5, -10)
    toggleButton.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
    toggleButton.Parent = toggleFrame
    
    -- Add gradient to toggle button
    local buttonGradient = Instance.new("UIGradient")
    buttonGradient.Color = ColorSequence.new({
        ColorSequenceKeypoint.new(0, Color3.fromRGB(240, 240, 245)),
        ColorSequenceKeypoint.new(1, Color3.fromRGB(220, 220, 225))
    })
    buttonGradient.Rotation = 90
    buttonGradient.Parent = toggleButton
    
    local corner2 = Instance.new("UICorner")
    corner2.CornerRadius = UDim.new(0, 10)
    corner2.Parent = toggleButton
    
    -- Add glow effect
    local glow = Instance.new("ImageLabel")
    glow.Size = UDim2.new(1, 10, 1, 10)
    glow.Position = UDim2.new(0, -5, 0, -5)
    glow.BackgroundTransparency = 1
    glow.Image = "rbxassetid://4996891970"
    glow.ImageColor3 = self.Theme.Accent
    glow.ScaleType = Enum.ScaleType.Slice
    glow.SliceCenter = Rect.new(20, 20, 280, 280)
    glow.Visible = false
    glow.Parent = toggleButton
    
    local function updateToggle(instant)
        if value then
            local tweenInfo = instant and TweenInfo.new(0) or self.Theme.ToggleTweenInfo
            tween(toggleButton, {Position = UDim2.new(1, -22, 0.5, -10)}, tweenInfo)
            tween(toggleFrame, {BackgroundColor3 = self.Theme.Accent}, tweenInfo)
            tween(glow, {ImageTransparency = 0.5}, tweenInfo)
            glow.Visible = true
        else
            local tweenInfo = instant and TweenInfo.new(0) or self.Theme.ToggleTweenInfo
            tween(toggleButton, {Position = UDim2.new(0, 2, 0.5, -10)}, tweenInfo)
            tween(toggleFrame, {BackgroundColor3 = self.Theme.BackgroundSecondary}, tweenInfo)
            tween(glow, {ImageTransparency = 1}, tweenInfo)
            task.delay(0.2, function()
                if not value then glow.Visible = false end
            end)
        end
        if callback then 
            task.spawn(callback, value)
        end
    end
    
    -- Hover effects
    local function onHover()
        tween(toggleFrame, {BackgroundTransparency = 0.8})
    end
    
    local function onUnhover()
        tween(toggleFrame, {BackgroundTransparency = 0})
    end
    
    container.MouseEnter:Connect(onHover)
    container.MouseLeave:Connect(onUnhover)
    
    container.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 then
            value = not value
            updateToggle()
        end
    end)
    
    updateToggle(true) -- Initialize without animation
    
    toggle.getValue = function() return value end
    toggle.setValue = function(newValue, noCallback)
        if value ~= newValue then
            value = newValue
            updateToggle()
            if not noCallback and callback then 
                task.spawn(callback, value)
            end
        end
        return toggle
    end
    
    toggle.toggle = function()
        value = not value
        updateToggle()
        return toggle
    end
    
    return toggle
end

function UI:createSlider(parent, text, min, max, defaultValue, callback, options)
    local slider = {}
    local value = defaultValue or min
    local isDragging = false
    local decimalPlaces = options and options.decimalPlaces or 0
    local showInput = options == nil or options.showInput ~= false
    local step = options and options.step or 1
    
    -- Calculate the number of steps
    local numSteps = (max - min) / step
    
    local container = Instance.new("Frame")
    container.Size = UDim2.new(1, -10, 0, 45)
    container.Position = UDim2.new(0, 5, 0, #parent:GetChildren() * 50 + 5)
    container.BackgroundTransparency = 1
    container.Parent = parent
    
    local topContainer = Instance.new("Frame")
    topContainer.Size = UDim2.new(1, 0, 0, 15)
    topContainer.Position = UDim2.new(0, 0, 0, 0)
    topContainer.BackgroundTransparency = 1
    topContainer.Parent = container
    
    local label = Instance.new("TextLabel")
    label.Text = text
    label.Size = UDim2.new(1, showInput and -45 or 0, 1, 0)
    label.Position = UDim2.new(0, 0, 0, 0)
    label.TextColor3 = self.Theme.Text
    label.TextXAlignment = Enum.TextXAlignment.Left
    label.BackgroundTransparency = 1
    label.Font = Enum.Font.GothamMedium
    label.TextSize = 13
    label.Parent = topContainer
    
    -- Value display (optional)
    local valueLabel
    if showInput then
        local valueContainer = Instance.new("Frame")
        valueContainer.Size = UDim2.new(0, 50, 1, 0)
        valueContainer.Position = UDim2.new(1, -50, 0, 0)
        valueContainer.BackgroundColor3 = self.Theme.BackgroundSecondary
        valueContainer.Parent = topContainer
        
        local corner = Instance.new("UICorner")
        corner.CornerRadius = UDim.new(0, 4)
        corner.Parent = valueContainer
        
        valueLabel = Instance.new("TextBox")
        valueLabel.Text = string.format("%."..decimalPlaces.."f", value)
        valueLabel.Size = UDim2.new(1, 0, 1, 0)
        valueLabel.Position = UDim2.new(0, 0, 0, 0)
        valueLabel.BackgroundTransparency = 1
        valueLabel.TextColor3 = self.Theme.Text
        valueLabel.TextXAlignment = Enum.TextXAlignment.Center
        valueLabel.Font = Enum.Font.GothamMedium
        valueLabel.TextSize = 12
        valueLabel.ClearTextOnFocus = false
        valueLabel.Parent = valueContainer
        
        -- Handle manual input
        valueLabel.FocusLost:Connect(function(enterPressed)
            if enterPressed then
                local newValue = tonumber(valueLabel.Text:match("[-+]?[0-9]*\.?[0-9]+") or "")
                if newValue then
                    slider.setValue(math.clamp(newValue, min, max))
                else
                    valueLabel.Text = string.format("%."..decimalPlaces.."f", value)
                end
            else
                valueLabel.Text = string.format("%."..decimalPlaces.."f", value)
            end
        end)
    else
        valueLabel = Instance.new("TextLabel")
        valueLabel.Text = string.format("%."..decimalPlaces.."f", value)
        valueLabel.Size = UDim2.new(0, 40, 1, 0)
        valueLabel.Position = UDim2.new(1, -40, 0, 0)
        valueLabel.TextColor3 = self.Theme.TextSecondary
        valueLabel.TextXAlignment = Enum.TextXAlignment.Right
        valueLabel.BackgroundTransparency = 1
        valueLabel.Font = Enum.Font.GothamMedium
        valueLabel.TextSize = 12
        valueLabel.Parent = topContainer
    end
    
    local sliderTrack = Instance.new("Frame")
    sliderTrack.Size = UDim2.new(1, 0, 0, 6)
    sliderTrack.Position = UDim2.new(0, 0, 1, -8)
    sliderTrack.BackgroundColor3 = self.Theme.BackgroundSecondary
    sliderTrack.Parent = container
    
    local corner = Instance.new("UICorner")
    corner.CornerRadius = UDim.new(0, 3)
    corner.Parent = sliderTrack
    
    -- Add gradient to track
    local trackGradient = Instance.new("UIGradient")
    trackGradient.Color = ColorSequence.new({
        ColorSequenceKeypoint.new(0, Color3.fromRGB(50, 50, 55)),
        ColorSequenceKeypoint.new(1, Color3.fromRGB(30, 30, 35))
    })
    trackGradient.Rotation = 90
    trackGradient.Parent = sliderTrack
    
    local sliderFill = Instance.new("Frame")
    sliderFill.Size = UDim2.new(0, 0, 1, 0)
    sliderFill.Position = UDim2.new(0, 0, 0, 0)
    sliderFill.BackgroundColor3 = self.Theme.Accent
    sliderFill.ZIndex = 2
    sliderFill.Parent = sliderTrack
    
    -- Add gradient to fill
    local fillGradient = Instance.new("UIGradient")
    fillGradient.Color = ColorSequence.new({
        ColorSequenceKeypoint.new(0, self.Theme.Accent),
        ColorSequenceKeypoint.new(1, Color3.new(
            math.min(self.Theme.Accent.R * 1.2, 1),
            math.min(self.Theme.Accent.G * 1.2, 1),
            math.min(self.Theme.Accent.B * 1.2, 1)
        ))
    })
    fillGradient.Rotation = 90
    fillGradient.Parent = sliderFill
    
    local corner2 = Instance.new("UICorner")
    corner2.CornerRadius = UDim.new(0, 3)
    corner2.Parent = sliderFill
    
    local sliderButton = Instance.new("TextButton")
    sliderButton.Size = UDim2.new(0, 16, 0, 16)
    sliderButton.Position = UDim2.new(0, -8, 0.5, -8)
    sliderButton.BackgroundColor3 = Color3.new(1, 1, 1)
    sliderButton.Text = ""
    sliderButton.AutoButtonColor = false
    sliderButton.ZIndex = 3
    sliderButton.Parent = sliderTrack
    
    -- Add gradient to slider button
    local buttonGradient = Instance.new("UIGradient")
    buttonGradient.Color = ColorSequence.new({
        ColorSequenceKeypoint.new(0, Color3.fromRGB(250, 250, 255)),
        ColorSequenceKeypoint.new(1, Color3.fromRGB(220, 220, 225))
    })
    buttonGradient.Rotation = 90
    buttonGradient.Parent = sliderButton
    
    -- Add glow effect
    local glow = Instance.new("ImageLabel")
    glow.Size = UDim2.new(1, 10, 1, 10)
    glow.Position = UDim2.new(0, -5, 0, -5)
    glow.BackgroundTransparency = 1
    glow.Image = "rbxassetid://4996891970"
    glow.ImageColor3 = self.Theme.Accent
    glow.ScaleType = Enum.ScaleType.Slice
    glow.SliceCenter = Rect.new(20, 20, 280, 280)
    glow.Visible = false
    glow.ZIndex = 2
    glow.Parent = sliderButton
    
    local corner3 = Instance.new("UICorner")
    corner3.CornerRadius = UDim.new(0, 8)
    corner3.Parent = sliderButton
    
    -- Hover effects
    sliderButton.MouseEnter:Connect(function()
        tween(sliderButton, {Size = UDim2.new(0, 18, 0, 18), Position = UDim2.new(0, -9, 0.5, -9)})
        tween(glow, {ImageTransparency = 0.5})
        glow.Visible = true
    end)
    
    sliderButton.MouseLeave:Connect(function()
        if not isDragging then
            tween(sliderButton, {Size = UDim2.new(0, 16, 0, 16), Position = UDim2.new(0, -8, 0.5, -8)})
            tween(glow, {ImageTransparency = 1})
            task.delay(0.2, function()
                if not isDragging then
                    glow.Visible = false
                end
            end)
        end
    end)
    
    local function updateSlider(input)
        if not input then return end
        
        local relativeX = (input.Position.X - sliderTrack.AbsolutePosition.X) / sliderTrack.AbsoluteSize.X
        relativeX = math.clamp(relativeX, 0, 1)
        
        -- Snap to steps if needed
        local steppedValue
        if step > 0 then
            local stepSize = 1 / numSteps
            local stepIndex = math.floor((relativeX * numSteps) + 0.5)
            steppedValue = min + (stepIndex * step)
            relativeX = (steppedValue - min) / (max - min)
        else
            steppedValue = min + ((max - min) * relativeX)
        end
        
        -- Round to specified decimal places
        local multiplier = 10 ^ decimalPlaces
        steppedValue = math.floor((steppedValue * multiplier) + 0.5) / multiplier
        
        -- Update value if changed
        if steppedValue ~= value then
            value = steppedValue
            
            -- Update display
            if valueLabel:IsA("TextBox") then
                valueLabel.Text = string.format("%."..decimalPlaces.."f", value)
            else
                valueLabel.Text = string.format("%."..decimalPlaces.."f", value)
            end
            
            -- Update fill and button position
            local fillSize = UDim2.new(relativeX, 0, 1, 0)
            local buttonPos = UDim2.new(relativeX, -8, 0.5, -8)
            
            sliderFill.Size = fillSize
            sliderButton.Position = buttonPos
            
            -- Callback
            if callback then 
                task.spawn(callback, value)
            end
        end
    end
    
    local function onInputBegan(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 then
            isDragging = true
            updateSlider(input)
            
            -- Connect to handle dragging
            local connection
            connection = game:GetService("UserInputService").InputChanged:Connect(function(input)
                if input.UserInputType == Enum.UserInputType.MouseMovement then
                    updateSlider(input)
                end
            end)
            
            -- Clean up
            local function onInputEnded()
                connection:Disconnect()
                isDragging = false
                
                -- Reset button size if not hovering
                if not sliderButton:IsMouseOver() then
                    tween(sliderButton, {Size = UDim2.new(0, 16, 0, 16), Position = UDim2.new(0, -8, 0.5, -8)})
                    tween(glow, {ImageTransparency = 1})
                    task.delay(0.2, function()
                        if not isDragging then
                            glow.Visible = false
                        end
                    end)
                end
            end
            
            -- Handle input ended
            local inputEndedConn
            inputEndedConn = game:GetService("UserInputService").InputEnded:Connect(function(input)
                if input.UserInputType == Enum.UserInputType.MouseButton1 then
                    onInputEnded()
                    inputEndedConn:Disconnect()
                end
            end)
        end
    end
    
    -- Connect input handlers
    sliderTrack.InputBegan:Connect(onInputBegan)
    sliderButton.InputBegan:Connect(onInputBegan)
    
    slider.getValue = function() 
        return value 
    end
    
    slider.setValue = function(newValue, noCallback)
        newValue = math.clamp(tonumber(newValue) or min, min, max)
        
        -- Round to nearest step if stepping is enabled
        if step > 0 then
            newValue = math.floor((newValue - min) / step + 0.5) * step + min
            newValue = math.clamp(newValue, min, max)
        end
        
        -- Round to specified decimal places
        local multiplier = 10 ^ decimalPlaces
        newValue = math.floor((newValue * multiplier) + 0.5) / multiplier
        
        if newValue ~= value then
            value = newValue
            
            -- Update display
            if valueLabel:IsA("TextBox") then
                valueLabel.Text = string.format("%."..decimalPlaces.."f", value)
            else
                valueLabel.Text = string.format("%."..decimalPlaces.."f", value)
            end
            
            -- Update fill and button position
            local relativeX = (value - min) / (max - min)
            local fillSize = UDim2.new(relativeX, 0, 1, 0)
            local buttonPos = UDim2.new(relativeX, -8, 0.5, -8)
            
            sliderFill.Size = fillSize
            sliderButton.Position = buttonPos
            
            -- Callback
            if not noCallback and callback then 
                task.spawn(callback, value)
            end
        end
        
        return slider
    end
    
    -- Initialize
    slider.setValue(defaultValue or min, true)
    
    return slider
end

function UI:createDropdown(parent, text, options, defaultIndex, callback, multiSelect)
    local dropdown = {}
    local isOpen = false
    local selectedIndices = {}
    local selectedIndex = defaultIndex or 1
    
    -- Initialize selected indices based on multi-select
    if multiSelect then
        if type(defaultIndex) == "table" then
            for _, idx in ipairs(defaultIndex) do
                selectedIndices[idx] = true
            end
        end
    else
        selectedIndices[selectedIndex] = true
    end
    
    local container = Instance.new("Frame")
    container.Size = UDim2.new(1, -10, 0, 30)
    container.Position = UDim2.new(0, 5, 0, #parent:GetChildren() * 35 + 5)
    container.BackgroundTransparency = 1
    container.ClipsDescendants = true
    container.Parent = parent
    
    local label = Instance.new("TextLabel")
    label.Text = text
    label.Size = UDim2.new(0.5, 0, 0, 15)
    label.Position = UDim2.new(0, 0, 0, 0)
    label.TextColor3 = self.Theme.Text
    label.TextXAlignment = Enum.TextXAlignment.Left
    label.BackgroundTransparency = 1
    label.Font = Enum.Font.GothamMedium
    label.TextSize = 13
    label.Parent = container
    
    local dropdownButton = Instance.new("TextButton")
    dropdownButton.Size = UDim2.new(1, 0, 0, 25)
    dropdownButton.Position = UDim2.new(0, 0, 0, 20)
    dropdownButton.BackgroundColor3 = self.Theme.BackgroundSecondary
    dropdownButton.Text = "Select..."
    dropdownButton.TextColor3 = self.Theme.Text
    dropdownButton.Font = Enum.Font.GothamMedium
    dropdownButton.TextSize = 13
    dropdownButton.TextXAlignment = Enum.TextXAlignment.Left
    dropdownButton.TextTruncate = Enum.TextTruncate.AtEnd
    dropdownButton.Parent = container
    
    -- Add gradient to dropdown button
    local buttonGradient = Instance.new("UIGradient")
    buttonGradient.Color = ColorSequence.new({
        ColorSequenceKeypoint.new(0, Color3.fromRGB(50, 50, 55)),
        ColorSequenceKeypoint.new(1, Color3.fromRGB(30, 30, 35))
    })
    buttonGradient.Rotation = 90
    buttonGradient.Parent = dropdownButton
    
    local corner = Instance.new("UICorner")
    corner.CornerRadius = UDim.new(0, 4)
    corner.Parent = dropdownButton
    
    local arrow = Instance.new("ImageLabel")
    arrow.Size = UDim2.new(0, 16, 0, 16)
    arrow.Position = UDim2.new(1, -20, 0.5, -8)
    arrow.BackgroundTransparency = 1
    arrow.Image = "rbxassetid://6031091004"
    arrow.ImageColor3 = self.Theme.TextSecondary
    arrow.Parent = dropdownButton
    
    local dropdownList = Instance.new("ScrollingFrame")
    dropdownList.Size = UDim2.new(1, 0, 0, 0)
    dropdownList.Position = UDim2.new(0, 0, 0, 50)
    dropdownList.BackgroundColor3 = self.Theme.BackgroundSecondary
    dropdownList.ScrollBarThickness = 4
    dropdownList.ScrollBarImageColor3 = self.Theme.Accent
    dropdownList.Visible = false
    dropdownList.BorderSizePixel = 0
    dropdownList.BackgroundTransparency = 0
    dropdownList.CanvasSize = UDim2.new(0, 0, 0, 0)
    dropdownList.Parent = container
    
    local listCorner = Instance.new("UICorner")
    listCorner.CornerRadius = UDim.new(0, 4)
    listCorner.Parent = dropdownList
    
    local listLayout = Instance.new("UIListLayout")
    listLayout.Padding = UDim.new(0, 2)
    listLayout.Parent = dropdownList
    
    local function updateSelectedText()
        if multiSelect then
            local selected = {}
            for i, _ in pairs(selectedIndices) do
                table.insert(selected, options[i])
            end
            dropdownButton.Text = #selected > 0 and table.concat(selected, ", ") or "Select..."
        else
            dropdownButton.Text = options[selectedIndex] or "Select..."
        end
    end
    
    local function updateDropdown()
        -- Clear existing options
        for _, child in ipairs(dropdownList:GetChildren()) do
            if child:IsA("TextButton") then
                child:Destroy()
            end
        end
        
        -- Create new options
        for i, option in ipairs(options) do
            local button = Instance.new("TextButton")
            button.Size = UDim2.new(1, -10, 0, 28)
            button.Position = UDim2.new(0, 5, 0, (i-1) * 30)
            button.BackgroundColor3 = (not multiSelect and i == selectedIndex) and self.Theme.Accent or self.Theme.BackgroundSecondary
            button.Text = option
            button.TextColor3 = (not multiSelect and i == selectedIndex) and Color3.new(1, 1, 1) or self.Theme.Text
            button.Font = Enum.Font.GothamMedium
            button.TextSize = 13
            button.TextXAlignment = Enum.TextXAlignment.Left
            button.TextTruncate = Enum.TextTruncate.AtEnd
            button.AutoButtonColor = not multiSelect
            button.Parent = dropdownList
            
            -- Add gradient to option buttons
            local optionGradient = Instance.new("UIGradient")
            optionGradient.Color = ColorSequence.new({
                ColorSequenceKeypoint.new(0, Color3.fromRGB(50, 50, 55)),
                ColorSequenceKeypoint.new(1, Color3.fromRGB(30, 30, 35))
            })
            optionGradient.Rotation = 90
            optionGradient.Parent = button
            
            local optionCorner = Instance.new("UICorner")
            optionCorner.CornerRadius = UDim.new(0, 4)
            optionCorner.Parent = button
            
            -- Add checkmark for multi-select
            if multiSelect then
                local checkBox = Instance.new("Frame")
                checkBox.Size = UDim2.new(0, 16, 0, 16)
                checkBox.Position = UDim2.new(1, -25, 0.5, -8)
                checkBox.BackgroundColor3 = self.Theme.BackgroundSecondary
                checkBox.BorderSizePixel = 1
                checkBox.BorderColor3 = Color3.fromRGB(100, 100, 100)
                checkBox.Parent = button
                
                local checkCorner = Instance.new("UICorner")
                checkCorner.CornerRadius = UDim.new(0, 3)
                checkCorner.Parent = checkBox
                
                local checkMark = Instance.new("ImageLabel")
                checkMark.Size = UDim2.new(0.8, 0, 0.8, 0)
                checkMark.Position = UDim2.new(0.1, 0, 0.1, 0)
                checkMark.BackgroundTransparency = 1
                checkMark.Image = "rbxassetid://6031302939"
                checkMark.ImageColor3 = Color3.new(1, 1, 1)
                checkMark.Visible = selectedIndices[i] == true
                checkMark.Parent = checkBox
                
                -- Update text padding for checkbox
                button.TextXAlignment = Enum.TextXAlignment.Left
                button.Padding = {Left = UDim.new(0, 10)}
            end
            
            -- Hover effects
            button.MouseEnter:Connect(function()
                if not (not multiSelect and i == selectedIndex) then
                    tween(button, {BackgroundColor3 = self.Theme.Hover})
                end
            end)
            
            button.MouseLeave:Connect(function()
                if not (not multiSelect and i == selectedIndex) then
                    tween(button, {BackgroundColor3 = self.Theme.BackgroundSecondary})
                end
            end)
            
            button.MouseButton1Click:Connect(function()
                if multiSelect then
                    selectedIndices[i] = not selectedIndices[i]
                    local checkMark = button:FindFirstChild("Frame") and button.Frame:FindFirstChild("ImageLabel")
                    if checkMark then
                        checkMark.Visible = selectedIndices[i]
                        tween(button.Frame, {
                            BackgroundColor3 = selectedIndices[i] and self.Theme.Accent or self.Theme.BackgroundSecondary,
                            BorderColor3 = selectedIndices[i] and self.Theme.Accent or Color3.fromRGB(100, 100, 100)
                        })
                    end
                    updateSelectedText()
                else
                    selectedIndex = i
                    dropdownList.Visible = false
                    isOpen = false
                    updateSelectedText()
                    
                    -- Update all buttons
                    for _, child in ipairs(dropdownList:GetChildren()) do
                        if child:IsA("TextButton") then
                            child.BackgroundColor3 = (child == button) and self.Theme.Accent or self.Theme.BackgroundSecondary
                            child.TextColor3 = (child == button) and Color3.new(1, 1, 1) or self.Theme.Text
                        end
                    end
                end
                
                if callback then 
                    if multiSelect then
                        local selected = {}
                        for idx, _ in pairs(selectedIndices) do
                            table.insert(selected, idx)
                        end
                        table.sort(selected)
                        callback(selected)
                    else
                        callback(option, i)
                    end
                end
            end)
        end
        
        -- Update canvas size
        local totalHeight = #options * 30
        dropdownList.CanvasSize = UDim2.new(0, 0, 0, totalHeight)
        dropdownList.Size = UDim2.new(1, 0, 0, math.min(totalHeight, 150))
    end
    
    local function toggleDropdown()
        isOpen = not isOpen
        
        if isOpen then
            dropdownList.Visible = true
            dropdownList.Position = UDim2.new(0, 0, 0, 50)
            dropdownList.Size = UDim2.new(1, 0, 0, 0)
            dropdownList.BackgroundTransparency = 1
            
            tween(dropdownList, {
                Size = UDim2.new(1, 0, 0, math.min(#options * 30, 150)),
                BackgroundTransparency = 0
            }, TweenInfo.new(0.2, Enum.EasingStyle.Quad, Enum.EasingDirection.Out))
            
            tween(arrow, {Rotation = 180})
        else
            tween(dropdownList, {
                Size = UDim2.new(1, 0, 0, 0),
                BackgroundTransparency = 1
            }, TweenInfo.new(0.2, Enum.EasingStyle.Quad, Enum.EasingDirection.Out))
            
            tween(arrow, {Rotation = 0})
            
            task.delay(0.2, function()
                if not isOpen then
                    dropdownList.Visible = false
                end
            end)
        end
    end
    
    dropdownButton.MouseButton1Click:Connect(toggleDropdown)
    
    -- Close dropdown when clicking outside
    local inputBeganConn
    inputBeganConn = game:GetService("UserInputService").InputBegan:Connect(function(input, gameProcessed)
        if isOpen and input.UserInputType == Enum.UserInputType.MouseButton1 then
            local guiObjects = game:GetService("GuiService"):GetGuiObjectsAtPosition(input.Position.X, input.Position.Y)
            local isClickInside = false
            
            for _, obj in ipairs(guiObjects) do
                if obj:IsDescendantOf(container) then
                    isClickInside = true
                    break
                end
            end
            
            if not isClickInside then
                toggleDropdown()
            end
        end
    end)
    
    -- Clean up connection when dropdown is destroyed
    container.Destroying:Connect(function()
        inputBeganConn:Disconnect()
    end)
    
    -- Initialize
    updateDropdown()
    updateSelectedText()
    
    dropdown.getValue = function() 
        if multiSelect then
            local selected = {}
            for i, _ in pairs(selectedIndices) do
                table.insert(selected, i)
            end
            table.sort(selected)
            return selected
        else
            return selectedIndex, options[selectedIndex]
        end
    end
    
    dropdown.setValue = function(value)
        if multiSelect then
            selectedIndices = {}
            if type(value) == "table" then
                for _, idx in ipairs(value) do
                    if idx >= 1 and idx <= #options then
                        selectedIndices[idx] = true
                    end
                end
            end
            updateDropdown()
            updateSelectedText()
            if callback then callback(dropdown.getValue()) end
        else
            if value >= 1 and value <= #options then
                selectedIndex = value
                updateDropdown()
                updateSelectedText()
                if callback then callback(options[value], value) end
            end
        end
        return dropdown
    end
    
    dropdown.toggle = function()
        toggleDropdown()
        return dropdown
    end
    
    dropdown.isOpen = function()
        return isOpen
    end
    
    return dropdown
end

function UI:createKeybind(parent, text, defaultKey, callback)
    local keybind = {}
    local key = defaultKey or Enum.KeyCode.Unknown
    local listening = false
    
    local container = Instance.new("Frame")
    container.Size = UDim2.new(1, -10, 0, 25)
    container.Position = UDim2.new(0, 5, 0, #parent:GetChildren() * 30 + 5)
    container.BackgroundTransparency = 1
    container.Parent = parent
    
    local label = Instance.new("TextLabel")
    label.Text = text
    label.Size = UDim2.new(0.6, 0, 1, 0)
    label.Position = UDim2.new(0, 0, 0, 0)
    label.TextColor3 = self.Theme.Text
    label.TextXAlignment = Enum.TextXAlignment.Left
    label.BackgroundTransparency = 1
    label.Font = Enum.Font.GothamMedium
    label.TextSize = 13
    label.Parent = container
    
    local keyButton = Instance.new("TextButton")
    keyButton.Size = UDim2.new(0.35, 0, 0.8, 0)
    keyButton.Position = UDim2.new(0.65, 0, 0.1, 0)
    keyButton.BackgroundColor3 = self.Theme.BackgroundSecondary
    keyButton.Text = tostring(key):gsub("Enum.KeyCode.", "")
    keyButton.TextColor3 = self.Theme.Text
    keyButton.Font = Enum.Font.GothamMedium
    keyButton.TextSize = 12
    keyButton.Parent = container
    
    local corner = Instance.new("UICorner")
    corner.CornerRadius = UDim.new(0, 4)
    corner.Parent = keyButton
    
    keyButton.MouseButton1Click:Connect(function()
        if not listening then
            listening = true
            keyButton.Text = "..."
            keyButton.BackgroundColor3 = self.Theme.Accent
            
            local connection
            connection = game:GetService("UserInputService").InputBegan:Connect(function(input, gameProcessed)
                if input.UserInputType == Enum.UserInputType.Keyboard then
                    key = input.KeyCode
                    keyButton.Text = tostring(key):gsub("Enum.KeyCode.", "")
                    keyButton.BackgroundColor3 = self.Theme.BackgroundSecondary
                    listening = false
                    connection:Disconnect()
                    if callback then callback(key) end
                end
            end)
        end
    end)
    
    keybind.getKey = function() return key end
    keybind.setKey = function(newKey)
        key = newKey
        keyButton.Text = tostring(key):gsub("Enum.KeyCode.", "")
    end
    
    return keybind
end

function UI:createLabel(parent, text)
    local label = Instance.new("TextLabel")
    label.Text = text
    label.Size = UDim2.new(1, -10, 0, 20)
    label.Position = UDim2.new(0, 5, 0, #parent:GetChildren() * 25 + 5)
    label.TextColor3 = self.Theme.Text
    label.TextXAlignment = Enum.TextXAlignment.Left
    label.BackgroundTransparency = 1
    label.Font = Enum.Font.GothamMedium
    label.TextSize = 13
    label.Parent = parent
    
    return label
end

function UI:createSection(parent, text)
    local section = Instance.new("Frame")
    section.Size = UDim2.new(1, -10, 0, 30)
    section.Position = UDim2.new(0, 5, 0, #parent:GetChildren() * 25 + 5)
    section.BackgroundTransparency = 1
    section.Parent = parent
    
    local label = Instance.new("TextLabel")
    label.Text = text:upper()
    label.Size = UDim2.new(1, 0, 1, 0)
    label.Position = UDim2.new(0, 0, 0, 0)
    label.TextColor3 = self.Theme.Text
    label.TextXAlignment = Enum.TextXAlignment.Left
    label.BackgroundTransparency = 1
    label.Font = Enum.Font.GothamBold
    label.TextSize = 14
    label.Parent = section
    
    local line = Instance.new("Frame")
    line.Size = UDim2.new(1, 0, 0, 1)
    line.Position = UDim2.new(0, 0, 0.5, 0)
    line.BackgroundColor3 = self.Theme.BackgroundSecondary
    line.BorderSizePixel = 0
    line.Parent = section
    
    local line2 = Instance.new("Frame")
    line2.Size = UDim2.new(0, 50, 0, 2)
    line2.Position = UDim2.new(0, 0, 0.5, -1)
    line2.BackgroundColor3 = self.Theme.Accent
    line2.BorderSizePixel = 0
    line2.Parent = section
    
    return section
end

function UI:init()
    self.screenGui.Parent = game.Players.LocalPlayer:WaitForChild("PlayerGui")
    
    -- Auto-resize sections when content changes
    for _, section in ipairs({self.leftSection, self.rightSection}) do
        section.ChildAdded:Connect(function()
            local count = 0
            for _, child in ipairs(section:GetChildren()) do
                if child:IsA("GuiObject") and child ~= section:FindFirstChild("UIListLayout") then
                    count = count + 1
                end
            end
            section.CanvasSize = UDim2.new(0, 0, 0, count * 35 + 10)
        end)
    end
end

function UI:createColorPicker(parent, text, defaultColor, callback)
    local colorPicker = {}
    local color = defaultColor or Color3.fromRGB(255, 255, 255)
    local isOpen = false
    
    local container = Instance.new("Frame")
    container.Size = UDim2.new(1, -10, 0, 25)
    container.Position = UDim2.new(0, 5, 0, #parent:GetChildren() * 30 + 5)
    container.BackgroundTransparency = 1
    container.Parent = parent
    
    local label = Instance.new("TextLabel")
    label.Text = text
    label.Size = UDim2.new(0.7, 0, 1, 0)
    label.Position = UDim2.new(0, 0, 0, 0)
    label.TextColor3 = self.Theme.Text
    label.TextXAlignment = Enum.TextXAlignment.Left
    label.BackgroundTransparency = 1
    label.Font = Enum.Font.GothamMedium
    label.TextSize = 13
    label.Parent = container
    
    local preview = Instance.new("TextButton")
    preview.Size = UDim2.new(0.25, 0, 0.8, 0)
    preview.Position = UDim2.new(0.75, 0, 0.1, 0)
    preview.BackgroundColor3 = color
    preview.Text = ""
    preview.Parent = container
    
    local corner = Instance.new("UICorner")
    corner.CornerRadius = UDim.new(0, 4)
    corner.Parent = preview
    
    local pickerFrame = Instance.new("Frame")
    pickerFrame.Size = UDim2.new(1, -20, 0, 150)
    pickerFrame.Position = UDim2.new(0, 10, 1, 5)
    pickerFrame.BackgroundColor3 = self.Theme.BackgroundSecondary
    pickerFrame.Visible = false
    pickerFrame.Parent = container
    
    local colorMap = Instance.new("ImageLabel")
    colorMap.Size = UDim2.new(0.7, -10, 0.7, 0)
    colorMap.Position = UDim2.new(0, 5, 0, 5)
    colorMap.Image = "rbxassetid://2615689005"
    colorMap.Parent = pickerFrame
    
    local colorCursor = Instance.new("Frame")
    colorCursor.Size = UDim2.new(0, 6, 0, 6)
    colorCursor.BackgroundColor3 = Color3.new(1, 1, 1)
    colorCursor.BorderColor3 = Color3.new(0, 0, 0)
    colorCursor.BorderSizePixel = 1
    colorCursor.Parent = colorMap
    
    local hueSlider = Instance.new("Frame")
    hueSlider.Size = UDim2.new(0, 20, 0.7, 0)
    hueSlider.Position = UDim2.new(0.75, 5, 0, 5)
    hueSlider.BackgroundColor3 = Color3.new(1, 1, 1)
    hueSlider.Parent = pickerFrame
    
    local hueGradient = Instance.new("UIGradient")
    hueGradient.Color = ColorSequence.new{
        ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 0, 0)),
        ColorSequenceKeypoint.new(0.16, Color3.fromRGB(255, 0, 255)),
        ColorSequenceKeypoint.new(0.33, Color3.fromRGB(0, 0, 255)),
        ColorSequenceKeypoint.new(0.5, Color3.fromRGB(0, 255, 255)),
        ColorSequenceKeypoint.new(0.66, Color3.fromRGB(0, 255, 0)),
        ColorSequenceKeypoint.new(0.83, Color3.fromRGB(255, 255, 0)),
        ColorSequenceKeypoint.new(1, Color3.fromRGB(255, 0, 0))
    }
    hueGradient.Parent = hueSlider
    
    local hueCursor = Instance.new("Frame")
    hueCursor.Size = UDim2.new(1, 0, 0, 2)
    hueCursor.BackgroundColor3 = Color3.new(1, 1, 1)
    hueCursor.BorderColor3 = Color3.new(0, 0, 0)
    hueCursor.BorderSizePixel = 1
    hueCursor.Parent = hueSlider
    
    local rgbInputs = Instance.new("Frame")
    rgbInputs.Size = UDim2.new(1, -10, 0, 30)
    rgbInputs.Position = UDim2.new(0, 5, 0.75, 5)
    rgbInputs.BackgroundTransparency = 1
    rgbInputs.Parent = pickerFrame
    
    local function createColorInput(y, name, max)
        local container = Instance.new("Frame")
        container.Size = UDim2.new(1, 0, 0, 20)
        container.Position = UDim2.new(0, 0, 0, y * 30)
        container.BackgroundTransparency = 1
        container.Parent = rgbInputs
        
        local label = Instance.new("TextLabel")
        label.Text = name
        label.Size = UDim2.new(0.2, 0, 1, 0)
        label.Position = UDim2.new(0, 0, 0, 0)
        label.TextColor3 = self.Theme.Text
        label.TextXAlignment = Enum.TextXAlignment.Left
        label.BackgroundTransparency = 1
        label.Font = Enum.Font.GothamMedium
        label.TextSize = 12
        label.Parent = container
        
        local textBox = Instance.new("TextBox")
        textBox.Size = UDim2.new(0.3, 0, 1, 0)
        textBox.Position = UDim2.new(0.8, 0, 0, 0)
        textBox.BackgroundColor3 = self.Theme.BackgroundSecondary
        textBox.TextColor3 = self.Theme.Text
        textBox.Text = "0"
        textBox.Font = Enum.Font.GothamMedium
        textBox.TextSize = 12
        textBox.Parent = container
        
        local slider = Instance.new("Frame")
        slider.Size = UDim2.new(0.45, 0, 0, 4)
        slider.Position = UDim2.new(0.25, 0, 0.5, -2)
        slider.BackgroundColor3 = self.Theme.BackgroundSecondary
        slider.Parent = container
        
        local fill = Instance.new("Frame")
        fill.Size = UDim2.new(0, 0, 1, 0)
        fill.Position = UDim2.new(0, 0, 0, 0)
        fill.BackgroundColor3 = Color3.new(1, 1, 1)
        fill.Parent = slider
        
        return {container = container, label = label, textBox = textBox, slider = slider, fill = fill, max = max}
    end
    
    local rInput = createColorInput(0, "R", 255)
    local gInput = createColorInput(1, "G", 255)
    local bInput = createColorInput(2, "B", 255)
    
    local function updateColor()
        preview.BackgroundColor3 = color
        if callback then callback(color) end
    end
    
    preview.MouseButton1Click:Connect(function()
        isOpen = not isOpen
        pickerFrame.Visible = isOpen
    end)
    
    return colorPicker
end

function UI:createTextBox(parent, text, placeholder, callback)
    local container = Instance.new("Frame")
    container.Size = UDim2.new(1, -10, 0, 30)
    container.Position = UDim2.new(0, 5, 0, #parent:GetChildren() * 35 + 5)
    container.BackgroundTransparency = 1
    container.Parent = parent
    
    local label = Instance.new("TextLabel")
    label.Text = text
    label.Size = UDim2.new(0.4, 0, 1, 0)
    label.Position = UDim2.new(0, 0, 0, 0)
    label.TextColor3 = self.Theme.Text
    label.TextXAlignment = Enum.TextXAlignment.Left
    label.BackgroundTransparency = 1
    label.Font = Enum.Font.GothamMedium
    label.TextSize = 13
    label.Parent = container
    
    local textBox = Instance.new("TextBox")
    textBox.Size = UDim2.new(0.55, 0, 0.8, 0)
    textBox.Position = UDim2.new(0.45, 0, 0.1, 0)
    textBox.BackgroundColor3 = self.Theme.BackgroundSecondary
    textBox.TextColor3 = self.Theme.Text
    textBox.PlaceholderText = placeholder or ""
    textBox.PlaceholderColor3 = self.Theme.TextSecondary
    textBox.Font = Enum.Font.GothamMedium
    textBox.TextSize = 13
    textBox.Parent = container
    
    local corner = Instance.new("UICorner")
    corner.CornerRadius = UDim.new(0, 4)
    corner.Parent = textBox
    
    textBox.Focused:Connect(function()
        textBox.BackgroundColor3 = self.Theme.Hover
    end)
    
    textBox.FocusLost:Connect(function()
        textBox.BackgroundColor3 = self.Theme.BackgroundSecondary
        if callback then callback(textBox.Text) end
    end)
    
    return textBox
end

function UI:createButtonList(parent, buttons)
    local container = Instance.new("Frame")
    container.Size = UDim2.new(1, -10, 0, #buttons * 30 + 10)
    container.Position = UDim2.new(0, 5, 0, #parent:GetChildren() * 35 + 5)
    container.BackgroundTransparency = 1
    container.Parent = parent
    
    for i, buttonData in ipairs(buttons) do
        local button = Instance.new("TextButton")
        button.Size = UDim2.new(1, 0, 0, 25)
        button.Position = UDim2.new(0, 0, 0, (i-1) * 30 + 5)
        button.BackgroundColor3 = self.Theme.BackgroundSecondary
        button.Text = buttonData.text
        button.TextColor3 = self.Theme.Text
        button.Font = Enum.Font.GothamMedium
        button.TextSize = 13
        button.Parent = container
        
        local corner = Instance.new("UICorner")
        corner.CornerRadius = UDim.new(0, 4)
        corner.Parent = button
        
        button.MouseButton1Click:Connect(function()
            if buttonData.callback then buttonData.callback() end
        end)
    end
    
    return container
end

function UI:createDivider(parent, height)
    local divider = Instance.new("Frame")
    divider.Size = UDim2.new(1, -10, 0, height or 1)
    divider.Position = UDim2.new(0, 5, 0, #parent:GetChildren() * 30 + 5)
    divider.BackgroundColor3 = self.Theme.BackgroundSecondary
    divider.BorderSizePixel = 0
    divider.Parent = parent
    
    return divider
end

function UI:createLabeledValue(parent, labelText, valueText)
    local container = Instance.new("Frame")
    container.Size = UDim2.new(1, -10, 0, 25)
    container.Position = UDim2.new(0, 5, 0, #parent:GetChildren() * 30 + 5)
    container.BackgroundTransparency = 1
    container.Parent = parent
    
    local label = Instance.new("TextLabel")
    label.Text = labelText
    label.Size = UDim2.new(0.5, 0, 1, 0)
    label.Position = UDim2.new(0, 0, 0, 0)
    label.TextColor3 = self.Theme.Text
    label.TextXAlignment = Enum.TextXAlignment.Left
    label.BackgroundTransparency = 1
    label.Font = Enum.Font.GothamMedium
    label.TextSize = 13
    label.Parent = container
    
    local value = Instance.new("TextLabel")
    value.Text = tostring(valueText)
    value.Size = UDim2.new(0.5, 0, 1, 0)
    value.Position = UDim2.new(0.5, 0, 0, 0)
    value.TextColor3 = self.Theme.TextSecondary
    value.TextXAlignment = Enum.TextXAlignment.Right
    value.BackgroundTransparency = 1
    value.Font = Enum.Font.GothamMedium
    value.TextSize = 13
    value.Parent = container
    
    return {
        setValue = function(newValue)
            value.Text = tostring(newValue)
        end,
        getValue = function()
            return value.Text
        end
    }
end

function UI:createNotification(title, message, options)
    options = options or {}
    local duration = options.duration or 5
    local notificationType = options.type or "info" -- "success", "error", "warning", "info"
    local callback = options.callback
    
    -- Determine colors based on notification type
    local accentColor = self.Theme.Accent
    local icon = ""
    
    if notificationType == "success" then
        accentColor = self.Theme.Success
        icon = "✓"
    elseif notificationType == "error" then
        accentColor = self.Theme.Error
        icon = "✕"
    elseif notificationType == "warning" then
        accentColor = self.Theme.Warning
        icon = "!"
    else -- info
        accentColor = self.Theme.Info
        icon = "i"
    end
    
    -- Create notification container
    local notification = Instance.new("Frame")
    notification.Size = UDim2.new(0, 300, 0, 0)
    notification.Position = UDim2.new(1, 10, 1, -10)
    notification.BackgroundColor3 = self.Theme.Background
    notification.BorderSizePixel = 0
    notification.ClipsDescendants = true
    notification.Parent = self.screenGui
    
    -- Add shadow
    local shadow = Instance.new("ImageLabel")
    shadow.Name = "Shadow"
    shadow.Size = UDim2.new(1, 14, 1, 14)
    shadow.Position = UDim2.new(0, -7, 0, -7)
    shadow.BackgroundTransparency = 1
    shadow.Image = "rbxassetid://1316045217"
    shadow.ImageColor3 = Color3.new(0, 0, 0)
    shadow.ImageTransparency = 0.5
    shadow.ScaleType = Enum.ScaleType.Slice
    shadow.SliceCenter = Rect.new(10, 10, 118, 118)
    shadow.ZIndex = 0
    shadow.Parent = notification
    
    local corner = Instance.new("UICorner")
    corner.CornerRadius = UDim.new(0, 8)
    corner.Parent = notification
    
    -- Add accent bar
    local accentBar = Instance.new("Frame")
    accentBar.Name = "AccentBar"
    accentBar.Size = UDim2.new(0, 4, 1, 0)
    accentBar.Position = UDim2.new(0, 0, 0, 0)
    accentBar.BackgroundColor3 = accentColor
    accentBar.BorderSizePixel = 0
    accentBar.ZIndex = 2
    accentBar.Parent = notification
    
    -- Add gradient to accent bar
    local accentGradient = Instance.new("UIGradient")
    accentGradient.Color = ColorSequence.new({
        ColorSequenceKeypoint.new(0, Color3.new(
            math.min(accentColor.R * 1.3, 1),
            math.min(accentColor.G * 1.3, 1),
            math.min(accentColor.B * 1.3, 1)
        )),
        ColorSequenceKeypoint.new(1, accentColor)
    })
    accentGradient.Rotation = 90
    accentGradient.Parent = accentBar
    
    -- Add icon
    local iconLabel = Instance.new("TextLabel")
    iconLabel.Name = "Icon"
    iconLabel.Size = UDim2.new(0, 30, 0, 30)
    iconLabel.Position = UDim2.new(0, 15, 0, 15)
    iconLabel.BackgroundTransparency = 1
    iconLabel.Text = icon
    iconLabel.TextColor3 = accentColor
    iconLabel.Font = Enum.Font.GothamBold
    iconLabel.TextSize = 18
    iconLabel.TextXAlignment = Enum.TextXAlignment.Center
    iconLabel.TextYAlignment = Enum.TextYAlignment.Center
    iconLabel.Parent = notification
    
    -- Add close button
    local closeButton = Instance.new("TextButton")
    closeButton.Name = "CloseButton"
    closeButton.Size = UDim2.new(0, 24, 0, 24)
    closeButton.Position = UDim2.new(1, -30, 0, 8)
    closeButton.BackgroundTransparency = 1
    closeButton.Text = "✕"
    closeButton.TextColor3 = self.Theme.TextSecondary
    closeButton.Font = Enum.Font.GothamMedium
    closeButton.TextSize = 16
    closeButton.ZIndex = 2
    closeButton.Parent = notification
    
    -- Add title
    local titleLabel = Instance.new("TextLabel")
    titleLabel.Name = "Title"
    titleLabel.Size = UDim2.new(1, -80, 0, 20)
    titleLabel.Position = UDim2.new(0, 55, 0, 15)
    titleLabel.BackgroundTransparency = 1
    titleLabel.Text = title
    titleLabel.TextColor3 = self.Theme.Text
    titleLabel.TextXAlignment = Enum.TextXAlignment.Left
    titleLabel.Font = Enum.Font.GothamBold
    titleLabel.TextSize = 14
    titleLabel.TextTruncate = Enum.TextTruncate.AtEnd
    titleLabel.Parent = notification
    
    -- Add message
    local messageLabel = Instance.new("TextLabel")
    messageLabel.Name = "Message"
    messageLabel.Size = UDim2.new(1, -55, 1, -45)
    messageLabel.Position = UDim2.new(0, 55, 0, 40)
    messageLabel.BackgroundTransparency = 1
    messageLabel.Text = message
    messageLabel.TextColor3 = self.Theme.TextSecondary
    messageLabel.TextXAlignment = Enum.TextXAlignment.Left
    messageLabel.TextYAlignment = Enum.TextYAlignment.Top
    messageLabel.TextWrapped = true
    messageLabel.Font = Enum.Font.GothamMedium
    messageLabel.TextSize = 13
    messageLabel.TextTruncate = Enum.TextTruncate.AtEnd
    messageLabel.Parent = notification
    
    -- Add progress bar
    local progressBar = Instance.new("Frame")
    progressBar.Name = "ProgressBar"
    progressBar.Size = UDim2.new(0, 0, 0, 2)
    progressBar.Position = UDim2.new(0, 0, 1, -2)
    progressBar.BackgroundColor3 = accentColor
    progressBar.BorderSizePixel = 0
    progressBar.ZIndex = 2
    progressBar.Parent = notification
    
    -- Add gradient to progress bar
    local progressGradient = Instance.new("UIGradient")
    progressGradient.Color = ColorSequence.new({
        ColorSequenceKeypoint.new(0, accentColor),
        ColorSequenceKeypoint.new(1, Color3.new(
            math.min(accentColor.R * 1.3, 1),
            math.min(accentColor.G * 1.3, 1),
            math.min(accentColor.B * 1.3, 1)
        ))
    })
    progressGradient.Rotation = 0
    progressGradient.Parent = progressBar
    
    -- Calculate required height
    local textHeight = 0
    local textBounds = game:GetService("TextService"):GetTextSize(
        message,
        13,
        Enum.Font.GothamMedium,
        Vector2.new(230, math.huge)
    )
    
    textHeight = math.min(textBounds.Y, 200) -- Cap at 200px height
    local totalHeight = math.max(80, textHeight + 60)
    
    -- Animate in
    notification.Size = UDim2.new(0, 300, 0, 0)
    notification.Position = UDim2.new(1, 10, 1, -10)
    
    local tweenInfo = TweenInfo.new(0.3, Enum.EasingStyle.Back, Enum.EasingDirection.Out)
    local tween = TweenService:Create(notification, tweenInfo, {
        Size = UDim2.new(0, 300, 0, totalHeight),
        Position = UDim2.new(1, 10, 1, -totalHeight - 10)
    })
    tween:Play()
    
    -- Set up close function
    local function remove()
        local tweenInfo = TweenInfo.new(0.2, Enum.EasingStyle.Quad, Enum.EasingDirection.In)
        local tween = TweenService:Create(notification, tweenInfo, {
            Size = UDim2.new(0, 300, 0, 0),
            Position = UDim2.new(1, 10, 1, -10),
            BackgroundTransparency = 1
        })
        
        tween.Completed:Connect(function()
            notification:Destroy()
        end)
        
        tween:Play()
        
        if callback then
            task.spawn(callback)
        end
    end
    
    -- Set up close button
    closeButton.MouseButton1Click:Connect(remove)
    
    -- Set up auto-close if duration is set
    local closeConnection
    if duration > 0 then
        local startTime = tick()
        local progressTween = TweenService:Create(progressBar, TweenInfo.new(duration, Enum.EasingStyle.Linear), {
            Size = UDim2.new(1, 0, 0, 2)
        })
        
        closeConnection = game:GetService("RunService").Heartbeat:Connect(function()
            if not notification.Parent then
                closeConnection:Disconnect()
                return
            end
            
            local elapsed = tick() - startTime
            if elapsed >= duration then
                closeConnection:Disconnect()
                remove()
            end
        end)
        
        progressTween:Play()
    end
    
    -- Hover to pause auto-close
    local isHovered = false
    local hoverStart = 0
    local remainingDuration = duration
    
    notification.MouseEnter:Connect(function()
        if duration <= 0 then return end
        
        isHovered = true
        hoverStart = tick()
        
        -- Pause progress bar
        for _, tween in ipairs(progressBar:GetTweens()) do
            tween:Pause()
        end
        
        -- Fade out progress bar
        tween(progressBar, {BackgroundTransparency = 0.7}, TweenInfo.new(0.2))
    end)
    
    notification.MouseLeave:Connect(function()
        if duration <= 0 then return end
        
        isHovered = false
        local hoverTime = tick() - hoverStart
        remainingDuration = math.max(0, remainingDuration - hoverTime)
        
        -- Resume progress bar if there's time left
        if remainingDuration > 0 then
            tween(progressBar, {BackgroundTransparency = 0}, TweenInfo.new(0.2))
            
            local progressTween = TweenService:Create(progressBar, TweenInfo.new(remainingDuration, Enum.EasingStyle.Linear), {
                Size = UDim2.new(1, 0, 0, 2)
            })
            
            progressTween:Play()
        else
            remove()
        end
    end)
    
    -- Return notification object with methods
    local notificationObj = {
        close = remove,
        update = function(newTitle, newMessage, newType, newDuration)
            if newTitle then
                titleLabel.Text = newTitle
            end
            
            if newMessage then
                messageLabel.Text = newMessage
                
                -- Recalculate height
                local textBounds = game:GetService("TextService"):GetTextSize(
                    newMessage,
                    13,
                    Enum.Font.GothamMedium,
                    Vector2.new(230, math.huge)
                )
                
                local newTextHeight = math.min(textBounds.Y, 200)
                local newTotalHeight = math.max(80, newTextHeight + 60)
                
                notification.Size = UDim2.new(0, 300, 0, newTotalHeight)
                notification.Position = UDim2.new(1, 10, 1, -newTotalHeight - 10)
            end
            
            if newType then
                -- Update type and colors if needed
                -- (Implementation similar to the start of this function)
            end
            
            if newDuration then
                -- Reset auto-close timer
                if closeConnection then
                    closeConnection:Disconnect()
                end
                
                duration = newDuration
                remainingDuration = duration
                
                if duration > 0 then
                    -- Restart progress bar
                    progressBar.Size = UDim2.new(0, 0, 0, 2)
                    
                    local startTime = tick()
                    local progressTween = TweenService:Create(progressBar, TweenInfo.new(duration, Enum.EasingStyle.Linear), {
                        Size = UDim2.new(1, 0, 0, 2)
                    })
                    
                    closeConnection = game:GetService("RunService").Heartbeat:Connect(function()
                        if not notification.Parent then
                            closeConnection:Disconnect()
                            return
                        end
                        
                        local elapsed = tick() - startTime
                        if elapsed >= duration then
                            closeConnection:Disconnect()
                            remove()
                        end
                    end)
                    
                    progressTween:Play()
                end
            end
            
            return notificationObj
        end
    }
    
    return notificationObj
end

function UI:createTabSystem(parent)
    local tabSystem = {}
    local tabs = {}
    local currentTab = nil
    
    local container = Instance.new("Frame")
    container.Size = UDim2.new(1, 0, 1, 0)
    container.BackgroundTransparency = 1
    container.Parent = parent
    
    local tabList = Instance.new("Frame")
    tabList.Size = UDim2.new(1, 0, 0, 35)
    tabList.BackgroundTransparency = 1
    tabList.Parent = container
    
    local tabContent = Instance.new("Frame")
    tabContent.Size = UDim2.new(1, 0, 1, -40)
    tabContent.Position = UDim2.new(0, 0, 0, 40)
    tabContent.BackgroundTransparency = 1
    tabContent.Parent = container
    
    local tabListLayout = Instance.new("UIListLayout")
    tabListLayout.FillDirection = Enum.FillDirection.Horizontal
    tabListLayout.SortOrder = Enum.SortOrder.LayoutOrder
    tabListLayout.Padding = UDim.new(0, 5)
    tabListLayout.Parent = tabList
    
    function tabSystem:addTab(name, icon)
        local tab = {}
        local tabButton = Instance.new("TextButton")
        tabButton.Size = UDim2.new(0, 120, 1, 0)
        tabButton.BackgroundColor3 = self.Theme.BackgroundSecondary
        tabButton.Text = name
        tabButton.TextColor3 = self.Theme.TextSecondary
        tabButton.Font = Enum.Font.GothamMedium
        tabButton.TextSize = 13
        tabButton.Parent = tabList
        
        local content = Instance.new("Frame")
        content.Size = UDim2.new(1, 0, 1, 0)
        content.BackgroundTransparency = 1
        content.Visible = false
        content.Parent = tabContent
        
        if icon then
            local iconLabel = Instance.new("TextLabel")
            iconLabel.Size = UDim2.new(0, 20, 0, 20)
            iconLabel.Position = UDim2.new(0, 5, 0.5, -10)
            iconLabel.BackgroundTransparency = 1
            iconLabel.Text = icon
            iconLabel.TextColor3 = self.Theme.TextSecondary
            iconLabel.TextSize = 16
            iconLabel.Parent = tabButton
            
            tabButton.TextXAlignment = Enum.TextXAlignment.Left
            tabButton.Padding = {Left = UDim.new(0, 30)}
        end
        
        local corner = Instance.new("UICorner")
        corner.CornerRadius = UDim.new(0, 4)
        corner.Parent = tabButton
        
        tabButton.MouseButton1Click:Connect(function()
            tabSystem:selectTab(tab)
        end)
        
        tab.button = tabButton
        tab.content = content
        tab.name = name
        
        table.insert(tabs, tab)
        
        if #tabs == 1 then
            tabSystem:selectTab(tab)
        end
        
        return tab.content
    end
    
    function tabSystem:selectTab(tab)
        if currentTab == tab then return end
        
        if currentTab then
            currentTab.content.Visible = false
            tween(currentTab.button, {BackgroundColor3 = self.Theme.BackgroundSecondary, TextColor3 = self.Theme.TextSecondary})
        end
        
        currentTab = tab
        tab.content.Visible = true
        tween(tab.button, {BackgroundColor3 = self.Theme.Accent, TextColor3 = Color3.new(1, 1, 1)})
    end
    
    return tabSystem
end

function UI:createTooltip(parent, text)
    local tooltip = {}
    local isVisible = false
    
    local frame = Instance.new("Frame")
    frame.Size = UDim2.new(0, 0, 0, 0)
    frame.BackgroundColor3 = self.Theme.Tooltip.Background
    frame.BorderSizePixel = 0
    frame.ZIndex = 100
    frame.Visible = false
    frame.Parent = parent
    
    local corner = Instance.new("UICorner")
    corner.CornerRadius = UDim.new(0, 4)
    corner.Parent = frame
    
    local label = Instance.new("TextLabel")
    label.Size = UDim2.new(1, -10, 1, -10)
    label.Position = UDim2.new(0, 5, 0, 5)
    label.BackgroundTransparency = 1
    label.Text = text
    label.TextColor3 = self.Theme.Tooltip.Text
    label.TextSize = 12
    label.Font = Enum.Font.Gotham
    label.TextXAlignment = Enum.TextXAlignment.Left
    label.TextYAlignment = Enum.TextYAlignment.Top
    label.TextWrapped = true
    label.Parent = frame
    
    local function updateSize()
        local textSize = TextService:GetTextSize(
            text,
            12,
            label.Font,
            Vector2.new(200, math.huge)
        )
        
        frame.Size = UDim2.new(0, textSize.X + 20, 0, textSize.Y + 10)
    end
    
    updateSize()
    
    function tooltip:setText(newText)
        text = newText
        label.Text = newText
        updateSize()
    end
    
    function tooltip:show(position)
        frame.Position = position or UDim2.new(0, 0, 0, 0)
        frame.Visible = true
        isVisible = true
    end
    
    function tooltip:hide()
        frame.Visible = false
        isVisible = false
    end
    
    function tooltip:isVisible()
        return isVisible
    end
    
    return tooltip
end

function UI:createContextMenu(options)
    local contextMenu = {}
    local isOpen = false
    
    local frame = Instance.new("Frame")
    frame.Size = UDim2.new(0, 150, 0, 0)
    frame.BackgroundColor3 = self.Theme.BackgroundSecondary
    frame.BorderSizePixel = 0
    frame.Visible = false
    frame.ZIndex = 100
    frame.Parent = self.screenGui
    
    local corner = Instance.new("UICorner")
    corner.CornerRadius = UDim.new(0, 4)
    corner.Parent = frame
    
    local listLayout = Instance.new("UIListLayout")
    listLayout.Parent = frame
    
    local padding = Instance.new("UIPadding")
    padding.PaddingTop = UDim.new(0, 5)
    padding.PaddingBottom = UDim.new(0, 5)
    padding.Parent = frame
    
    local function createOption(option)
        local button = Instance.new("TextButton")
        button.Size = UDim2.new(1, 0, 0, 30)
        button.BackgroundTransparency = 1
        button.Text = option.text
        button.TextColor3 = option.disabled and self.Theme.TextTertiary or self.Theme.Text
        button.TextSize = 13
        button.Font = Enum.Font.Gotham
        button.TextXAlignment = Enum.TextXAlignment.Left
        button.Padding = {Left = UDim.new(0, 15)}
        button.ZIndex = 101
        button.Parent = frame
        
        if option.icon then
            local icon = Instance.new("TextLabel")
            icon.Size = UDim2.new(0, 20, 0, 20)
            icon.Position = UDim2.new(1, -25, 0.5, -10)
            icon.BackgroundTransparency = 1
            icon.Text = option.icon
            icon.TextColor3 = option.disabled and self.Theme.TextTertiary or self.Theme.Text
            icon.TextSize = 14
            icon.Font = Enum.Font.Gotham
            icon.ZIndex = 101
            icon.Parent = button
        end
        
        if not option.disabled then
            button.MouseButton1Click:Connect(function()
                if option.callback then
                    option.callback()
                end
                contextMenu:close()
            end)
            
            button.MouseEnter:Connect(function()
                button.BackgroundColor3 = self.Theme.Hover
            end)
            
            button.MouseLeave:Connect(function()
                button.BackgroundTransparency = 1
            end)
        end
        
        return button
    end
    
    for _, option in ipairs(options) do
        if option == "-" then
            local divider = Instance.new("Frame")
            divider.Size = UDim2.new(1, -10, 0, 1)
            divider.Position = UDim2.new(0, 5, 0, 0)
            divider.BackgroundColor3 = self.Theme.Border
            divider.BorderSizePixel = 0
            divider.ZIndex = 101
            divider.Parent = frame
        else
            createOption(option)
        end
    end
    
    function contextMenu:show(position)
        frame.Position = position or UDim2.new(0, 0, 0, 0)
        frame.Size = UDim2.new(0, 150, 0, #options * 30 + 10)
        frame.Visible = true
        isOpen = true
        
        local connection
        connection = UserInputService.InputBegan:Connect(function(input)
            if input.UserInputType == Enum.UserInputType.MouseButton1 or 
               input.UserInputType == Enum.UserInputType.MouseButton2 or
               input.UserInputType == Enum.UserInputType.Touch then
                
                local mousePos = UserInputService:GetMouseLocation()
                local framePos = frame.AbsolutePosition
                local frameSize = frame.AbsoluteSize
                
                if mousePos.X < framePos.X or 
                   mousePos.X > framePos.X + frameSize.X or 
                   mousePos.Y < framePos.Y or 
                   mousePos.Y > framePos.Y + frameSize.Y then
                    
                    self:close()
                    connection:Disconnect()
                end
            end
        end)
    end
    
    function contextMenu:close()
        frame.Visible = false
        isOpen = false
    end
    
    function contextMenu:isOpen()
        return isOpen
    end
    
    return contextMenu
end

function UI:createModal(title, content, buttons)
    local modal = {}
    local isOpen = false
    
    local overlay = Instance.new("Frame")
    overlay.Size = UDim2.new(1, 0, 1, 0)
    overlay.BackgroundColor3 = Color3.new(0, 0, 0)
    overlay.BackgroundTransparency = 0.5
    overlay.Visible = false
    overlay.ZIndex = 90
    overlay.Parent = self.screenGui
    
    local frame = Instance.new("Frame")
    frame.Size = UDim2.new(0, 400, 0, 200)
    frame.Position = UDim2.new(0.5, -200, 0.5, -100)
    frame.BackgroundColor3 = self.Theme.Modal.Background
    frame.BorderSizePixel = 0
    frame.ZIndex = 91
    frame.Visible = false
    frame.Parent = overlay
    
    local corner = Instance.new("UICorner")
    corner.CornerRadius = UDim.new(0, 8)
    corner.Parent = frame
    
    local titleBar = Instance.new("Frame")
    titleBar.Size = UDim2.new(1, 0, 0, 40)
    titleBar.BackgroundTransparency = 1
    titleBar.ZIndex = 92
    titleBar.Parent = frame
    
    local titleLabel = Instance.new("TextLabel")
    titleLabel.Size = UDim2.new(1, -20, 1, 0)
    titleLabel.Position = UDim2.new(0, 20, 0, 0)
    titleLabel.BackgroundTransparency = 1
    titleLabel.Text = title
    titleLabel.TextColor3 = self.Theme.Text
    titleLabel.TextSize = 16
    titleLabel.Font = Enum.Font.GothamSemiBold
    titleLabel.TextXAlignment = Enum.TextXAlignment.Left
    titleLabel.ZIndex = 92
    titleLabel.Parent = titleBar
    
    local closeButton = Instance.new("TextButton")
    closeButton.Size = UDim2.new(0, 30, 0, 30)
    closeButton.Position = UDim2.new(1, -35, 0.5, -15)
    closeButton.BackgroundTransparency = 1
    closeButton.Text = "✕"
    closeButton.TextColor3 = self.Theme.TextSecondary
    closeButton.TextSize = 18
    closeButton.Font = Enum.Font.Gotham
    closeButton.ZIndex = 92
    closeButton.Parent = titleBar
    
    local contentFrame = Instance.new("Frame")
    contentFrame.Size = UDim2.new(1, -40, 1, -100)
    contentFrame.Position = UDim2.new(0, 20, 0, 50)
    contentFrame.BackgroundTransparency = 1
    contentFrame.ZIndex = 92
    contentFrame.Parent = frame
    
    local buttonContainer = Instance.new("Frame")
    buttonContainer.Size = UDim2.new(1, -40, 0, 40)
    buttonContainer.Position = UDim2.new(0, 20, 1, -50)
    buttonContainer.BackgroundTransparency = 1
    buttonContainer.ZIndex = 92
    buttonContainer.Parent = frame
    
    local buttonList = Instance.new("Frame")
    buttonList.Size = UDim2.new(1, 0, 1, 0)
    buttonList.BackgroundTransparency = 1
    buttonList.Parent = buttonContainer
    
    local buttonListLayout = Instance.new("UIListLayout")
    buttonListLayout.FillDirection = Enum.FillDirection.Horizontal
    buttonListLayout.HorizontalAlignment = Enum.HorizontalAlignment.Right
    buttonListLayout.SortOrder = Enum.SortOrder.LayoutOrder
    buttonListLayout.Padding = UDim.new(0, 10)
    buttonListLayout.Parent = buttonList
    
    local function createButton(buttonData, isPrimary)
        local button = Instance.new("TextButton")
        button.Size = UDim2.new(0, 100, 0, 30)
        button.BackgroundColor3 = isPrimary and self.Theme.Accent or self.Theme.BackgroundTertiary
        button.TextColor3 = isPrimary and Color3.new(1, 1, 1) or self.Theme.Text
        button.Text = buttonData.text
        button.TextSize = 13
        button.Font = Enum.Font.GothamMedium
        button.ZIndex = 93
        button.Parent = buttonList
        
        local corner = Instance.new("UICorner")
        corner.CornerRadius = UDim.new(0, 4)
        corner.Parent = button
        
        button.MouseButton1Click:Connect(function()
            if buttonData.callback then
                buttonData.callback()
            end
            modal:close()
        end)
        
        button.MouseEnter:Connect(function()
            tween(button, {BackgroundColor3 = isPrimary and self.Theme.AccentSecondary or self.Theme.Hover})
        end)
        
        button.MouseLeave:Connect(function()
            tween(button, {BackgroundColor3 = isPrimary and self.Theme.Accent or self.Theme.BackgroundTertiary})
        end)
        
        return button
    end
    
    for i, buttonData in ipairs(buttons) do
        createButton(buttonData, i == #buttons)
    end
    
    if content then
        if type(content) == "string" then
            local label = Instance.new("TextLabel")
            label.Size = UDim2.new(1, 0, 1, 0)
            label.BackgroundTransparency = 1
            label.Text = content
            label.TextColor3 = self.Theme.Text
            label.TextSize = 14
            label.Font = Enum.Font.Gotham
            label.TextWrapped = true
            label.TextXAlignment = Enum.TextXAlignment.Left
            label.TextYAlignment = Enum.TextYAlignment.Top
            label.ZIndex = 92
            label.Parent = contentFrame
        else
            content.Parent = contentFrame
        end
    end
    
    closeButton.MouseButton1Click:Connect(function()
        modal:close()
    end)
    
    function modal:open()
        overlay.Visible = true
        frame.Visible = true
        isOpen = true
        
        frame.Position = UDim2.new(0.5, -200, 0.4, -100)
        frame.BackgroundTransparency = 0.5
        
        tween(frame, {
            Position = UDim2.new(0.5, -200, 0.5, -100),
            BackgroundTransparency = 0
        }, TweenInfo.new(0.3, Enum.EasingStyle.Back, Enum.EasingDirection.Out))
    end
    
    function modal:close()
        local tweenInfo = TweenInfo.new(0.2, Enum.EasingStyle.Quad, Enum.EasingDirection.In)
        
        local tween1 = tween(frame, {
            Position = UDim2.new(0.5, -200, 0.6, -100),
            BackgroundTransparency = 0.5
        }, tweenInfo)
        
        tween1.Completed:Connect(function()
            overlay.Visible = false
            frame.Visible = false
            isOpen = false
        end)
    end
    
    function modal:isOpen()
        return isOpen
    end
    
    return modal
end

function UI:createProgressBar(parent, size, options)
    options = options or {}
    local min = options.min or 0
    local max = options.max or 100
    local value = options.value or min
    local showText = options.showText ~= false
    
    local container = Instance.new("Frame")
    container.Size = size or UDim2.new(1, 0, 0, 20)
    container.BackgroundColor3 = self.Theme.BackgroundSecondary
    container.BorderSizePixel = 0
    container.Parent = parent
    
    local corner = Instance.new("UICorner")
    corner.CornerRadius = UDim.new(0, 4)
    corner.Parent = container
    
    local fill = Instance.new("Frame")
    fill.Size = UDim2.new((value - min) / (max - min), 0, 1, 0)
    fill.BackgroundColor3 = options.color or self.Theme.Accent
    fill.BorderSizePixel = 0
    fill.ZIndex = 2
    fill.Parent = container
    
    local fillCorner = Instance.new("UICorner")
    fillCorner.CornerRadius = UDim.new(0, 4)
    fillCorner.Parent = fill
    
    local textLabel
    
    if showText then
        textLabel = Instance.new("TextLabel")
        textLabel.Size = UDim2.new(1, 0, 1, 0)
        textLabel.BackgroundTransparency = 1
        textLabel.Text = string.format("%d%%", (value - min) / (max - min) * 100)
        textLabel.TextColor3 = self.Theme.Text
        textLabel.TextSize = 12
        textLabel.Font = Enum.Font.GothamMedium
        textLabel.ZIndex = 3
        textLabel.Parent = container
    end
    
    local progressBar = {}
    
    function progressBar:setValue(newValue)
        value = math.clamp(newValue, min, max)
        fill.Size = UDim2.new((value - min) / (max - min), 0, 1, 0)
        
        if textLabel then
            textLabel.Text = string.format("%d%%", (value - min) / (max - min) * 100)
        end
    end
    
    function progressBar:getValue()
        return value
    end
    
    function progressBar:setMinMax(newMin, newMax)
        min = newMin
        max = newMax
        self:setValue(value)
    end
    
    function progressBar:setColor(color)
        fill.BackgroundColor3 = color
    end
    
    progressBar.instance = container
    
    return progressBar
end

function UI:createToolbar(parent, options)
    local toolbar = {}
    local buttons = {}
    
    local container = Instance.new("Frame")
    container.Size = UDim2.new(1, 0, 0, 40)
    container.BackgroundColor3 = self.Theme.BackgroundSecondary
    container.BorderSizePixel = 0
    container.Parent = parent
    
    local listLayout = Instance.new("UIListLayout")
    listLayout.FillDirection = Enum.FillDirection.Horizontal
    listLayout.SortOrder = Enum.SortOrder.LayoutOrder
    listLayout.Padding = UDim.new(0, 2)
    listLayout.Parent = container
    
    function toolbar:addButton(icon, callback, tooltipText)
        local button = Instance.new("TextButton")
        button.Size = UDim2.new(0, 40, 1, 0)
        button.BackgroundTransparency = 1
        button.Text = icon
        button.TextColor3 = self.Theme.Text
        button.TextSize = 18
        button.Font = Enum.Font.Gotham
        button.Parent = container
        
        local tooltip = tooltipText and self:createTooltip(button, tooltipText)
        
        button.MouseButton1Click:Connect(function()
            if callback then
                callback()
            end
        end)
        
        button.MouseEnter:Connect(function()
            tween(button, {BackgroundTransparency = 0.9, TextColor3 = self.Theme.Accent})
            if tooltip then tooltip:show() end
        end)
        
        button.MouseLeave:Connect(function()
            tween(button, {BackgroundTransparency = 1, TextColor3 = self.Theme.Text})
            if tooltip then tooltip:hide() end
        end)
        
        table.insert(buttons, button)
        return button
    end
    
    function toolbar:addSeparator()
        local separator = Instance.new("Frame")
        separator.Size = UDim2.new(0, 1, 0.6, 0)
        separator.Position = UDim2.new(0, 0, 0.2, 0)
        separator.BackgroundColor3 = self.Theme.Border
        separator.BorderSizePixel = 0
        separator.Parent = container
        
        return separator
    end
    
    return toolbar
end

function UI:setCursor(cursorType)
    if self.currentCursor then
        self.currentCursor:Destroy()
        self.currentCursor = nil
    end
    
    if not cursorType then
        UserInputService.MouseIcon = ""
        return
    end
    
    if cursorType == "pointer" then
        UserInputService.MouseIcon = "rbxasset://SystemCursors/PointingHand"
    elseif cursorType == "text" then
        UserInputService.MouseIcon = "rbxasset://SystemCursors/IBeam"
    elseif cursorType == "cross" then
        UserInputService.MouseIcon = "rbxasset://SystemCursors/Cross"
    elseif cursorType == "wait" then
        UserInputService.MouseIcon = "rbxasset://SystemCursors/Wait"
    elseif cursorType == "resizeNS" then
        UserInputService.MouseIcon = "rbxasset://SystemCursors/SizeNS"
    elseif cursorType == "resizeEW" then
        UserInputService.MouseIcon = "rbxasset://SystemCursors/SizeEW"
    elseif cursorType == "resizeNESW" then
        UserInputService.MouseIcon = "rbxasset://SystemCursors/SizeNWSE"
    elseif cursorType == "resizeNWSE" then
        UserInputService.MouseIcon = "rbxasset://SystemCursors/SizeNESW"
    elseif cursorType == "notallowed" then
        UserInputService.MouseIcon = "rbxasset://SystemCursors/No"
    else
        UserInputService.MouseIcon = ""
    end
end

function UI:createWindow(options)
    options = options or {}
    
    -- Create main window container
    local window = {}
    local isDragging = false
    local dragStart, startPos
    
    -- Window properties
    local title = options.title or "Window"
    local size = options.size or UDim2.new(0, 674, 0, 560)
    local position = options.position or UDim2.new(0.5, -337, 0.5, -280)
    local draggable = options.draggable ~= false
    local minSize = options.minSize or UDim2.new(0, 300, 0, 200)
    
    -- Main window frame
    local mainFrame = Instance.new("Frame")
    mainFrame.Size = size
    mainFrame.Position = position
    mainFrame.BackgroundColor3 = self.Theme.Background
    mainFrame.BorderSizePixel = 0
    mainFrame.ClipsDescendants = true
    mainFrame.Parent = self.screenGui or game:GetService("CoreGui")
    
    -- Main frame corner radius
    local corner = Instance.new("UICorner")
    corner.CornerRadius = UDim.new(0, 4)
    corner.Parent = mainFrame
    
    -- Bottom bar
    local bottomBar = Instance.new("Frame")
    bottomBar.AnchorPoint = Vector2.new(0.5, 1)
    bottomBar.Name = "Bottom_Bar"
    bottomBar.Position = UDim2.new(0.5, 0, 1, 0)
    bottomBar.Size = UDim2.new(1, 0, 0, 39)
    bottomBar.BorderSizePixel = 0
    bottomBar.BackgroundColor3 = self.Theme.Background
    bottomBar.Parent = mainFrame
    
    local bottomCorner = Instance.new("UICorner")
    bottomCorner.CornerRadius = UDim.new(0, 4)
    bottomCorner.Parent = bottomBar
    
    -- Top bar liner
    local liner = Instance.new("Frame")
    liner.AnchorPoint = Vector2.new(0.5, 0)
    liner.Name = "Liner"
    liner.Position = UDim2.new(0.5, 0, 0, 0)
    liner.Size = UDim2.new(1, 0, 0, 1)
    liner.BorderSizePixel = 0
    liner.BackgroundColor3 = self.Theme.Border
    liner.Parent = bottomBar
    
    -- Content frame
    local content = Instance.new("Frame")
    content.Name = "Content"
    content.Size = UDim2.new(1, 0, 1, -30)
    content.Position = UDim2.new(0, 0, 0, 30)
    content.BackgroundTransparency = 1
    content.Parent = mainFrame
    
    -- Tab container
    local tabContainer = Instance.new("Frame")
    tabContainer.Name = "TabContainer"
    tabContainer.Size = UDim2.new(1, 0, 0, 30)
    tabContainer.BackgroundTransparency = 1
    tabContainer.Parent = mainFrame
    
    -- Tab list layout
    local tabListLayout = Instance.new("UIListLayout")
    tabListLayout.FillDirection = Enum.FillDirection.Horizontal
    tabListLayout.SortOrder = Enum.SortOrder.LayoutOrder
    tabListLayout.Padding = UDim.new(0, 5)
    tabListLayout.Parent = tabContainer
    
    -- Make window draggable
    if draggable then
        tabContainer.InputBegan:Connect(function(input)
            if input.UserInputType == Enum.UserInputType.MouseButton1 then
                isDragging = true
                dragStart = input.Position
                startPos = mainFrame.Position
                self:setCursor("pointer")
            end
        end)
        
        tabContainer.InputEnded:Connect(function(input)
            if input.UserInputType == Enum.UserInputType.MouseButton1 then
                isDragging = false
                self:setCursor(nil)
            end
        end)
        
        game:GetService("UserInputService").InputChanged:Connect(function(input)
            if isDragging and input.UserInputType == Enum.UserInputType.MouseMovement then
                local delta = input.Position - dragStart
                local newPos = UDim2.new(
                    startPos.X.Scale,
                    startPos.X.Offset + delta.X,
                    startPos.Y.Scale,
                    startPos.Y.Offset + delta.Y
                )
                mainFrame.Position = newPos
            end
        end)
    end
    
    -- Close button
    local closeButton = Instance.new("TextButton")
    closeButton.Size = UDim2.new(0, 30, 0, 30)
    closeButton.Position = UDim2.new(1, -35, 0, 2)
    closeButton.BackgroundTransparency = 1
    closeButton.Text = "×"
    closeButton.TextColor3 = self.Theme.TextSecondary
    closeButton.TextSize = 24
    closeButton.Font = Enum.Font.GothamBold
    closeButton.Parent = tabContainer
    
    closeButton.MouseButton1Click:Connect(function()
        mainFrame:Destroy()
    end)
    
    closeButton.MouseEnter:Connect(function()
        tween(closeButton, {TextColor3 = self.Theme.Error})
    end)
    
    closeButton.MouseLeave:Connect(function()
        tween(closeButton, {TextColor3 = self.Theme.TextSecondary})
    end)
    
    -- Window methods
    function window:setTitle(newTitle)
        title = newTitle
    end
    
    function window:setSize(newSize)
        size = UDim2.new(
            math.max(newSize.X.Scale, minSize.X.Scale),
            math.max(newSize.X.Offset, minSize.X.Offset),
            math.max(newSize.Y.Scale, minSize.Y.Scale),
            math.max(newSize.Y.Offset, minSize.Y.Offset)
        )
        mainFrame.Size = size
    end
    
    function window:setPosition(newPos)
        mainFrame.Position = newPos
    end
    
    function window:close()
        mainFrame:Destroy()
    end
    
    function window:addTab(name, icon)
        local tab = {}
        local button = Instance.new("TextButton")
        button.Size = UDim2.new(0, 80, 1, 0)
        button.BackgroundTransparency = 1
        button.Text = name
        button.TextColor3 = self.Theme.TextSecondary
        button.TextSize = 14
        button.Font = Enum.Font.GothamMedium
        button.Parent = tabContainer
        
        local content = Instance.new("Frame")
        content.Size = UDim2.new(1, 0, 1, 0)
        content.BackgroundTransparency = 1
        content.Visible = false
        content.Parent = content
        
        if icon then
            local iconLabel = Instance.new("TextLabel")
            iconLabel.Size = UDim2.new(0, 20, 0, 20)
            iconLabel.Position = UDim2.new(0, 5, 0.5, -10)
            iconLabel.BackgroundTransparency = 1
            iconLabel.Text = icon
            iconLabel.TextColor3 = self.Theme.TextSecondary
            iconLabel.TextSize = 16
            iconLabel.Parent = button
            
            button.TextXAlignment = Enum.TextXAlignment.Left
            button.Padding = {Left = UDim.new(0, 25)}
        end
        
        button.MouseButton1Click:Connect(function()
            window:selectTab(tab)
        end)
        
        tab.button = button
        tab.content = content
        tab.name = name
        
        if not window.currentTab then
            window:selectTab(tab)
        end
        
        return tab
    end
    
    function window:selectTab(tab)
        if window.currentTab == tab then return end
        
        if window.currentTab then
            window.currentTab.content.Visible = false
            tween(window.currentTab.button, {
                TextColor3 = self.Theme.TextSecondary,
                BackgroundTransparency = 1
            })
        end
        
        window.currentTab = tab
        tab.content.Visible = true
        tween(tab.button, {
            TextColor3 = self.Theme.Accent,
            BackgroundTransparency = 0.9
        })
    end
    
    function window:addSection(side, title)
        side = side or "left"
        local section = {}
        
        local container = Instance.new("Frame")
        container.Size = UDim2.new(0.5, -5, 1, 0)
        container.Position = side == "left" and UDim2.new(0, 5, 0, 0) or UDim2.new(0.5, 5, 0, 0)
        container.BackgroundTransparency = 1
        container.Parent = window.currentTab.content
        
        if title then
            local titleLabel = Instance.new("TextLabel")
            titleLabel.Size = UDim2.new(1, 0, 0, 20)
            titleLabel.BackgroundTransparency = 1
            titleLabel.Text = title
            titleLabel.TextColor3 = self.Theme.Text
            titleLabel.TextSize = 14
            titleLabel.Font = Enum.Font.GothamMedium
            titleLabel.TextXAlignment = Enum.TextXAlignment.Left
            titleLabel.Parent = container
            
            local divider = Instance.new("Frame")
            divider.Size = UDim2.new(1, 0, 0, 1)
            divider.Position = UDim2.new(0, 0, 0, 18)
            divider.BackgroundColor3 = self.Theme.Border
            divider.BorderSizePixel = 0
            divider.Parent = container
            
            container.Padding = UDim.new(0, 0, 0, 25)
        end
        
        local listLayout = Instance.new("UIListLayout")
        listLayout.SortOrder = Enum.SortOrder.LayoutOrder
        listLayout.Padding = UDim.new(0, 5)
        listLayout.Parent = container
        
        function section:addButton(text, callback)
            return self:addElement("button", {text = text, callback = callback})
        end
        
        function section:addToggle(text, defaultValue, callback)
            return self:addElement("toggle", {text = text, value = defaultValue, callback = callback})
        end
        
        function section:addElement(elementType, options)
            if elementType == "button" then
                return self:createButton(options.text, options.callback)
            elseif elementType == "toggle" then
                return self:createToggle(options.text, options.value, options.callback)
            end
        end
        
        return section
    end
    
    return window
end

return UI
