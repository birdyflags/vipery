-- Viper UI Library
-- A modern UI library for Roblox

local Viper = {}
Viper.__index = Viper

-- Services
local TweenService = game:GetService("TweenService")
local UserInputService = game:GetService("UserInputService")
local RunService = game:GetService("RunService")

-- Icon Libraries
local Lucide = {
	['lucide-mouse-2'] = "rbxassetid://10088146939",
	['lucide-internet'] = "rbxassetid://12785195438",
	['lucide-earth'] = "rbxassetid://115986292591138",
	['lucide-settings-3'] = "rbxassetid://14007344336",
	["lucide-accessibility"] = "rbxassetid://10709751939",
	["lucide-activity"] = "rbxassetid://10709752035",
	["lucide-home"] = "rbxassetid://10723407389",
	["lucide-user"] = "rbxassetid://10747373176",
	["lucide-settings"] = "rbxassetid://10734950309",
	["lucide-check"] = "rbxassetid://129443092324752",
	["lucide-x"] = "rbxassetid://10747384394",
	["lucide-globe"] = "rbxassetid://10723404337",
}

local FontAwesome = {
	['shield'] = "rbxassetid://73441026473893",
	['user'] = "rbxassetid://98376828270066",
	['settings'] = "rbxassetid://137945854328407",
}

