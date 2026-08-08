-- [[ 🌙 LUN4R GUI - MIDNIGHT EDITION (SCROLLING ENABLED) ]]
local Success, Err = pcall(function()
	local Players = game:GetService("Players")
	local CoreGui = game:GetService("CoreGui")
	local TweenService = game:GetService("TweenService")
	local RunService = game:GetService("RunService")

	local LocalPlayer = Players.LocalPlayer
	local PlayerGui = LocalPlayer:WaitForChild("PlayerGui")

	if PlayerGui:FindFirstChild("Lun4rMenu") then
		PlayerGui.Lun4rMenu:Destroy()
	end

	-- ScreenGui Setup
	local ScreenGui = Instance.new("ScreenGui")
	ScreenGui.Name = "Lun4rMenu"
	ScreenGui.ResetOnSpawn = false
	ScreenGui.Parent = PlayerGui

	-- ==========================================
	-- BOOT SEQUENCE / LOADING SCREEN
	-- ==========================================
	local LoaderFrame = Instance.new("Frame")
	LoaderFrame.Size = UDim2.new(0, 350, 0, 120)
	LoaderFrame.Position = UDim2.new(0.5, 0, 0.5, 0)
	LoaderFrame.AnchorPoint = Vector2.new(0.5, 0.5)
	LoaderFrame.BackgroundColor3 = Color3.fromRGB(8, 12, 18)
	LoaderFrame.BorderSizePixel = 0
	LoaderFrame.ClipsDescendants = true
	LoaderFrame.Parent = ScreenGui
	Instance.new("UICorner", LoaderFrame).CornerRadius = UDim.new(0, 8)

	local LoaderStroke = Instance.new("UIStroke")
	LoaderStroke.Color = Color3.fromRGB(0, 150, 255)
	LoaderStroke.Thickness = 1.5
	LoaderStroke.Transparency = 0.5
	LoaderStroke.Parent = LoaderFrame

	local LoaderTitle = Instance.new("TextLabel")
	LoaderTitle.Size = UDim2.new(1, 0, 0, 30)
	LoaderTitle.Position = UDim2.new(0, 0, 0, 15)
	LoaderTitle.Text = "LUN4R INITIALIZING"
	LoaderTitle.TextColor3 = Color3.fromRGB(240, 245, 255)
	LoaderTitle.TextSize = 16
	LoaderTitle.Font = Enum.Font.GothamBold
	LoaderTitle.BackgroundTransparency = 1
	LoaderTitle.Parent = LoaderFrame

	local LoaderStatus = Instance.new("TextLabel")
	LoaderStatus.Size = UDim2.new(1, -40, 0, 20)
	LoaderStatus.Position = UDim2.new(0, 20, 0, 50)
	LoaderStatus.Text = "Starting up..."
	LoaderStatus.TextColor3 = Color3.fromRGB(150, 180, 210)
	LoaderStatus.TextSize = 12
	LoaderStatus.Font = Enum.Font.Gotham
	LoaderStatus.TextXAlignment = Enum.TextXAlignment.Left
	LoaderStatus.BackgroundTransparency = 1
	LoaderStatus.Parent = LoaderFrame

	local LoaderPercent = Instance.new("TextLabel")
	LoaderPercent.Size = UDim2.new(1, -40, 0, 20)
	LoaderPercent.Position = UDim2.new(0, 20, 0, 50)
	LoaderPercent.Text = "0%"
	LoaderPercent.TextColor3 = Color3.fromRGB(0, 220, 255)
	LoaderPercent.TextSize = 12
	LoaderPercent.Font = Enum.Font.GothamBold
	LoaderPercent.TextXAlignment = Enum.TextXAlignment.Right
	LoaderPercent.BackgroundTransparency = 1
	LoaderPercent.Parent = LoaderFrame

	local BarBg = Instance.new("Frame")
	BarBg.Size = UDim2.new(1, -40, 0, 6)
	BarBg.Position = UDim2.new(0, 20, 0, 80)
	BarBg.BackgroundColor3 = Color3.fromRGB(4, 6, 10)
	BarBg.BorderSizePixel = 0
	BarBg.Parent = LoaderFrame
	Instance.new("UICorner", BarBg).CornerRadius = UDim.new(1, 0)

	local BarFill = Instance.new("Frame")
	BarFill.Size = UDim2.new(0, 0, 1, 0)
	BarFill.BackgroundColor3 = Color3.fromRGB(0, 220, 255)
	BarFill.BorderSizePixel = 0
	BarFill.Parent = BarBg
	Instance.new("UICorner", BarFill).CornerRadius = UDim.new(1, 0)

	local BarGlow = Instance.new("UIStroke")
	BarGlow.Color = Color3.fromRGB(0, 220, 255)
	BarGlow.Thickness = 2
	BarGlow.Transparency = 0.8
	BarGlow.Parent = BarFill

	-- ==========================================
	-- MAIN WINDOW (HIDDEN INITIALLY)
	-- ==========================================
	local GlowFrame = Instance.new("Frame")
	GlowFrame.Size = UDim2.new(0, 0, 0, 0)
	GlowFrame.Position = UDim2.new(0.5, 0, 0.5, 0)
	GlowFrame.AnchorPoint = Vector2.new(0.5, 0.5)
	GlowFrame.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
	GlowFrame.BackgroundTransparency = 1
	GlowFrame.Visible = false
	GlowFrame.Parent = ScreenGui
	Instance.new("UICorner", GlowFrame).CornerRadius = UDim.new(0, 10)

	local MainFrame = Instance.new("Frame")
	MainFrame.Name = "MainFrame"
	MainFrame.Size = UDim2.new(1, 0, 1, 0)
	MainFrame.BackgroundColor3 = Color3.fromRGB(4, 6, 12)
	MainFrame.BorderSizePixel = 0
	MainFrame.Active = true
	MainFrame.Draggable = true
	MainFrame.ClipsDescendants = true
	MainFrame.Parent = GlowFrame
	Instance.new("UICorner", MainFrame).CornerRadius = UDim.new(0, 10)

	local MainOutline = Instance.new("UIStroke")
	MainOutline.Thickness = 2
	MainOutline.Color = Color3.fromRGB(255, 255, 255)
	MainOutline.Parent = MainFrame
	local OutlineGradient = Instance.new("UIGradient")
	OutlineGradient.Color = ColorSequence.new({
		ColorSequenceKeypoint.new(0, Color3.fromRGB(0, 255, 255)),
		ColorSequenceKeypoint.new(0.5, Color3.fromRGB(15, 30, 60)),
		ColorSequenceKeypoint.new(1, Color3.fromRGB(0, 150, 255))
	})
	OutlineGradient.Rotation = 45
	OutlineGradient.Parent = MainOutline

	-- ==========================================
	-- FLOATING MINIMIZED WIDGET
	-- ==========================================
	local FloatingL = Instance.new("TextButton")
	FloatingL.Size = UDim2.new(0, 0, 0, 0)
	FloatingL.Position = UDim2.new(0, 30, 0, 30)
	FloatingL.BackgroundColor3 = Color3.fromRGB(10, 15, 25)
	FloatingL.Text = "L"
	FloatingL.TextColor3 = Color3.fromRGB(0, 220, 255)
	FloatingL.Font = Enum.Font.GothamBold
	FloatingL.TextSize = 28
	FloatingL.AutoButtonColor = false
	FloatingL.Draggable = true
	FloatingL.Visible = false
	FloatingL.Parent = ScreenGui
	Instance.new("UICorner", FloatingL).CornerRadius = UDim.new(1, 0)
	local FloatGlow = Instance.new("UIStroke")
	FloatGlow.Color = Color3.fromRGB(0, 220, 255)
	FloatGlow.Thickness = 2
	FloatGlow.Transparency = 0.2
	FloatGlow.Parent = FloatingL

	-- ==========================================
	-- TOP RIGHT CONTROLS
	-- ==========================================
	local TopControls = Instance.new("Frame")
	TopControls.Size = UDim2.new(0, 100, 0, 24)
	TopControls.Position = UDim2.new(1, -110, 0, 12)
	TopControls.BackgroundTransparency = 1
	TopControls.Parent = MainFrame

	local function CreateTopBtn(name, text, posOffset, hoverColor)
		local btn = Instance.new("TextButton")
		btn.Name = name
		btn.Size = UDim2.new(0, 24, 0, 24)
		btn.Position = UDim2.new(0, posOffset, 0, 0)
		btn.BackgroundColor3 = Color3.fromRGB(15, 25, 35)
		btn.BackgroundTransparency = 0.5
		btn.Text = text
		btn.TextColor3 = Color3.fromRGB(180, 200, 220)
		btn.Font = Enum.Font.GothamBold
		btn.TextSize = 14
		btn.AutoButtonColor = false
		btn.Parent = TopControls
		Instance.new("UICorner", btn).CornerRadius = UDim.new(0, 6)
		local strk = Instance.new("UIStroke", btn)
		strk.Color = Color3.fromRGB(255,255,255)
		strk.Transparency = 0.9
		
		btn.MouseEnter:Connect(function() TweenService:Create(btn, TweenInfo.new(0.2), {BackgroundColor3 = hoverColor, TextColor3 = Color3.fromRGB(255,255,255), BackgroundTransparency = 0}):Play() end)
		btn.MouseLeave:Connect(function() TweenService:Create(btn, TweenInfo.new(0.2), {BackgroundColor3 = Color3.fromRGB(15, 25, 35), TextColor3 = Color3.fromRGB(180, 200, 220), BackgroundTransparency = 0.5}):Play() end)
		return btn
	end

	local MinBtn = CreateTopBtn("MinBtn", "-", 0, Color3.fromRGB(0, 150, 255))
	local MaxBtn = CreateTopBtn("MaxBtn", "□", 34, Color3.fromRGB(0, 220, 255))
	local CloseBtn = CreateTopBtn("CloseBtn", "X", 68, Color3.fromRGB(255, 50, 50))

	-- ==========================================
	-- SIDEBAR & BRANDING 
	-- ==========================================
	local Sidebar = Instance.new("Frame")
	Sidebar.Size = UDim2.new(0, 210, 1, 0)
	Sidebar.BackgroundColor3 = Color3.fromRGB(4, 6, 10)
	Sidebar.BackgroundTransparency = 0.4
	Sidebar.BorderSizePixel = 0
	Sidebar.Parent = MainFrame
	Instance.new("UICorner", Sidebar).CornerRadius = UDim.new(0, 10)

	local BrandContainer = Instance.new("Frame")
	BrandContainer.Size = UDim2.new(1, 0, 0, 80)
	BrandContainer.Position = UDim2.new(0, 0, 0, 15)
	BrandContainer.BackgroundTransparency = 1
	BrandContainer.Parent = Sidebar

	local CrescentBody = Instance.new("Frame")
	CrescentBody.Size = UDim2.new(0, 40, 0, 40)
	CrescentBody.Position = UDim2.new(0.5, -20, 0.5, -20)
	CrescentBody.BackgroundColor3 = Color3.fromRGB(0, 150, 255)
	CrescentBody.BackgroundTransparency = 0.6 
	CrescentBody.ZIndex = 1
	CrescentBody.Parent = BrandContainer
	Instance.new("UICorner", CrescentBody).CornerRadius = UDim.new(1, 0)

	local CrescentCutout = Instance.new("Frame")
	CrescentCutout.Size = UDim2.new(0, 32, 0, 32)
	CrescentCutout.Position = UDim2.new(0, 12, 0, -4)
	CrescentCutout.BackgroundColor3 = Color3.fromRGB(8, 12, 18)
	CrescentCutout.BorderSizePixel = 0
	CrescentCutout.ZIndex = 1
	CrescentCutout.Parent = CrescentBody
	Instance.new("UICorner", CrescentCutout).CornerRadius = UDim.new(1, 0)

	local TitleLabel = Instance.new("TextLabel")
	TitleLabel.Size = UDim2.new(1, 0, 1, 0)
	TitleLabel.Position = UDim2.new(0, 0, 0, 0)
	TitleLabel.Text = "LUN4R"
	TitleLabel.TextColor3 = Color3.fromRGB(240, 245, 255)
	TitleLabel.TextSize = 22
	TitleLabel.Font = Enum.Font.GothamBold
	TitleLabel.TextXAlignment = Enum.TextXAlignment.Center
	TitleLabel.BackgroundTransparency = 1
	TitleLabel.ZIndex = 2
	TitleLabel.Parent = BrandContainer
	Instance.new("UIStroke", TitleLabel).Color = Color3.fromRGB(0, 220, 255)
	TitleLabel.UIStroke.Thickness = 1
	TitleLabel.UIStroke.Transparency = 0.5

	local TitleSub = Instance.new("Frame")
	TitleSub.Size = UDim2.new(0, 150, 0, 2)
	TitleSub.Position = UDim2.new(0.5, -75, 1, 5)
	TitleSub.BackgroundColor3 = Color3.fromRGB(0, 220, 255)
	TitleSub.BorderSizePixel = 0
	TitleSub.Parent = BrandContainer
	Instance.new("UIStroke", TitleSub).Color = Color3.fromRGB(0, 220, 255)
	TitleSub.UIStroke.Thickness = 2
	TitleSub.UIStroke.Transparency = 0.7

	-- Converted NavList to ScrollingFrame for PC/Mobile scrolling support
	local NavList = Instance.new("ScrollingFrame")
	NavList.Size = UDim2.new(1, 0, 1, -110)
	NavList.Position = UDim2.new(0, 0, 0, 110)
	NavList.BackgroundTransparency = 1
	NavList.BorderSizePixel = 0
	NavList.CanvasSize = UDim2.new(0, 0, 0, 0)
	NavList.ScrollBarThickness = 3
	NavList.ScrollBarImageColor3 = Color3.fromRGB(0, 220, 255)
	NavList.Parent = Sidebar

	local NavLayout = Instance.new("UIListLayout")
	NavLayout.SortOrder = Enum.SortOrder.LayoutOrder
	NavLayout.Padding = UDim.new(0, 6)
	NavLayout.Parent = NavList

	NavLayout:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(function()
		NavList.CanvasSize = UDim2.new(0, 0, 0, NavLayout.AbsoluteContentSize.Y + 10)
	end)

	-- ==========================================
	-- CONTENT AREA & PAGES
	-- ==========================================
	local ContentArea = Instance.new("Frame")
	ContentArea.Size = UDim2.new(1, -220, 1, -20)
	ContentArea.Position = UDim2.new(0, 215, 0, 10)
	ContentArea.BackgroundTransparency = 1
	ContentArea.Parent = MainFrame

	local PageTitle = Instance.new("TextLabel")
	PageTitle.Size = UDim2.new(1, 0, 0, 35)
	PageTitle.Position = UDim2.new(0, 0, 0, 0)
	PageTitle.Text = "Aimbot"
	PageTitle.TextColor3 = Color3.fromRGB(255, 255, 255)
	PageTitle.TextSize = 24
	PageTitle.Font = Enum.Font.GothamBold
	PageTitle.TextXAlignment = Enum.TextXAlignment.Left
	PageTitle.BackgroundTransparency = 1
	PageTitle.Parent = ContentArea

	-- Default Controls Page
	local ControlsContainer = Instance.new("Frame")
	ControlsContainer.Size = UDim2.new(1, 0, 1, -75)
	ControlsContainer.Position = UDim2.new(0, 0, 0, 75)
	ControlsContainer.BackgroundTransparency = 1
	ControlsContainer.Visible = true
	ControlsContainer.Parent = ContentArea

	local ControlsLayout = Instance.new("UIListLayout")
	ControlsLayout.SortOrder = Enum.SortOrder.LayoutOrder
	ControlsLayout.Padding = UDim.new(0, 16)
	ControlsLayout.Parent = ControlsContainer

	-- Converted CreditsContainer to ScrollingFrame so it scrolls properly if it overflows
	local CreditsContainer = Instance.new("ScrollingFrame")
	CreditsContainer.Size = UDim2.new(1, 0, 1, -75)
	CreditsContainer.Position = UDim2.new(0, 0, 0, 75)
	CreditsContainer.BackgroundTransparency = 1
	CreditsContainer.BorderSizePixel = 0
	CreditsContainer.Visible = false
	CreditsContainer.CanvasSize = UDim2.new(0, 0, 0, 0)
	CreditsContainer.ScrollBarThickness = 4
	CreditsContainer.ScrollBarImageColor3 = Color3.fromRGB(0, 220, 255)
	CreditsContainer.Parent = ContentArea

	local CreditsLayout = Instance.new("UIListLayout")
	CreditsLayout.SortOrder = Enum.SortOrder.LayoutOrder
	CreditsLayout.Padding = UDim.new(0, 15)
	CreditsLayout.Parent = CreditsContainer

	CreditsLayout:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(function()
		CreditsContainer.CanvasSize = UDim2.new(0, 0, 0, CreditsLayout.AbsoluteContentSize.Y + 15)
	end)

	local function CreateCreditText(text, isMain)
		local lbl = Instance.new("TextLabel")
		lbl.Size = UDim2.new(1, 0, 0, 25)
		lbl.BackgroundTransparency = 1
		lbl.Text = text
		lbl.TextColor3 = isMain and Color3.fromRGB(255, 255, 255) or Color3.fromRGB(180, 200, 220)
		lbl.TextSize = isMain and 16 or 14
		lbl.Font = isMain and Enum.Font.GothamBold or Enum.Font.Gotham
		lbl.TextXAlignment = Enum.TextXAlignment.Left
		lbl.Parent = CreditsContainer
		return lbl
	end

	CreateCreditText("Lead Developer & Visionary: SimonTheGreat", true)
	CreateCreditText("MT: Built the GUI", true)
	CreateCreditText("----------------------------------------", false)
	CreateCreditText("Make sure to support me or check me out on:", false)

	local CreditsLink = Instance.new("TextBox")
	CreditsLink.Size = UDim2.new(1, -20, 0, 35)
	CreditsLink.BackgroundColor3 = Color3.fromRGB(15, 25, 35)
	CreditsLink.Text = "https://rscripts.net/@SimonTheGreat"
	CreditsLink.TextColor3 = Color3.fromRGB(0, 220, 255)
	CreditsLink.TextSize = 14
	CreditsLink.Font = Enum.Font.GothamMedium
	CreditsLink.TextEditable = false
	CreditsLink.ClearTextOnFocus = false
	CreditsLink.TextXAlignment = Enum.TextXAlignment.Center
	CreditsLink.Parent = CreditsContainer
	Instance.new("UICorner", CreditsLink).CornerRadius = UDim.new(0, 6)
	Instance.new("UIStroke", CreditsLink).Color = Color3.fromRGB(0, 150, 255)

	-- ==========================================
	-- UI FACTORY (NAVIGATION WITH CUSTOM ICONS)
	-- ==========================================
	local activeNavItem = nil
	local function CreateNavItem(name, subtext, order, isActive, iconType)
		local btn = Instance.new("TextButton")
		btn.Size = UDim2.new(1, -16, 0, 50)
		btn.Position = UDim2.new(0, 8, 0, 0)
		btn.BackgroundColor3 = Color3.fromRGB(15, 30, 50)
		btn.BackgroundTransparency = isActive and 0.4 or 1
		btn.Text = ""
		btn.LayoutOrder = order
		btn.AutoButtonColor = false
		btn.Parent = NavList
		Instance.new("UICorner", btn).CornerRadius = UDim.new(0, 6)
		
		local title = Instance.new("TextLabel")
		title.Size = UDim2.new(1, -45, 0, 18)
		title.Position = UDim2.new(0, 42, 0, 10)
		title.Text = name
		title.TextColor3 = isActive and Color3.fromRGB(255, 255, 255) or Color3.fromRGB(160, 180, 200)
		title.TextSize = 14
		title.Font = Enum.Font.GothamMedium
		title.TextXAlignment = Enum.TextXAlignment.Left
		title.BackgroundTransparency = 1
		title.Parent = btn
		
		local desc = Instance.new("TextLabel")
		desc.Size = UDim2.new(1, -45, 0, 14)
		desc.Position = UDim2.new(0, 42, 0, 28)
		desc.Text = subtext
		desc.TextColor3 = isActive and Color3.fromRGB(150, 200, 240) or Color3.fromRGB(100, 130, 160)
		desc.TextSize = 11
		desc.Font = Enum.Font.Gotham
		desc.TextXAlignment = Enum.TextXAlignment.Left
		desc.BackgroundTransparency = 1
		desc.Parent = btn

		-- Icon Container
		local iconHolder = Instance.new("Frame")
		iconHolder.Size = UDim2.new(0, 24, 0, 24)
		iconHolder.Position = UDim2.new(0, 10, 0.5, -12)
		iconHolder.BackgroundTransparency = 1
		iconHolder.Parent = btn

		-- Vector Custom Icons
		local colorToUse = isActive and Color3.fromRGB(0, 220, 255) or Color3.fromRGB(100, 130, 160)
		
		if iconType == "aimbot" then
			local outer = Instance.new("UIStroke", Instance.new("Frame", iconHolder))
			outer.Parent.Size = UDim2.new(0, 16, 0, 16) outer.Parent.Position = UDim2.new(0.5, -8, 0.5, -8) outer.Parent.BackgroundTransparency = 1
			outer.Color = colorToUse outer.Thickness = 1.5
			Instance.new("UICorner", outer.Parent).CornerRadius = UDim.new(1, 0)
			
			local dot = Instance.new("Frame", outer.Parent)
			dot.Size = UDim2.new(0, 4, 0, 4) dot.Position = UDim2.new(0.5, -2, 0.5, -2) dot.BackgroundColor3 = colorToUse
			Instance.new("UICorner", dot).CornerRadius = UDim.new(1, 0)
			
			for _, pos in ipairs({UDim2.new(0.5, -1, 0, 0), UDim2.new(0.5, -1, 1, -3), UDim2.new(0, 0, 0.5, -1), UDim2.new(1, -3, 0.5, -1)}) do
				local tick = Instance.new("Frame", outer.Parent) tick.Size = UDim2.new(0, 2, 0, 3) tick.Position = pos tick.BackgroundColor3 = colorToUse
			end
		elseif iconType == "trigger" then
			local circle = Instance.new("UIStroke", Instance.new("Frame", iconHolder))
			circle.Parent.Size = UDim2.new(0, 16, 0, 16) circle.Parent.Position = UDim2.new(0.5, -8, 0.5, -8) circle.Parent.BackgroundTransparency = 1
			circle.Color = colorToUse circle.Thickness = 1.5
			Instance.new("UICorner", circle.Parent).CornerRadius = UDim.new(1, 0)
			
			local cross1 = Instance.new("Frame", circle.Parent) cross1.Size = UDim2.new(1, 0, 0, 2) cross1.Position = UDim2.new(0, 0, 0.5, -1) cross1.BackgroundColor3 = colorToUse
			local cross2 = Instance.new("Frame", circle.Parent) cross2.Size = UDim2.new(0, 2, 1, 0) cross2.Position = UDim2.new(0.5, -1, 0, 0) cross2.BackgroundColor3 = colorToUse
		elseif iconType == "visuals" then
			local box = Instance.new("UIStroke", Instance.new("Frame", iconHolder))
			box.Parent.Size = UDim2.new(0, 14, 0, 18) box.Parent.Position = UDim2.new(0.5, -7, 0.5, -9) box.Parent.BackgroundTransparency = 1
			box.Color = colorToUse box.Thickness = 1.5
			Instance.new("UICorner", box.Parent).CornerRadius = UDim.new(0, 3)
		elseif iconType == "chams" then
			local cube = Instance.new("UIStroke", Instance.new("Frame", iconHolder))
			cube.Parent.Size = UDim2.new(0, 16, 0, 16) cube.Parent.Position = UDim2.new(0.5, -8, 0.5, -8) cube.Parent.BackgroundTransparency = 1
			cube.Color = colorToUse cube.Thickness = 1.5
		elseif iconType == "radar" then
			for i = 1, 3 do
				local ring = Instance.new("UIStroke", Instance.new("Frame", iconHolder))
				ring.Parent.Size = UDim2.new(0, i*6, 0, i*6) ring.Parent.Position = UDim2.new(0.5, -(i*3), 1, - (i*3) - 2) ring.Parent.BackgroundTransparency = 1
				ring.Color = colorToUse ring.Thickness = 1.2
				Instance.new("UICorner", ring.Parent).CornerRadius = UDim.new(1, 0)
			end
		elseif iconType == "players" then
			local head = Instance.new("Frame", iconHolder) head.Size = UDim2.new(0, 8, 0, 8) head.Position = UDim2.new(0.5, -4, 0, 2) head.BackgroundColor3 = colorToUse
			Instance.new("UICorner", head).CornerRadius = UDim.new(1, 0)
			local body = Instance.new("Frame", iconHolder) body.Size = UDim2.new(0, 16, 0, 8) body.Position = UDim2.new(0.5, -8, 0, 12) body.BackgroundColor3 = colorToUse
			Instance.new("UICorner", body).CornerRadius = UDim.new(0, 4)
		else
			for i = -1, 1 do
				local dot = Instance.new("Frame", iconHolder)
				dot.Size = UDim2.new(0, 3, 0, 3)
				dot.Position = UDim2.new(0.5 + (i*5) - 1, 0, 0.5, -1)
				dot.BackgroundColor3 = colorToUse
				Instance.new("UICorner", dot).CornerRadius = UDim.new(1, 0)
			end
		end

		if isActive then activeNavItem = btn end

		btn.MouseEnter:Connect(function()
			if activeNavItem ~= btn then TweenService:Create(btn, TweenInfo.new(0.2), {BackgroundTransparency = 0.7}):Play() end
		end)
		btn.MouseLeave:Connect(function()
			if activeNavItem ~= btn then TweenService:Create(btn, TweenInfo.new(0.2), {BackgroundTransparency = 1}):Play() end
		end)

		btn.MouseButton1Click:Connect(function()
			PageTitle.Text = name
			
			if name == "Credits" then
				ControlsContainer.Visible = false
				CreditsContainer.Visible = true
			else
				ControlsContainer.Visible = true
				CreditsContainer.Visible = false
			end
			
			if activeNavItem then
				TweenService:Create(activeNavItem, TweenInfo.new(0.2), {BackgroundTransparency = 1}):Play()
				activeNavItem:GetChildren()[2].TextColor3 = Color3.fromRGB(160, 180, 200)
								activeNavItem:GetChildren()[3].TextColor3 = Color3.fromRGB(100, 130, 160)
			end
			activeNavItem = btn
			TweenService:Create(btn, TweenInfo.new(0.2), {BackgroundTransparency = 0.4}):Play()
			title.TextColor3 = Color3.fromRGB(255, 255, 255)
			desc.TextColor3 = Color3.fromRGB(150, 200, 240)
		end)
	end

	CreateNavItem("Aimbot", "Radius, smooth", 1, true, "aimbot")
	CreateNavItem("Triggerbot", "Delay, mode", 2, false, "trigger")
	CreateNavItem("Visuals", "World information, colors", 3, false, "visuals")
	CreateNavItem("Chams", "Materials, colors", 4, false, "chams")
	CreateNavItem("Radar", "In-game, colors", 5, false, "radar")
	CreateNavItem("Player list", "Name, information", 6, false, "players")
	CreateNavItem("Miscellaneous", "Auto bunnyhop", 7, false, "misc")
	CreateNavItem("Credits", "Authors and info", 8, false, "players")

	-- ==========================================
	-- WINDOW LOGIC & ANIMATIONS
	-- ==========================================
	local isMaximized = false
	local normalSize = UDim2.new(0, 680, 0, 440)
	local maxSize = UDim2.new(0.95, 0, 0.95, 0)

	MaxBtn.MouseButton1Click:Connect(function()
		isMaximized = not isMaximized
		TweenService:Create(GlowFrame, TweenInfo.new(0.5, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), {Size = isMaximized and maxSize or normalSize}):Play()
	end)

	MinBtn.MouseButton1Click:Connect(function()
		TweenService:Create(GlowFrame, TweenInfo.new(0.4, Enum.EasingStyle.Back, Enum.EasingDirection.In), {Size = UDim2.new(0, 0, 0, 0)}):Play()
		task.wait(0.2)
		GlowFrame.Visible = false
		FloatingL.Visible = true
		TweenService:Create(FloatingL, TweenInfo.new(0.5, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {Size = UDim2.new(0, 50, 0, 50)}):Play()
	end)

	FloatingL.MouseButton1Click:Connect(function()
		TweenService:Create(FloatingL, TweenInfo.new(0.3, Enum.EasingStyle.Back, Enum.EasingDirection.In), {Size = UDim2.new(0, 0, 0, 0)}):Play()
		task.wait(0.15)
		FloatingL.Visible = false
		GlowFrame.Visible = true
		TweenService:Create(GlowFrame, TweenInfo.new(0.5, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {Size = isMaximized and maxSize or normalSize}):Play()
	end)

	CloseBtn.MouseButton1Click:Connect(function()
		local tw = TweenService:Create(GlowFrame, TweenInfo.new(0.3, Enum.EasingStyle.Back, Enum.EasingDirection.In), {Size = UDim2.new(0, 0, 0, 0)})
		tw:Play()
		tw.Completed:Connect(function() ScreenGui:Destroy() end)
	end)

	-- CLASSIC FLOATING RENDERSTEPPED ANIMATION
	local originalBrandY = BrandContainer.Position.Y.Offset
	local originalPageTitleY = PageTitle.Position.Y.Offset

	RunService.RenderStepped:Connect(function()
		if not ScreenGui.Parent then return end
		local t = tick()
		local floatOffset1 = math.sin(t * 1.5) * 4
		local floatOffset2 = math.cos(t * 1.2) * 3
		BrandContainer.Position = UDim2.new(0, 0, 0, originalBrandY + floatOffset1)
		PageTitle.Position = UDim2.new(0, 0, 0, originalPageTitleY + floatOffset2)
	end)

	-- ==========================================
	-- BOOT SEQUENCE EXECUTION
	-- ==========================================
	task.spawn(function()
		local loadPhases = {
			{target = 25, text = "Injecting core modules...", time = 0.8},
			{target = 55, text = "Configuring aimbot environment...", time = 1.2},
			{target = 85, text = "Loading miscellaneous modules...", time = 1.0},
			{target = 100, text = "Establishing secure connection...", time = 0.6}
		}

		local currentPercent = 0
		for _, phase in ipairs(loadPhases) do
			LoaderStatus.Text = phase.text
			TweenService:Create(BarFill, TweenInfo.new(phase.time, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
				Size = UDim2.new(phase.target / 100, 0, 1, 0)
			}):Play()
			
			local steps = 20
			local waitTime = phase.time / steps
			local stepAmount = (phase.target - currentPercent) / steps
			
			for i = 1, steps do
				currentPercent = currentPercent + stepAmount
				LoaderPercent.Text = math.floor(currentPercent) .. "%"
				task.wait(waitTime)
			end
			currentPercent = phase.target
			LoaderPercent.Text = phase.target .. "%"
		end
		
		LoaderStatus.Text = "Welcome to Lun4r."
		task.wait(0.5)
		
		TweenService:Create(LoaderFrame, TweenInfo.new(0.4, Enum.EasingStyle.Back, Enum.EasingDirection.In), {
			Size = UDim2.new(0, 0, 0, 0)
		}):Play()
		task.wait(0.4)
		LoaderFrame:Destroy()
		
		GlowFrame.Visible = true
		TweenService:Create(GlowFrame, TweenInfo.new(0.6, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {
			Size = normalSize
		}):Play()
	end)

	-- Background Breathing Effect Loop
	task.spawn(function()
		while true do
			TweenService:Create(FloatGlow, TweenInfo.new(1.8, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut), {Thickness = 5, Transparency = 0.5}):Play()
			task.wait(1.8)
			TweenService:Create(FloatGlow, TweenInfo.new(1.8, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut), {Thickness = 2, Transparency = 0.2}):Play()
			task.wait(1.8)
		end
	end)
end)

if not Success then
	warn("Lun4r GUI Error: " .. tostring(Err))
end