-- Utility Functions
local function tween(object, properties, duration)
	local tweenInfo = TweenInfo.new(duration or 0.3, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
	local tween = TweenService:Create(object, tweenInfo, properties)
	tween:Play()
	return tween
end

local function makeDraggable(frame)
	local dragging = false
	local dragInput, mousePos, framePos

	frame.InputBegan:Connect(function(input)
		if input.UserInputType == Enum.UserInputType.MouseButton1 then
			dragging = true
			mousePos = input.Position
			framePos = frame.Position

			input.Changed:Connect(function()
				if input.UserInputState == Enum.UserInputState.End then
					dragging = false
				end
			end)
		end
	end)

	UserInputService.InputChanged:Connect(function(input)
		if input.UserInputType == Enum.UserInputType.MouseMovement then
			dragInput = input
		end
	end)

	RunService.RenderStepped:Connect(function()
		if dragging and dragInput then
			local delta = dragInput.Position - mousePos
			tween(frame, {Position = UDim2.new(framePos.X.Scale, framePos.X.Offset + delta.X, framePos.Y.Scale, framePos.Y.Offset + delta.Y)}, 0.1)
		end
	end)
end

-- Main Library Functions
function Viper:New()
	local library = setmetatable({}, Viper)

	-- Create ScreenGui
	library.ScreenGui = Instance.new("ScreenGui")
	library.ScreenGui.Name = "ViperUI"
	library.ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
	library.ScreenGui.Parent = game:GetService("CoreGui")

	-- Main Frame
	library.MainFrame = Instance.new("Frame")
	library.MainFrame.Name = "MainFrame"
	library.MainFrame.AnchorPoint = Vector2.new(0.5, 0.5)
	library.MainFrame.Position = UDim2.new(0.5, 0, 0.5, 0)
	library.MainFrame.Size = UDim2.new(0, 674, 0, 560)
	library.MainFrame.BackgroundColor3 = Color3.fromRGB(16, 16, 19)
	library.MainFrame.BackgroundTransparency = 0.05
	library.MainFrame.BorderSizePixel = 0
	library.MainFrame.ClipsDescendants = true
	library.MainFrame.Parent = library.ScreenGui

	local mainCorner = Instance.new("UICorner")
	mainCorner.CornerRadius = UDim.new(0, 4)
	mainCorner.Parent = library.MainFrame

	local mainStroke = Instance.new("UIStroke")
	mainStroke.Color = Color3.fromRGB(21, 21, 25)
	mainStroke.Parent = library.MainFrame

	-- Header
	library.Header = Instance.new("Frame")
	library.Header.Name = "Header"
	library.Header.AnchorPoint = Vector2.new(0.5, 0)
	library.Header.Position = UDim2.new(0.5, 0, 0, 0)
	library.Header.Size = UDim2.new(0, 674, 0, 32)
	library.Header.BackgroundColor3 = Color3.fromRGB(16, 16, 19)
	library.Header.BorderSizePixel = 0
	library.Header.Parent = library.MainFrame

	local headerCorner = Instance.new("UICorner")
	headerCorner.CornerRadius = UDim.new(0, 4)
	headerCorner.Parent = library.Header

	local headerLine = Instance.new("Frame")
	headerLine.Name = "Liner"
	headerLine.AnchorPoint = Vector2.new(0.5, 1)
	headerLine.Position = UDim2.new(0.5, 0, 1, 0)
	headerLine.Size = UDim2.new(1, 1, 0, 1)
	headerLine.BackgroundColor3 = Color3.fromRGB(24, 24, 27)
	headerLine.BorderSizePixel = 0
	headerLine.Parent = library.Header

	-- Game Name
	library.GameName = Instance.new("TextLabel")
	library.GameName.Name = "Game_Name"
	library.GameName.RichText = true
	library.GameName.Text = '<font color="#E1C8EB">VIPER</font><font color="#FFFFFF">HUB</font>'
	library.GameName.AnchorPoint = Vector2.new(0, 0.5)
	library.GameName.Position = UDim2.new(0, 12, 0.5, 0)
	library.GameName.Size = UDim2.new(0, 1, 0, 1)
	library.GameName.AutomaticSize = Enum.AutomaticSize.XY
	library.GameName.BackgroundTransparency = 1
	library.GameName.TextColor3 = Color3.fromRGB(255, 255, 255)
	library.GameName.TextSize = 14
	library.GameName.Font = Enum.Font.GothamMedium
	library.GameName.Parent = library.Header

	-- Build Date
	library.BuildDate = Instance.new("TextLabel")
	library.BuildDate.Name = "Build_Date"
	library.BuildDate.Text = "Build: " .. os.date("%A %m/%d/%Y")
	library.BuildDate.AnchorPoint = Vector2.new(1, 0.5)
	library.BuildDate.Position = UDim2.new(1, -12, 0.5, 0)
	library.BuildDate.Size = UDim2.new(0, 1, 0, 1)
	library.BuildDate.AutomaticSize = Enum.AutomaticSize.XY
	library.BuildDate.BackgroundTransparency = 1
	library.BuildDate.TextColor3 = Color3.fromRGB(255, 255, 255)
	library.BuildDate.TextSize = 14
	library.BuildDate.Font = Enum.Font.Gotham
	library.BuildDate.Parent = library.Header

	-- Bottom Bar
	library.BottomBar = Instance.new("Frame")
	library.BottomBar.Name = "Bottom_Bar"
	library.BottomBar.AnchorPoint = Vector2.new(0.5, 1)
	library.BottomBar.Position = UDim2.new(0.5, 0, 1, 0)
	library.BottomBar.Size = UDim2.new(0, 674, 0, 39)
	library.BottomBar.BackgroundColor3 = Color3.fromRGB(16, 16, 19)
	library.BottomBar.BorderSizePixel = 0
	library.BottomBar.Parent = library.MainFrame

	local bottomCorner = Instance.new("UICorner")
	bottomCorner.CornerRadius = UDim.new(0, 4)
	bottomCorner.Parent = library.BottomBar

	local bottomLine = Instance.new("Frame")
	bottomLine.Name = "Liner"
	bottomLine.AnchorPoint = Vector2.new(0.5, 0)
	bottomLine.Position = UDim2.new(0.5, 0, 0, 0)
	bottomLine.Size = UDim2.new(1, 1, 0, 1)
	bottomLine.BackgroundColor3 = Color3.fromRGB(24, 24, 27)
	bottomLine.BorderSizePixel = 0
	bottomLine.Parent = library.BottomBar

	-- Tab Holder
	library.TabHolder = Instance.new("Frame")
	library.TabHolder.Name = "Holder"
	library.TabHolder.BackgroundTransparency = 1
	library.TabHolder.Size = UDim2.new(0, 596, 0, 39)
	library.TabHolder.Parent = library.BottomBar

	local tabList = Instance.new("UIListLayout")
	tabList.Padding = UDim.new(0, 31)
	tabList.FillDirection = Enum.FillDirection.Horizontal
	tabList.Parent = library.TabHolder

	local tabPadding = Instance.new("UIPadding")
	tabPadding.PaddingTop = UDim.new(0, 11)
	tabPadding.PaddingLeft = UDim.new(0, 15)
	tabPadding.Parent = library.TabHolder

	-- Library Name in Bottom
	library.LibraryName = Instance.new("TextLabel")
	library.LibraryName.Name = "Libary_Name"
	library.LibraryName.RichText = true
	library.LibraryName.Text = '<font color="#C8A2C8">VIPER</font><font color="#FFFFFF">HUB</font>'
	library.LibraryName.AnchorPoint = Vector2.new(1, 0.5)
	library.LibraryName.Position = UDim2.new(1, -12, 0.5, 0)
	library.LibraryName.Size = UDim2.new(0, 1, 0, 1)
	library.LibraryName.AutomaticSize = Enum.AutomaticSize.XY
	library.LibraryName.BackgroundTransparency = 1
	library.LibraryName.TextColor3 = Color3.fromRGB(255, 255, 255)
	library.LibraryName.TextSize = 15
	library.LibraryName.Font = Enum.Font.GothamBold
	library.LibraryName.Parent = library.BottomBar

	-- Page Container
	library.PageContainer = Instance.new("Frame")
	library.PageContainer.Name = "Page"
	library.PageContainer.AnchorPoint = Vector2.new(0.5, 0.5)
	library.PageContainer.Position = UDim2.new(0.5, 0, 0.494, 0)
	library.PageContainer.Size = UDim2.new(0, 674, 0, 488)
	library.PageContainer.BackgroundTransparency = 1
	library.PageContainer.BorderSizePixel = 0
	library.PageContainer.Parent = library.MainFrame

	-- Content Container (ScrollingFrame)
	library.Container = Instance.new("ScrollingFrame")
	library.Container.Name = "Container"
	library.Container.Active = true
	library.Container.AnchorPoint = Vector2.new(0.5, 0.5)
	library.Container.Position = UDim2.new(0.5, 0, 0.5, 0)
	library.Container.Size = UDim2.new(0, 674, 0, 490)
	library.Container.BackgroundTransparency = 1
	library.Container.BorderSizePixel = 0
	library.Container.ScrollBarThickness = 4
	library.Container.ScrollBarImageColor3 = Color3.fromRGB(231, 101, 99)
	library.Container.ZIndex = 50
	library.Container.Parent = library.PageContainer

	local containerList = Instance.new("UIListLayout")
	containerList.Wraps = true
	containerList.Padding = UDim.new(0, 12)
	containerList.FillDirection = Enum.FillDirection.Horizontal
	containerList.Parent = library.Container

	local containerPadding = Instance.new("UIPadding")
	containerPadding.PaddingTop = UDim.new(0, 10)
	containerPadding.PaddingLeft = UDim.new(0, 16)
	containerPadding.Parent = library.Container

	-- Make draggable
	makeDraggable(library.Header)

	library.Tabs = {}
	library.CurrentTab = nil

	return library
end

function Viper:CreateTab(name, icon)
	local tab = {}

	-- Tab Button
	tab.Button = Instance.new("Frame")
	tab.Button.Name = "Tab"
	tab.Button.BackgroundTransparency = 1
	tab.Button.Size = UDim2.new(0, 53, 0, 14)
	tab.Button.AutomaticSize = Enum.AutomaticSize.XY
	tab.Button.Parent = self.TabHolder

	local tabList = Instance.new("UIListLayout")
	tabList.Padding = UDim.new(0, 6)
	tabList.FillDirection = Enum.FillDirection.Horizontal
	tabList.Parent = tab.Button

	-- Tab Icon
	tab.Icon = Instance.new("ImageLabel")
	tab.Icon.Name = "Tab_Icon"
	tab.Icon.AnchorPoint = Vector2.new(0, 0.5)
	tab.Icon.Position = UDim2.new(0, 5, 0.5, 0)
	tab.Icon.Size = UDim2.new(0, 17, 0, 17)
	tab.Icon.BackgroundTransparency = 1
	tab.Icon.Image = Lucide[icon] or icon or "rbxassetid://10723407389"
	tab.Icon.ImageColor3 = Color3.fromRGB(202, 202, 207)
	tab.Icon.ScaleType = Enum.ScaleType.Fit
	tab.Icon.Parent = tab.Button

	-- Tab Name
	tab.Label = Instance.new("TextLabel")
	tab.Label.Name = "Tab_Name"
	tab.Label.Text = name
	tab.Label.AnchorPoint = Vector2.new(1, 0.5)
	tab.Label.Position = UDim2.new(1, -5, 0.5, 0)
	tab.Label.Size = UDim2.new(0, 1, 0, 1)
	tab.Label.AutomaticSize = Enum.AutomaticSize.XY
	tab.Label.BackgroundTransparency = 1
	tab.Label.TextColor3 = Color3.fromRGB(202, 202, 207)
	tab.Label.TextSize = 15
	tab.Label.Font = Enum.Font.Gotham
	tab.Label.Parent = tab.Button

	-- Tab Page
	tab.Page = Instance.new("Frame")
	tab.Page.Name = name .. "_Page"
	tab.Page.Size = UDim2.new(1, 0, 1, 0)
	tab.Page.BackgroundTransparency = 1
	tab.Page.Visible = false
	tab.Page.Parent = self.Container

	local pageList = Instance.new("UIListLayout")
	pageList.Wraps = true
	pageList.Padding = UDim.new(0, 12)
	pageList.FillDirection = Enum.FillDirection.Horizontal
	pageList.Parent = tab.Page

	-- Click Handler
	local clickDetector = Instance.new("TextButton")
	clickDetector.Size = UDim2.new(1, 0, 1, 0)
	clickDetector.BackgroundTransparency = 1
	clickDetector.Text = ""
	clickDetector.Parent = tab.Button

	clickDetector.MouseButton1Click:Connect(function()
		for _, otherTab in pairs(self.Tabs) do
			otherTab.Page.Visible = false
			tween(otherTab.Icon, {ImageColor3 = Color3.fromRGB(202, 202, 207)})
			tween(otherTab.Label, {TextColor3 = Color3.fromRGB(202, 202, 207)})
		end

		tab.Page.Visible = true
		tween(tab.Icon, {ImageColor3 = Color3.fromRGB(170, 170, 255)})
		tween(tab.Label, {TextColor3 = Color3.fromRGB(255, 255, 255)})
		self.CurrentTab = tab
	end)

	-- Auto-select first tab
	if not self.CurrentTab then
		tab.Page.Visible = true
		tab.Icon.ImageColor3 = Color3.fromRGB(170, 170, 255)
		tab.Label.TextColor3 = Color3.fromRGB(255, 255, 255)
		self.CurrentTab = tab
	end

	tab.Sections = {left = {}, right = {}}
	table.insert(self.Tabs, tab)

	return tab
end

function Viper:CreateSection(tab, name, side)
	side = side or "left"
	local section = {}

	section.Container = Instance.new("Frame")
	section.Container.Name = "Section_" .. side
	section.Container.Size = UDim2.new(0, 312, 0, 70)
	section.Container.AutomaticSize = Enum.AutomaticSize.Y
	section.Container.BackgroundColor3 = Color3.fromRGB(19, 19, 23)
	section.Container.BackgroundTransparency = 0.45
	section.Container.BorderSizePixel = 0
	section.Container.ClipsDescendants = true
	section.Container.Parent = tab.Page

	local sectionCorner = Instance.new("UICorner")
	sectionCorner.CornerRadius = UDim.new(0, 6)
	sectionCorner.Parent = section.Container

	local sectionStroke = Instance.new("UIStroke")
	sectionStroke.Color = Color3.fromRGB(32, 34, 45)
	sectionStroke.Parent = section.Container

	-- Header
	section.Header = Instance.new("Frame")
	section.Header.Name = "Header"
	section.Header.AnchorPoint = Vector2.new(0.5, 0)
	section.Header.Position = UDim2.new(0.5, 0, 0, 0)
	section.Header.Size = UDim2.new(0, 312, 0, 30)
	section.Header.BackgroundColor3 = Color3.fromRGB(23, 24, 30)
	section.Header.BorderSizePixel = 0
	section.Header.Parent = section.Container

	local headerCorner = Instance.new("UICorner")
	headerCorner.CornerRadius = UDim.new(0, 6)
	headerCorner.Parent = section.Header

	local headerLine = Instance.new("Frame")
	headerLine.Name = "Liner"
	headerLine.AnchorPoint = Vector2.new(0.5, 1)
	headerLine.Position = UDim2.new(0.5, 0, 1, 0)
	headerLine.Size = UDim2.new(1, 1, 0, 1)
	headerLine.BackgroundColor3 = Color3.fromRGB(21, 21, 25)
	headerLine.BorderSizePixel = 0
	headerLine.Parent = section.Header

	-- Section Name
	section.Label = Instance.new("TextLabel")
	section.Label.Name = "Section_Name"
	section.Label.Text = name
	section.Label.AnchorPoint = Vector2.new(0, 0.5)
	section.Label.Position = UDim2.new(0, 9, 0.5, 0)
	section.Label.Size = UDim2.new(0, 1, 0, 1)
	section.Label.AutomaticSize = Enum.AutomaticSize.XY
	section.Label.BackgroundTransparency = 1
	section.Label.TextColor3 = Color3.fromRGB(255, 255, 255)
	section.Label.TextSize = 14
	section.Label.Font = Enum.Font.Gotham
	section.Label.Parent = section.Header

	-- Arrow Icon
	section.Arrow = Instance.new("ImageLabel")
	section.Arrow.Name = "Arrow_Icon"
	section.Arrow.AnchorPoint = Vector2.new(1, 0.5)
	section.Arrow.Position = UDim2.new(1, -12, 0.5, 0)
	section.Arrow.Size = UDim2.new(0, 16, 0, 16)
	section.Arrow.BackgroundTransparency = 1
	section.Arrow.Image = "rbxassetid://133540734301865"
	section.Arrow.ScaleType = Enum.ScaleType.Fit
	section.Arrow.Parent = section.Header

	-- Content Holder
	section.Holder = Instance.new("Frame")
	section.Holder.Name = "Holder"
	section.Holder.AnchorPoint = Vector2.new(0.5, 0)
	section.Holder.Position = UDim2.new(0.5, 0, 1, 0)
	section.Holder.Size = UDim2.new(0, 1, 0, 1)
	section.Holder.AutomaticSize = Enum.AutomaticSize.XY
	section.Holder.BackgroundTransparency = 1
	section.Holder.Parent = section.Header

	local holderList = Instance.new("UIListLayout")
	holderList.Parent = section.Holder

	local holderPadding = Instance.new("UIPadding")
	holderPadding.PaddingTop = UDim.new(0, 5)
	holderPadding.PaddingBottom = UDim.new(0, 45)
	holderPadding.Parent = section.Holder

	-- Toggle Collapse
	section.Collapsed = false
	local clickDetector = Instance.new("TextButton")
	clickDetector.Size = UDim2.new(1, 0, 1, 0)
	clickDetector.BackgroundTransparency = 1
	clickDetector.Text = ""
	clickDetector.Parent = section.Header

	clickDetector.MouseButton1Click:Connect(function()
		section.Collapsed = not section.Collapsed
		tween(section.Arrow, {Rotation = section.Collapsed and 180 or 0})
		section.Holder.Visible = not section.Collapsed
	end)

	table.insert(tab.Sections[side], section)
	return section
end

function Viper:CreateToggle(section, name, default, callback)
	local toggle = {}
	toggle.Value = default or false

	toggle.Container = Instance.new("Frame")
	toggle.Container.Name = "Toggle_Component"
	toggle.Container.AnchorPoint = Vector2.new(0.5, 0)
	toggle.Container.Position = UDim2.new(0.5, 0, 0, 0)
	toggle.Container.Size = UDim2.new(0, 312, 0, 30)
	toggle.Container.BackgroundTransparency = 1
	toggle.Container.Parent = section.Holder

	-- Toggle Box
	toggle.Box = Instance.new("Frame")
	toggle.Box.Name = "Toggle"
	toggle.Box.AnchorPoint = Vector2.new(0, 0.5)
	toggle.Box.Position = UDim2.new(0, 19, 0.5, 0)
	toggle.Box.Size = UDim2.new(0, 16, 0, 16)
	toggle.Box.BackgroundColor3 = toggle.Value and Color3.fromRGB(231, 101, 99) or Color3.fromRGB(26, 26, 33)
	toggle.Box.BorderSizePixel = 0
	toggle.Box.Parent = toggle.Container

	local boxCorner = Instance.new("UICorner")
	boxCorner.CornerRadius = UDim.new(0, 3)
	boxCorner.Parent = toggle.Box

	local boxStroke = Instance.new("UIStroke")
	boxStroke.Color = Color3.fromRGB(34, 34, 41)
	boxStroke.Parent = toggle.Box

	-- Check Icon
	toggle.Check = Instance.new("ImageLabel")
	toggle.Check.Name = "Check_Icon"
	toggle.Check.AnchorPoint = Vector2.new(0.5, 0.5)
	toggle.Check.Position = UDim2.new(0.5, 0, 0.5, 0)
	toggle.Check.Size = UDim2.new(0, 8, 0, 7)
	toggle.Check.BackgroundTransparency = 1
	toggle.Check.Image = "rbxassetid://83899464799881"
	toggle.Check.Visible = toggle.Value
	toggle.Check.Parent = toggle.Box

	-- Toggle Name
	toggle.Label = Instance.new("TextLabel")
	toggle.Label.Name = "Toggle_Name"
	toggle.Label.Text = name
	toggle.Label.AnchorPoint = Vector2.new(0, 0.5)
	toggle.Label.Position = UDim2.new(0, 43, 0.5, 0)
	toggle.Label.Size = UDim2.new(0, 1, 0, 1)
	toggle.Label.AutomaticSize = Enum.AutomaticSize.XY
	toggle.Label.BackgroundTransparency = 1
	toggle.Label.TextColor3 = toggle.Value and Color3.fromRGB(255, 255, 255) or Color3.fromRGB(83, 83, 89)
	toggle.Label.TextSize = 14
	toggle.Label.Font = Enum.Font.Gotham
	toggle.Label.Parent = toggle.Container

	-- Click Handler
	local clickDetector = Instance.new("TextButton")
	clickDetector.Size = UDim2.new(1, 0, 1, 0)
	clickDetector.BackgroundTransparency = 1
	clickDetector.Text = ""
	clickDetector.Parent = toggle.Container

	clickDetector.MouseButton1Click:Connect(function()
		toggle.Value = not toggle.Value
		toggle.Check.Visible = toggle.Value
		tween(toggle.Box, {BackgroundColor3 = toggle.Value and Color3.fromRGB(231, 101, 99) or Color3.fromRGB(26, 26, 33)})
		tween(toggle.Label, {TextColor3 = toggle.Value and Color3.fromRGB(255, 255, 255) or Color3.fromRGB(83, 83, 89)})

		if callback then
			pcall(callback, toggle.Value)
		end
	end)

	return toggle
end

function Viper:CreateButton(section, name, callback)
	local button = {}

	button.Container = Instance.new("Frame")
	button.Container.Name = "Button_Component"
	button.Container.AnchorPoint = Vector2.new(0.5, 0)
	button.Container.Position = UDim2.new(0.5, 0, 0, 0)
	button.Container.Size = UDim2.new(0, 312, 0, 40)
	button.Container.BackgroundTransparency = 1
	button.Container.Parent = section.Holder

	-- Button
	button.Button = Instance.new("Frame")
	button.Button.Name = "Button"
	button.Button.AnchorPoint = Vector2.new(0.5, 0.5)
	button.Button.Position = UDim2.new(0.5, 0, 0.5, 0)
	button.Button.Size = UDim2.new(0, 275, 0, 30)
	button.Button.BackgroundColor3 = Color3.fromRGB(24, 24, 30)
	button.Button.BorderSizePixel = 0
	button.Button.Parent = button.Container

	local buttonCorner = Instance.new("UICorner")
	buttonCorner.CornerRadius = UDim.new(0, 3)
	buttonCorner.Parent = button.Button

	local buttonStroke = Instance.new("UIStroke")
	buttonStroke.Color = Color3.fromRGB(34, 34, 41)
	buttonStroke.Parent = button.Button

	-- Button Text
	button.Label = Instance.new("TextLabel")
	button.Label.Name = "Button_Text"
	button.Label.Text = name
	button.Label.AnchorPoint = Vector2.new(0.5, 0.5)
	button.Label.Position = UDim2.new(0.5, 0, 0.5, 0)
	button.Label.Size = UDim2.new(0, 1, 0, 1)
	button.Label.AutomaticSize = Enum.AutomaticSize.XY
	button.Label.BackgroundTransparency = 1
	button.Label.TextColor3 = Color3.fromRGB(83, 83, 89)
	button.Label.TextSize = 15
	button.Label.Font = Enum.Font.Gotham
	button.Label.Parent = button.Button

	-- Click Handler
	local clickDetector = Instance.new("TextButton")
	clickDetector.Size = UDim2.new(1, 0, 1, 0)
	clickDetector.BackgroundTransparency = 1
	clickDetector.Text = ""
	clickDetector.Parent = button.Button

	clickDetector.MouseButton1Click:Connect(function()
		tween(button.Button, {BackgroundColor3 = Color3.fromRGB(32, 32, 38)})
		wait(0.1)
		tween(button.Button, {BackgroundColor3 = Color3.fromRGB(24, 24, 30)})

		if callback then
			pcall(callback)
		end
	end)

	clickDetector.MouseEnter:Connect(function()
		tween(button.Label, {TextColor3 = Color3.fromRGB(255, 255, 255)})
	end)

	clickDetector.MouseLeave:Connect(function()
		tween(button.Label, {TextColor3 = Color3.fromRGB(83, 83, 89)})
	end)

	return button
end

function Viper:CreateSlider(section, name, min, max, default, callback)
	local slider = {}
	slider.Value = default or min
	slider.Min = min
	slider.Max = max

	slider.Container = Instance.new("Frame")
	slider.Container.Name = "Slider_Component"
	slider.Container.AnchorPoint = Vector2.new(0.5, 0)
	slider.Container.Position = UDim2.new(0.5, 0, 0, 0)
	slider.Container.Size = UDim2.new(0, 312, 0, 40)
	slider.Container.BackgroundTransparency = 1
	slider.Container.Parent = section.Holder

	-- Slider Text
	slider.Label = Instance.new("TextLabel")
	slider.Label.Name = "Slider_Text"
	slider.Label.Text = name
	slider.Label.AnchorPoint = Vector2.new(0, 0.5)
	slider.Label.Position = UDim2.new(0, 19, 0.5, -8)
	slider.Label.Size = UDim2.new(0, 1, 0, 1)
	slider.Label.AutomaticSize = Enum.AutomaticSize.XY
	slider.Label.BackgroundTransparency = 1
	slider.Label.TextColor3 = Color3.fromRGB(83, 83, 89)
	slider.Label.TextSize = 14
	slider.Label.Font = Enum.Font.Gotham
	slider.Label.Parent = slider.Container

	-- Value Display
	slider.ValueLabel = Instance.new("TextLabel")
	slider.ValueLabel.Name = "Value"
	slider.ValueLabel.Text = tostring(slider.Value)
	slider.ValueLabel.AnchorPoint = Vector2.new(1, 0.5)
	slider.ValueLabel.Position = UDim2.new(1, -20, 0.5, -8)
	slider.ValueLabel.Size = UDim2.new(0, 1, 0, 1)
	slider.ValueLabel.AutomaticSize = Enum.AutomaticSize.XY
	slider.ValueLabel.BackgroundTransparency = 1
	slider.ValueLabel.TextColor3 = Color3.fromRGB(83, 83, 89)
	slider.ValueLabel.TextSize = 14
	slider.ValueLabel.Font = Enum.Font.Gotham
	slider.ValueLabel.Parent = slider.Container

	-- Progress Background
	slider.ProgressBG = Instance.new("Frame")
	slider.ProgressBG.Name = "Progress_BG"
	slider.ProgressBG.AnchorPoint = Vector2.new(0, 0.5)
	slider.ProgressBG.Position = UDim2.new(0, 19, 0.5, 13)
	slider.ProgressBG.Size = UDim2.new(0, 272, 0, 7)
	slider.ProgressBG.BackgroundColor3 = Color3.fromRGB(32, 32, 39)
	slider.ProgressBG.BorderSizePixel = 0
	slider.ProgressBG.Parent = slider.Container

	local bgCorner = Instance.new("UICorner")
	bgCorner.Parent = slider.ProgressBG

	local bgStroke = Instance.new("UIStroke")
	bgStroke.Color = Color3.fromRGB(40, 40, 46)
	bgStroke.Parent = slider.ProgressBG

	-- Progress Bar
	local percentage = (slider.Value - slider.Min) / (slider.Max - slider.Min)
	slider.Progress = Instance.new("Frame")
	slider.Progress.Name = "Progress"
	slider.Progress.AnchorPoint = Vector2.new(0.5, 0.5)
	slider.Progress.Position = UDim2.new(percentage / 2, 0, 0.5, 0)
	slider.Progress.Size = UDim2.new(percentage, 0, 1, 0)
	slider.Progress.BackgroundColor3 = Color3.fromRGB(232, 112, 111)
	slider.Progress.BorderSizePixel = 0
	slider.Progress.Parent = slider.ProgressBG

	local progressCorner = Instance.new("UICorner")
	progressCorner.Parent = slider.Progress

	-- Pointer
	slider.Pointer = Instance.new("Frame")
	slider.Pointer.Name = "Pointer"
	slider.Pointer.AnchorPoint = Vector2.new(1, 0.5)
	slider.Pointer.Position = UDim2.new(1, 0, 0.5, 0)
	slider.Pointer.Size = UDim2.new(0, 10, 0, 10)
	slider.Pointer.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
	slider.Pointer.BorderSizePixel = 0
	slider.Pointer.Parent = slider.Progress

	local pointerCorner = Instance.new("UICorner")
	pointerCorner.Parent = slider.Pointer

	-- Slider Logic
	local dragging = false

	slider.ProgressBG.InputBegan:Connect(function(input)
		if input.UserInputType == Enum.UserInputType.MouseButton1 then
			dragging = true
		end
	end)

	UserInputService.InputEnded:Connect(function(input)
		if input.UserInputType == Enum.UserInputType.MouseButton1 then
			dragging = false
		end
	end)

	UserInputService.InputChanged:Connect(function(input)
		if dragging and input.UserInputType == Enum.UserInputType.MouseMovement then
			local mouse = UserInputService:GetMouseLocation()
			local percent = math.clamp((mouse.X - slider.ProgressBG.AbsolutePosition.X) / slider.ProgressBG.AbsoluteSize.X, 0, 1)

			slider.Value = math.floor(slider.Min + (slider.Max - slider.Min) * percent)
			slider.ValueLabel.Text = tostring(slider.Value)

			tween(slider.Progress, {Size = UDim2.new(percent, 0, 1, 0), Position = UDim2.new(percent / 2, 0, 0.5, 0)}, 0.1)

			if callback then
				pcall(callback, slider.Value)
			end
		end
	end)

	return slider
end

function Viper:CreateWatermark(libraryName, showFps)
	local watermark = {}

	watermark.Container = Instance.new("Frame")
	watermark.Container.Name = "Holder"
	watermark.Container.Position = UDim2.new(0, 12, 0, 15)
	watermark.Container.Size = UDim2.new(0, 142, 0, 34)
	watermark.Container.AutomaticSize = Enum.AutomaticSize.XY
	watermark.Container.BackgroundColor3 = Color3.fromRGB(16, 16, 19)
	watermark.Container.BorderSizePixel = 0
	watermark.Container.Parent = self.ScreenGui

	local cornerWM = Instance.new("UICorner")
	cornerWM.CornerRadius = UDim.new(0, 4)
	cornerWM.Parent = watermark.Container

	local strokeWM = Instance.new("UIStroke")
	strokeWM.Color = Color3.fromRGB(25, 25, 28)
	strokeWM.Parent = watermark.Container

	-- Content
	watermark.Content = Instance.new("Frame")
	watermark.Content.Name = "Container"
	watermark.Content.Size = UDim2.new(1, 1, 1, 1)
	watermark.Content.AutomaticSize = Enum.AutomaticSize.XY
	watermark.Content.BackgroundTransparency = 1
	watermark.Content.Parent = watermark.Container

	local listWM = Instance.new("UIListLayout")
	listWM.Padding = UDim.new(0, 4)
	listWM.FillDirection = Enum.FillDirection.Horizontal
	listWM.Parent = watermark.Content

	local paddingWM = Instance.new("UIPadding")
	paddingWM.PaddingTop = UDim.new(0, 8)
	paddingWM.PaddingRight = UDim.new(0, 8)
	paddingWM.PaddingLeft = UDim.new(0, 8)
	paddingWM.Parent = watermark.Content

	-- Library Name
	watermark.LibraryName = Instance.new("TextLabel")
	watermark.LibraryName.Name = "Libary_Name"
	watermark.LibraryName.RichText = true
	watermark.LibraryName.Text = '<font color="#C8A2C8">' .. (libraryName or "VIPER") .. '</font><font color="#FFFFFF">HUB</font>'
	watermark.LibraryName.AnchorPoint = Vector2.new(0, 0.5)
	watermark.LibraryName.Position = UDim2.new(0, 0, 0.5, 0)
	watermark.LibraryName.Size = UDim2.new(0, 1, 0, 1)
	watermark.LibraryName.AutomaticSize = Enum.AutomaticSize.XY
	watermark.LibraryName.BackgroundTransparency = 1
	watermark.LibraryName.TextColor3 = Color3.fromRGB(255, 255, 255)
	watermark.LibraryName.TextSize = 16
	watermark.LibraryName.Font = Enum.Font.GothamBold
	watermark.LibraryName.Parent = watermark.Content

	if showFps then
		-- Separator Line
		local line = Instance.new("Frame")
		line.Name = "Line"
		line.BackgroundTransparency = 1
		line.Size = UDim2.new(0, 16, 0, 16)
		line.Parent = watermark.Content

		local inline = Instance.new("Frame")
		inline.Name = "Inline"
		inline.AnchorPoint = Vector2.new(0.5, 0.5)
		inline.Position = UDim2.new(0.5, 0, 0.5, 0)
		inline.Size = UDim2.new(0.01, 1, 0.7, 1)
		inline.BackgroundColor3 = Color3.fromRGB(159, 159, 161)
		inline.BorderSizePixel = 0
		inline.Parent = line

		local linePadding = Instance.new("UIPadding")
		linePadding.PaddingTop = UDim.new(0, 2)
		linePadding.Parent = line

		-- FPS Display
		watermark.FpsLabel = Instance.new("TextLabel")
		watermark.FpsLabel.Name = "Watermark_Fps"
		watermark.FpsLabel.RichText = true
		watermark.FpsLabel.Text = '<font color="#E1C8EB">Fps:</font><font color="#FFFFFF">60</font>'
		watermark.FpsLabel.AnchorPoint = Vector2.new(0, 0.5)
		watermark.FpsLabel.Position = UDim2.new(0, 12, 0.5, 0)
		watermark.FpsLabel.Size = UDim2.new(0, 1, 0, 1)
		watermark.FpsLabel.AutomaticSize = Enum.AutomaticSize.XY
		watermark.FpsLabel.BackgroundTransparency = 1
		watermark.FpsLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
		watermark.FpsLabel.TextSize = 14
		watermark.FpsLabel.Font = Enum.Font.Gotham
		watermark.FpsLabel.Parent = watermark.Content

		-- FPS Counter
		local lastUpdate = tick()
		local frameCount = 0

		RunService.RenderStepped:Connect(function()
			frameCount = frameCount + 1
			if tick() - lastUpdate >= 1 then
				watermark.FpsLabel.Text = '<font color="#E1C8EB">Fps:</font><font color="#FFFFFF">' .. frameCount .. '</font>'
				frameCount = 0
				lastUpdate = tick()
			end
		end)
	end

	return watermark
end

return Viper
