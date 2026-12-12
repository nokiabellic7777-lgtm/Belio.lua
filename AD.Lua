-- ============================================================
-- AD HUB V.7.7 — LOFFY UI EDITION + ÍCONO FLOTANTE "AD"
-- ============================================================

local TweenService = game:GetService("TweenService")
local UserInputService = game:GetService("UserInputService")
local RunService = game:GetService("RunService")
local Players = game:GetService("Players")
local player = Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")

local P = Players
local LP = player
local RS = RunService
local UIS = UserInputService

-- ============================================================
-- 🎨 TEMAS (Dark/Light) — con acento verde neón
-- ============================================================
local THEMES = {
	Dark = {
		Background = Color3.fromRGB(18, 14, 10),
		Sidebar = Color3.fromRGB(28, 22, 16),
		Text = Color3.fromRGB(235, 225, 205),
		TextSec = Color3.fromRGB(150, 135, 115),
		Accent = Color3.fromRGB(110, 170, 80),
		Line = Color3.fromRGB(45, 36, 28)
	},
	Light = {
		Background = Color3.fromRGB(240, 235, 225),
		Sidebar = Color3.fromRGB(225, 218, 205),
		Text = Color3.fromRGB(30, 25, 20),
		TextSec = Color3.fromRGB(90, 80, 70),
		Accent = Color3.fromRGB(60, 120, 50),
		Line = Color3.fromRGB(200, 190, 175)
	}
}

-- ============================================================
-- 🌍 IDIOMAS
-- ============================================================
local LANGS = {
	{Name = "English", Home = "Home", Settings = "Settings", Mode = "Mode: ", Lang = "Language: English", Welcome = "Welcome back, " .. player.DisplayName .. "!"},
	{Name = "Español", Home = "Inicio", Settings = "Ajustes", Mode = "Modo: ", Lang = "Idioma: Español", Welcome = "¡Bienvenido, " .. player.DisplayName .. "!"},
	{Name = "VietNamese", Home = "Trang chủ", Settings = "Cài đặt", Mode = "Chế độ: ", Lang = "Ngôn ngữ: Tiếng Việt", Welcome = "Chào mừng trở lại, " .. player.DisplayName .. "!"},
	{Name = "French", Home = "Accueil", Settings = "Paramètres", Mode = "Mode: ", Lang = "Langue: Français", Welcome = "Bon retour, " .. player.DisplayName .. "!"},
	{Name = "Japanese", Home = "ホーム", Settings = "設定", Mode = "モード: ", Lang = "言語: 日本語", Welcome = "おかえりなさい, " .. player.DisplayName .. "!"},
	{Name = "Korean", Home = "홈", Settings = "설정", Mode = "모드: ", Lang = "언어: 한국어", Welcome = "환영합니다, " .. player.DisplayName .. "!"},
	{Name = "Chinese", Home = "首页", Settings = "设置", Mode = "模式: ", Lang = "语言: 中文", Welcome = "欢迎回来, " .. player.DisplayName .. "!"},
	{Name = "German", Home = "Startseite", Settings = "Einstellungen", Mode = "Modus: ", Lang = "Sprache: Deutsch", Welcome = "Willkommen zurück!"},
	{Name = "Russian", Home = "Главная", Settings = "Настройки", Mode = "Режим: ", Lang = "Язык: Русский", Welcome = "С возвращением!"},
	{Name = "Portuguese", Home = "Início", Settings = "Ajustes", Mode = "Modo: ", Lang = "Idioma: Português", Welcome = "Bem-vindo!"},
	{Name = "Thai", Home = "หน้าหลัก", Settings = "การตั้งค่า", Mode = "โหมด: ", Lang = "ภาษา: ไทย", Welcome = "ยินดีต้อนรับกลับ!"},
	{Name = "Italian", Home = "Home", Settings = "Impostazioni", Mode = "Modalità: ", Lang = "Lingua: Italiano", Welcome = "Bentornato!"}
}

local currentTheme = "Dark"
local langIdx = 2
local tabBtns = {}

-- ============================================================
-- 🔔 NOTIFICACIONES
-- ============================================================
local notifyGui = Instance.new("ScreenGui", playerGui)
notifyGui.Name = "AdHubNotify"
notifyGui.ResetOnSpawn = false
notifyGui.DisplayOrder = 1000
local notifyHolder = Instance.new("Frame", notifyGui)
notifyHolder.Size = UDim2.new(0, 300, 1, 0)
notifyHolder.Position = UDim2.new(1, -310, 0, 0)
notifyHolder.BackgroundTransparency = 1
local notifyLayout = Instance.new("UIListLayout", notifyHolder)
notifyLayout.VerticalAlignment = Enum.VerticalAlignment.Bottom
notifyLayout.Padding = UDim.new(0, 5)

local function ShowNotify(title, text)
	local theme = THEMES[currentTheme]
	local f = Instance.new("Frame", notifyHolder)
	f.Size = UDim2.new(1, 0, 0, 70)
	f.BackgroundColor3 = theme.Sidebar
	f.BorderSizePixel = 0
	Instance.new("UICorner", f).CornerRadius = UDim.new(0, 8)
	local s = Instance.new("UIStroke", f)
	s.Color = theme.Accent
	s.Thickness = 2

	local t = Instance.new("TextLabel", f)
	t.Text = title
	t.Size = UDim2.new(1, -10, 0, 25)
	t.Position = UDim2.new(0, 5, 0, 5)
	t.TextColor3 = theme.Accent
	t.BackgroundTransparency = 1
	t.Font = Enum.Font.GothamBold
	t.TextXAlignment = Enum.TextXAlignment.Left
	t.TextSize = 13

	local d = Instance.new("TextLabel", f)
	d.Text = text
	d.Size = UDim2.new(1, -10, 0, 35)
	d.Position = UDim2.new(0, 5, 0, 30)
	d.TextColor3 = theme.Text
	d.BackgroundTransparency = 1
	d.Font = Enum.Font.Gotham
	d.TextWrapped = true
	d.TextXAlignment = Enum.TextXAlignment.Left
	d.TextSize = 11

	task.delay(6, function()
		TweenService:Create(f, TweenInfo.new(0.3), {BackgroundTransparency = 1}):Play()
		for _, child in ipairs(f:GetDescendants()) do
			if child:IsA("TextLabel") then
				TweenService:Create(child, TweenInfo.new(0.3), {TextTransparency = 1}):Play()
			end
		end
		task.wait(0.35)
		f:Destroy()
	end)
end

-- ============================================================
-- 🏔️ VARIABLES GLOBALES
-- ============================================================
local HB, ESP, FLY, FC, Sz, HL, SP, SPB = false, false, false, false, 4, {}, nil, false
local SPD_ON2 = false
local SPD_VAL = 16
local NOCLIP = false
local INFJUMP = false

local AIM = false
local AIM_SMOOTH = 0.25
local AIM_FOV = 90
local AIM_WALLCHECK = true
local AIM_TARGET = nil
local AIM_TEAM = true
local AIM_DEBUG = false
local AIM_FOV_VISIBLE = true
local AIM_BIND_NAME = "AdHubAimbotLock"

local IS_MOBILE = UIS.TouchEnabled and not UIS.MouseEnabled

local function esEnemigo(pl)
	if not pl or pl == LP then return false end
	local myTeam = LP.Team
	if myTeam == nil then return true end
	local suTeam = pl.Team
	if suTeam == nil then return true end
	return suTeam ~= myTeam
end

-- ============================================================
-- 🖼️ INTERFAZ LOFFY
-- ============================================================
local screenGui = Instance.new("ScreenGui", playerGui)
screenGui.Name = "ADHUB_LoffyUI"
screenGui.ResetOnSpawn = false
screenGui.IgnoreGuiInset = true
screenGui.DisplayOrder = 999

local mainFrame = Instance.new("Frame")
mainFrame.Name = "MainFrame"
mainFrame.Size = UDim2.new(0, 620, 0, 380)
mainFrame.Position = UDim2.new(0.5, 0, 0.5, 0)
mainFrame.AnchorPoint = Vector2.new(0.5, 0.5)
mainFrame.BackgroundColor3 = THEMES[currentTheme].Background
mainFrame.ClipsDescendants = true
mainFrame.BorderSizePixel = 0
mainFrame.Parent = screenGui
Instance.new("UICorner", mainFrame).CornerRadius = UDim.new(0, 12)
local uiStroke = Instance.new("UIStroke", mainFrame)
uiStroke.Thickness = 1.5
uiStroke.Color = THEMES[currentTheme].Line

-- Sidebar
local sidebar = Instance.new("Frame", mainFrame)
sidebar.Size = UDim2.new(0, 170, 1, 0)
sidebar.BackgroundColor3 = THEMES[currentTheme].Sidebar
sidebar.BorderSizePixel = 0
Instance.new("UICorner", sidebar).CornerRadius = UDim.new(0, 12)

local logo = Instance.new("TextLabel", sidebar)
logo.Text = "AD HUB V.7.7"
logo.Size = UDim2.new(1, 0, 0, 60)
logo.Font = Enum.Font.GothamBold
logo.TextSize = 16
logo.BackgroundTransparency = 1
logo.TextColor3 = THEMES[currentTheme].Accent

local logoSub = Instance.new("TextLabel", sidebar)
logoSub.Text = "🌲 SIERRA MÉXICO"
logoSub.Size = UDim2.new(1, 0, 0, 20)
logoSub.Position = UDim2.new(0, 0, 0, 40)
logoSub.Font = Enum.Font.GothamMedium
logoSub.TextSize = 10
logoSub.BackgroundTransparency = 1
logoSub.TextColor3 = THEMES[currentTheme].TextSec

local navList = Instance.new("Frame", sidebar)
navList.Size = UDim2.new(1, 0, 1, -100)
navList.Position = UDim2.new(0, 0, 0, 70)
navList.BackgroundTransparency = 1
local navLayout = Instance.new("UIListLayout", navList)
navLayout.HorizontalAlignment = Enum.HorizontalAlignment.Center
navLayout.Padding = UDim.new(0, 4)

-- Botón cerrar (X)
local closeBtn = Instance.new("TextButton", mainFrame)
closeBtn.Size = UDim2.new(0, 28, 0, 28)
closeBtn.Position = UDim2.new(1, -35, 0, 10)
closeBtn.BackgroundColor3 = Color3.fromRGB(255, 70, 70)
closeBtn.Text = "×"
closeBtn.TextColor3 = Color3.new(1, 1, 1)
closeBtn.Font = Enum.Font.GothamBold
closeBtn.TextSize = 20
closeBtn.BorderSizePixel = 0
Instance.new("UICorner", closeBtn).CornerRadius = UDim.new(0, 6)

-- Resize handle
local resizeHandle = Instance.new("ImageButton", mainFrame)
resizeHandle.Size = UDim2.new(0, 25, 0, 25)
resizeHandle.Position = UDim2.new(1, -25, 1, -25)
resizeHandle.BackgroundTransparency = 1
resizeHandle.Image = "rbxassetid://6031945395"
resizeHandle.ImageColor3 = THEMES[currentTheme].Accent
resizeHandle.ZIndex = 20

-- Drag & Resize
local dragging, resizing = false, false
local dragStart, startPos, startSize
mainFrame.InputBegan:Connect(function(input)
	if input.UserInputType == Enum.UserInputType.MouseButton1 and not resizing then
		dragging = true
		dragStart = input.Position
		startPos = mainFrame.Position
	end
end)
resizeHandle.InputBegan:Connect(function(input)
	if input.UserInputType == Enum.UserInputType.MouseButton1 then
		resizing = true
		dragStart = input.Position
		startSize = mainFrame.Size
		dragging = false
	end
end)
UserInputService.InputChanged:Connect(function(input)
	if input.UserInputType == Enum.UserInputType.MouseMovement then
		if dragging then
			local delta = input.Position - dragStart
			mainFrame.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + delta.X, startPos.Y.Scale, startPos.Y.Offset + delta.Y)
		elseif resizing then
			local delta = input.Position - dragStart
			mainFrame.Size = UDim2.new(0, math.max(400, startSize.X.Offset + delta.X), 0, math.max(300, startSize.Y.Offset + delta.Y))
		end
	end
end)
UserInputService.InputEnded:Connect(function(input)
	if input.UserInputType == Enum.UserInputType.MouseButton1 then
		dragging = false
		resizing = false
	end
end)

-- Content area
local contentArea = Instance.new("Frame", mainFrame)
contentArea.Size = UDim2.new(1, -185, 1, -60)
contentArea.Position = UDim2.new(0, 180, 0, 50)
contentArea.BackgroundTransparency = 1

local pages = {}
local function createPage(name)
	local p = Instance.new("ScrollingFrame", contentArea)
	p.Size = UDim2.new(1, 0, 1, 0)
	p.BackgroundTransparency = 1
	p.Visible = false
	p.ScrollBarThickness = 4
	p.ScrollBarImageColor3 = THEMES[currentTheme].Accent
	p.CanvasSize = UDim2.new(0, 0, 0, 0)
	p.AutomaticCanvasSize = Enum.AutomaticSize.Y
	pages[name] = p
	return p
end

-- ============================================================
-- 📄 CREAR PÁGINAS
-- ============================================================
local homePage = createPage("Home")
local settingsPage = createPage("Settings")
homePage.Visible = true

-- ============================================================
-- 🎴 TARJETAS
-- ============================================================
local function crearCard(parent, y, icon, titulo, subtitulo, colorAccent)
	local theme = THEMES[currentTheme]
	local card = Instance.new("Frame", parent)
	card.Size = UDim2.new(1, -10, 0, 64)
	card.Position = UDim2.new(0, 5, 0, y)
	card.BackgroundColor3 = theme.Sidebar
	card.BorderSizePixel = 0
	Instance.new("UICorner", card).CornerRadius = UDim.new(0, 8)
	local s = Instance.new("UIStroke", card)
	s.Color = colorAccent or theme.Accent
	s.Thickness = 1.5

	local ic = Instance.new("Frame", card)
	ic.Size = UDim2.new(0, 46, 0, 46)
	ic.Position = UDim2.new(0, 10, 0, 9)
	ic.BackgroundColor3 = theme.Background
	ic.BorderSizePixel = 0
	Instance.new("UICorner", ic).CornerRadius = UDim.new(0, 6)
	local icStroke = Instance.new("UIStroke", ic)
	icStroke.Color = colorAccent or theme.Accent
	icStroke.Thickness = 1.5
	local icTxt = Instance.new("TextLabel", ic)
	icTxt.Size = UDim2.new(1, 0, 1, 0)
	icTxt.BackgroundTransparency = 1
	icTxt.Text = icon
	icTxt.TextSize = 22
	icTxt.Font = Enum.Font.GothamBlack

	local tit = Instance.new("TextLabel", card)
	tit.Size = UDim2.new(1, -160, 0, 20)
	tit.Position = UDim2.new(0, 62, 0, 12)
	tit.BackgroundTransparency = 1
	tit.Text = titulo
	tit.TextColor3 = theme.Text
	tit.TextSize = 13
	tit.Font = Enum.Font.GothamBold
	tit.TextXAlignment = Enum.TextXAlignment.Left

	local sub = Instance.new("TextLabel", card)
	sub.Size = UDim2.new(1, -160, 0, 14)
	sub.Position = UDim2.new(0, 62, 0, 32)
	sub.BackgroundTransparency = 1
	sub.Text = subtitulo
	sub.TextColor3 = theme.TextSec
	sub.TextSize = 10
	sub.Font = Enum.Font.Gotham
	sub.TextXAlignment = Enum.TextXAlignment.Left

	local btn = Instance.new("TextButton", card)
	btn.Size = UDim2.new(0, 70, 0, 38)
	btn.Position = UDim2.new(1, -80, 0.5, -19)
	btn.BackgroundColor3 = theme.Background
	btn.BorderSizePixel = 0
	btn.Text = "OFF"
	btn.TextColor3 = theme.TextSec
	btn.TextSize = 11
	btn.Font = Enum.Font.GothamBold
	btn.AutoButtonColor = false
	Instance.new("UICorner", btn).CornerRadius = UDim.new(0, 6)
	local btnStroke = Instance.new("UIStroke", btn)
	btnStroke.Color = colorAccent or theme.Accent
	btnStroke.Thickness = 1.5

	return card, btn
end

local function tgCard(btn, on, accent)
	if on then
		btn.Text = "ON"
		btn.BackgroundColor3 = accent
		btn.TextColor3 = Color3.fromRGB(0, 0, 0)
	else
		btn.Text = "OFF"
		btn.BackgroundColor3 = THEMES[currentTheme].Background
		btn.TextColor3 = THEMES[currentTheme].TextSec
	end
end

-- ============================================================
-- 🌲 PÁGINA HOME: COMBATE
-- ============================================================
local yHome = 0

local cardHB, btnHB = crearCard(homePage, yHome, "🌲", "HITBOX", "Solo enemigos", Color3.fromRGB(195,90,55))
yHome = yHome + 72

local cardESP, btnESP = crearCard(homePage, yHome, "👁️", "ESP", "Solo enemigos", THEMES[currentTheme].Accent)
yHome = yHome + 72

local cardAIM, btnAIM = crearCard(homePage, yHome, "🎯", "AIMBOT", "Apunta al enemigo", Color3.fromRGB(195,90,55))
yHome = yHome + 72

local cardAIMCFG = Instance.new("TextButton", homePage)
cardAIMCFG.Size = UDim2.new(1, -10, 0, 32)
cardAIMCFG.Position = UDim2.new(0, 5, 0, yHome)
cardAIMCFG.BackgroundColor3 = THEMES[currentTheme].Background
cardAIMCFG.BorderSizePixel = 0
cardAIMCFG.Text = "⚙️ CONFIGURAR AIMBOT"
cardAIMCFG.TextColor3 = THEMES[currentTheme].Accent
cardAIMCFG.TextSize = 11
cardAIMCFG.Font = Enum.Font.GothamBold
cardAIMCFG.AutoButtonColor = false
Instance.new("UICorner", cardAIMCFG).CornerRadius = UDim.new(0, 6)
local cfgStroke = Instance.new("UIStroke", cardAIMCFG)
cfgStroke.Color = THEMES[currentTheme].Accent
cfgStroke.Thickness = 1.5
yHome = yHome + 40

local SL = Instance.new("TextLabel", homePage)
SL.Size = UDim2.new(1, -10, 0, 20)
SL.Position = UDim2.new(0, 5, 0, yHome)
SL.BackgroundTransparency = 1
SL.Text = "🌲 TAMAÑO DEL HITBOX: 4"
SL.TextColor3 = THEMES[currentTheme].Accent
SL.TextSize = 11
SL.Font = Enum.Font.GothamBold
SL.TextXAlignment = Enum.TextXAlignment.Left
yHome = yHome + 24

local SB = Instance.new("Frame", homePage)
SB.Size = UDim2.new(1, -10, 0, 8)
SB.Position = UDim2.new(0, 5, 0, yHome)
SB.BackgroundColor3 = THEMES[currentTheme].Background
SB.BorderSizePixel = 0
Instance.new("UICorner", SB).CornerRadius = UDim.new(1, 0)
local sbStroke = Instance.new("UIStroke", SB)
sbStroke.Color = THEMES[currentTheme].Line
sbStroke.Thickness = 1.5
yHome = yHome + 16

local SF = Instance.new("Frame", SB)
SF.Size = UDim2.new(0.35, 0, 1, 0)
SF.BackgroundColor3 = THEMES[currentTheme].Accent
SF.BorderSizePixel = 0
Instance.new("UICorner", SF).CornerRadius = UDim.new(1, 0)

local KNOB = Instance.new("Frame", SB)
KNOB.Size = UDim2.new(0, 20, 0, 20)
KNOB.Position = UDim2.new(0.35, -10, 0.5, -10)
KNOB.BackgroundColor3 = THEMES[currentTheme].Accent
KNOB.BorderSizePixel = 0
Instance.new("UICorner", KNOB).CornerRadius = UDim.new(1, 0)
local knobStroke = Instance.new("UIStroke", KNOB)
knobStroke.Color = Color3.fromRGB(255, 255, 255)
knobStroke.Thickness = 2

local ST = Instance.new("TextButton", SB)
ST.Size = UDim2.new(1, 0, 1, 0)
ST.BackgroundTransparency = 1
ST.Text = ""

yHome = yHome + 30

-- GUN MODS
local cardGM = Instance.new("Frame", homePage)
cardGM.Size = UDim2.new(1, -10, 0, 50)
cardGM.Position = UDim2.new(0, 5, 0, yHome)
cardGM.BackgroundColor3 = THEMES[currentTheme].Sidebar
cardGM.BorderSizePixel = 0
Instance.new("UICorner", cardGM).CornerRadius = UDim.new(0, 8)
local gmStroke = Instance.new("UIStroke", cardGM)
gmStroke.Color = Color3.fromRGB(215,170,80)
gmStroke.Thickness = 1.5
local gmIcon = Instance.new("Frame", cardGM)
gmIcon.Size = UDim2.new(0, 34, 0, 34)
gmIcon.Position = UDim2.new(0, 10, 0, 8)
gmIcon.BackgroundColor3 = THEMES[currentTheme].Background
gmIcon.BorderSizePixel = 0
Instance.new("UICorner", gmIcon).CornerRadius = UDim.new(0, 6)
local gmIconStroke = Instance.new("UIStroke", gmIcon)
gmIconStroke.Color = Color3.fromRGB(215,170,80)
gmIconStroke.Thickness = 1.5
local gmIconTxt = Instance.new("TextLabel", gmIcon)
gmIconTxt.Size = UDim2.new(1, 0, 1, 0)
gmIconTxt.BackgroundTransparency = 1
gmIconTxt.Text = "🔫"
gmIconTxt.TextSize = 18
gmIconTxt.Font = Enum.Font.GothamBlack
local gmTit = Instance.new("TextLabel", cardGM)
gmTit.Size = UDim2.new(1, -160, 0, 16)
gmTit.Position = UDim2.new(0, 52, 0, 8)
gmTit.BackgroundTransparency = 1
gmTit.Text = "GUN MODS"
gmTit.TextColor3 = THEMES[currentTheme].Text
gmTit.TextSize = 12
gmTit.Font = Enum.Font.GothamBold
gmTit.TextXAlignment = Enum.TextXAlignment.Left
local gmSub = Instance.new("TextLabel", cardGM)
gmSub.Size = UDim2.new(1, -160, 0, 12)
gmSub.Position = UDim2.new(0, 52, 0, 24)
gmSub.BackgroundTransparency = 1
gmSub.Text = "Rapid Fire / Ammo / Remote Spam"
gmSub.TextColor3 = THEMES[currentTheme].TextSec
gmSub.TextSize = 9
gmSub.Font = Enum.Font.Gotham
gmSub.TextXAlignment = Enum.TextXAlignment.Left
local btnGM = Instance.new("TextButton", cardGM)
btnGM.Size = UDim2.new(0, 80, 0, 32)
btnGM.Position = UDim2.new(1, -90, 0.5, -16)
btnGM.BackgroundColor3 = THEMES[currentTheme].Background
btnGM.BorderSizePixel = 0
btnGM.Text = "ABRIR"
btnGM.TextColor3 = Color3.fromRGB(215,170,80)
btnGM.TextSize = 10
btnGM.Font = Enum.Font.GothamBold
btnGM.AutoButtonColor = false
Instance.new("UICorner", btnGM).CornerRadius = UDim.new(0, 6)
local btnGMStroke = Instance.new("UIStroke", btnGM)
btnGMStroke.Color = Color3.fromRGB(215,170,80)
btnGMStroke.Thickness = 1.5
yHome = yHome + 60

homePage.CanvasSize = UDim2.new(0, 0, 0, yHome + 20)

-- ============================================================
-- 🌲 PÁGINA SETTINGS: MOVIL + CONFIG
-- ============================================================
local ySet = 0

local cardFLY, btnFLY = crearCard(settingsPage, ySet, "✈️", "FLY", "Vuela por el mapa", THEMES[currentTheme].Accent)
ySet = ySet + 72

local cardFC, btnFC = crearCard(settingsPage, ySet, "🚗", "FLY CAR", "Vuela tu vehículo", THEMES[currentTheme].Accent)
ySet = ySet + 72

local cardSPD, btnSPD = crearCard(settingsPage, ySet, "🐱", "SPEED GATITO", "Ajusta velocidad", Color3.fromRGB(215,170,80))
ySet = ySet + 72

local cardNOCLIP, btnNOCLIP = crearCard(settingsPage, ySet, "👻", "NOCLIP", "Atraviesa paredes", THEMES[currentTheme].Accent)
ySet = ySet + 72

local cardINF, btnINF = crearCard(settingsPage, ySet, "💨", "INFINITE JUMP", "Salta en el aire", THEMES[currentTheme].Accent)
ySet = ySet + 72

local cardSP, btnSP = crearCard(settingsPage, ySet, "⛺", "SPAWN POINT", "Guarda tu posición", Color3.fromRGB(215,170,80))
ySet = ySet + 72

local infoFrame = Instance.new("Frame", settingsPage)
infoFrame.Size = UDim2.new(1, -10, 0, 140)
infoFrame.Position = UDim2.new(0, 5, 0, ySet)
infoFrame.BackgroundColor3 = THEMES[currentTheme].Background
infoFrame.BorderSizePixel = 0
Instance.new("UICorner", infoFrame).CornerRadius = UDim.new(0, 8)
local infoStroke = Instance.new("UIStroke", infoFrame)
infoStroke.Color = THEMES[currentTheme].Line
infoStroke.Thickness = 1
local infoTxt = Instance.new("TextLabel", infoFrame)
infoTxt.Size = UDim2.new(1, -16, 1, -16)
infoTxt.Position = UDim2.new(0, 8, 0, 8)
infoTxt.BackgroundTransparency = 1
infoTxt.Text = "[ INFO DEL SISTEMA ]\n\n• ESP solo detecta ENEMIGOS\n• Hitbox solo a ENEMIGOS\n• Aimbot solo a ENEMIGOS\n• Tecla E = Aim (mantener)\n• WASD / joystick para moverte\n• Space/Ctrl para Fly\n• Noclip: atraviesa paredes\n• Infinite Jump: salta en el aire\n\n[!] Fly + Speed NO funcionan juntos"
infoTxt.TextColor3 = THEMES[currentTheme].TextSec
infoTxt.TextSize = 9
infoTxt.Font = Enum.Font.Gotham
infoTxt.TextWrapped = true
infoTxt.TextYAlignment = Enum.TextYAlignment.Top
infoTxt.TextXAlignment = Enum.TextXAlignment.Left
ySet = ySet + 150

local closeBtn2 = Instance.new("TextButton", settingsPage)
closeBtn2.Size = UDim2.new(1, -10, 0, 40)
closeBtn2.Position = UDim2.new(0, 5, 0, ySet)
closeBtn2.BackgroundColor3 = Color3.fromRGB(130,55,35)
closeBtn2.BorderSizePixel = 0
closeBtn2.Text = "🌲 CERRAR AD HUB V.7.7 🌲"
closeBtn2.TextColor3 = Color3.fromRGB(255, 255, 255)
closeBtn2.TextSize = 12
closeBtn2.Font = Enum.Font.GothamBold
closeBtn2.AutoButtonColor = false
Instance.new("UICorner", closeBtn2).CornerRadius = UDim.new(0, 8)
local closeStroke = Instance.new("UIStroke", closeBtn2)
closeStroke.Color = Color3.fromRGB(195,90,55)
closeStroke.Thickness = 2
ySet = ySet + 50
settingsPage.CanvasSize = UDim2.new(0, 0, 0, ySet + 20)

-- ============================================================
-- 🔘 NAV TABS
-- ============================================================
local function addTab(name, display)
	local btn = Instance.new("TextButton", navList)
	btn.Size = UDim2.new(0.9, 0, 0, 40)
	btn.BackgroundTransparency = 1
	btn.Text = display
	btn.Font = Enum.Font.GothamBold
	btn.TextColor3 = THEMES[currentTheme].TextSec
	btn.TextSize = 13
	btn.AutoButtonColor = false
	tabBtns[name] = btn
	btn.MouseButton1Click:Connect(function()
		for _, pg in pairs(pages) do pg.Visible = false end
		pages[name].Visible = true
		for n, b in pairs(tabBtns) do
			b.TextColor3 = (n == name) and THEMES[currentTheme].Accent or THEMES[currentTheme].TextSec
		end
	end)
end

addTab("Home", "🌲 COMBATE")
addTab("Settings", "⚙️ CONFIG")

-- ============================================================
-- 🚀 LÓGICA: FLY
-- ============================================================
local LV, AO, CN
local JV = Vector2.zero
local JS = 110*1.7
local KS = 46*1.7
local JR = 46*1.7
local J = Instance.new("Frame", screenGui)
J.Size = UDim2.new(0, JS, 0, JS)
J.Position = UDim2.new(0, 20, 1, -(JS+20))
J.BackgroundColor3 = THEMES[currentTheme].Sidebar
J.BorderSizePixel = 0
J.Visible = false
J.Active = true
J.ZIndex = 60
Instance.new("UICorner", J).CornerRadius = UDim.new(1, 0)
local jStroke = Instance.new("UIStroke", J)
jStroke.Color = THEMES[currentTheme].Accent
jStroke.Thickness = 2.5

local K = Instance.new("Frame", J)
K.Size = UDim2.new(0, KS, 0, KS)
K.Position = UDim2.new(0.5, -KS/2, 0.5, -KS/2)
K.BackgroundColor3 = THEMES[currentTheme].Accent
K.BorderSizePixel = 0
K.ZIndex = 61
Instance.new("UICorner", K).CornerRadius = UDim.new(1, 0)
local kStroke = Instance.new("UIStroke", K)
kStroke.Color = THEMES[currentTheme].Accent
kStroke.Thickness = 2.5

local function ju(i)
	local c = J.AbsolutePosition + J.AbsoluteSize/2
	local d = Vector2.new(i.Position.X, i.Position.Y) - c
	if d.Magnitude > JR then d = d.Unit * JR end
	JV = d / JR
	K.Position = UDim2.new(0.5, -KS/2 + d.X, 0.5, -KS/2 + d.Y)
end
J.InputBegan:Connect(function(i) if i.UserInputType == Enum.UserInputType.Touch or i.UserInputType == Enum.UserInputType.MouseButton1 then ju(i) end end)
J.InputEnded:Connect(function(i) if i.UserInputType == Enum.UserInputType.Touch or i.UserInputType == Enum.UserInputType.MouseButton1 then JV = Vector2.zero K.Position = UDim2.new(0.5, -KS/2, 0.5, -KS/2) end end)

local function stopFly()
	FLY, FC = false, false
	J.Visible = false
	if LV then LV:Destroy() LV = nil end
	if AO then AO:Destroy() AO = nil end
	if CN then CN:Disconnect() CN = nil end
	JV = Vector2.zero
	K.Position = UDim2.new(0.5, -KS/2, 0.5, -KS/2)
end

local function goFly(rt, spd)
	stopFly()
	if not rt then return false end
	LV = Instance.new("LinearVelocity", rt)
	LV.MaxForce = math.huge
	LV.VectorVelocity = Vector3.zero
	LV.RelativeTo = Enum.ActuatorRelativeTo.World
	LV.Attachment0 = Instance.new("Attachment", rt)
	AO = Instance.new("AlignOrientation", rt)
	AO.MaxTorque = math.huge
	AO.MaxAngularVelocity = 1000
	AO.Responsiveness = 50
	AO.RigidityEnabled = true
	AO.Mode = Enum.OrientationAlignmentMode.OneAttachment
	AO.CFrame = rt.CFrame
	J.Visible = true
	CN = RS.RenderStepped:Connect(function()
		if not rt.Parent then stopFly() return end
		local cam2 = workspace.CurrentCamera
		local v = Vector3.zero
		if UIS:IsKeyDown(Enum.KeyCode.W) then v += cam2.CFrame.LookVector end
		if UIS:IsKeyDown(Enum.KeyCode.S) then v -= cam2.CFrame.LookVector end
		if UIS:IsKeyDown(Enum.KeyCode.A) then v -= cam2.CFrame.RightVector end
		if UIS:IsKeyDown(Enum.KeyCode.D) then v += cam2.CFrame.RightVector end
		if UIS:IsKeyDown(Enum.KeyCode.Space) then v += Vector3.new(0,1,0) end
		if UIS:IsKeyDown(Enum.KeyCode.LeftControl) then v -= Vector3.new(0,1,0) end
		v += cam2.CFrame.LookVector * (-JV.Y) + cam2.CFrame.RightVector * (JV.X)
		LV.VectorVelocity = v.Magnitude > 0 and v.Unit * spd or Vector3.zero
		AO.CFrame = cam2.CFrame
	end)
	return true
end

-- ============================================================
-- 🐱 SPEED
-- ============================================================
local SG = nil
local LV_S, CN_S = nil, nil
local function stopSpeed()
	if LV_S then LV_S:Destroy() LV_S = nil end
	if CN_S then CN_S:Disconnect() CN_S = nil end
end
local function startSpeed()
	stopSpeed()
	local c = LP.Character
	if not c then return end
	local hrp = c:FindFirstChild("HumanoidRootPart")
	local h = c:FindFirstChildOfClass("Humanoid")
	if not hrp or not h then return end
	LV_S = Instance.new("LinearVelocity", hrp)
	LV_S.MaxForce = math.huge
	LV_S.VectorVelocity = Vector3.zero
	LV_S.RelativeTo = Enum.ActuatorRelativeTo.World
	LV_S.Attachment0 = Instance.new("Attachment", hrp)
	CN_S = RS.RenderStepped:Connect(function()
		if not hrp.Parent or not h.Parent then stopSpeed() return end
		if not SPD_ON2 then return end
		if h.WalkSpeed ~= SPD_VAL then h.WalkSpeed = SPD_VAL end
		local cam2 = workspace.CurrentCamera
		local moveDir = Vector3.zero
		if UIS:IsKeyDown(Enum.KeyCode.W) then moveDir += cam2.CFrame.LookVector end
		if UIS:IsKeyDown(Enum.KeyCode.S) then moveDir -= cam2.CFrame.LookVector end
		if UIS:IsKeyDown(Enum.KeyCode.A) then moveDir -= cam2.CFrame.RightVector end
		if UIS:IsKeyDown(Enum.KeyCode.D) then moveDir += cam2.CFrame.RightVector end
		moveDir += cam2.CFrame.LookVector * (-JV.Y) + cam2.CFrame.RightVector * (JV.X)
		local horizontal = Vector3.new(moveDir.X, 0, moveDir.Z)
		if horizontal.Magnitude > 0.1 then
			if not LV_S or not LV_S.Parent then
				LV_S = Instance.new("LinearVelocity", hrp)
				LV_S.MaxForce = math.huge
				LV_S.RelativeTo = Enum.ActuatorRelativeTo.World
				LV_S.Attachment0 = Instance.new("Attachment", hrp)
			end
			LV_S.VectorVelocity = horizontal.Unit * SPD_VAL
		else
			if LV_S then LV_S:Destroy() LV_S = nil end
		end
	end)
end
local function aplicarSpeed()
	local c = LP.Character
	if not c then return end
	local h = c:FindFirstChildOfClass("Humanoid")
	if not h then return end
	if SPD_ON2 then h.WalkSpeed = SPD_VAL startSpeed()
	else h.WalkSpeed = 16 stopSpeed() end
end

-- ============================================================
-- 🐱 GUI SPEED
-- ============================================================
local function crearSpeedGUI()
	if SG then SG:Destroy() SG = nil end
	SG = Instance.new("Frame", screenGui)
	SG.Size = UDim2.new(0, 300, 0, 190)
	SG.Position = UDim2.new(0.5, -150, 0.3, -95)
	SG.BackgroundColor3 = THEMES[currentTheme].Sidebar
	SG.BorderSizePixel = 0
	SG.Active = true
	SG.Draggable = true
	SG.ZIndex = 70
	Instance.new("UICorner", SG).CornerRadius = UDim.new(0, 12)
	local sgStroke = Instance.new("UIStroke", SG)
	sgStroke.Color = THEMES[currentTheme].Accent
	sgStroke.Thickness = 2.5

	local sgTitle = Instance.new("TextLabel", SG)
	sgTitle.Size = UDim2.new(1, 0, 0, 36)
	sgTitle.BackgroundTransparency = 1
	sgTitle.Text = "🐱 SPEED GATITO 🐱"
	sgTitle.TextColor3 = THEMES[currentTheme].Accent
	sgTitle.TextSize = 15
	sgTitle.Font = Enum.Font.GothamBold
	sgTitle.ZIndex = 71

	local SV = Instance.new("TextLabel", SG)
	SV.Size = UDim2.new(1, 0, 0, 22)
	SV.Position = UDim2.new(0, 0, 0, 52)
	SV.BackgroundTransparency = 1
	SV.Text = "⚡ VELOCIDAD: " .. SPD_VAL
	SV.TextColor3 = Color3.fromRGB(215,170,80)
	SV.TextSize = 13
	SV.Font = Enum.Font.GothamBold
	SV.ZIndex = 71

	local SB3 = Instance.new("Frame", SG)
	SB3.Size = UDim2.new(0, 240, 0, 10)
	SB3.Position = UDim2.new(0.5, -120, 0, 86)
	SB3.BackgroundColor3 = THEMES[currentTheme].Background
	SB3.BorderSizePixel = 0
	SB3.ZIndex = 71
	Instance.new("UICorner", SB3).CornerRadius = UDim.new(1, 0)
	local sb3Stroke = Instance.new("UIStroke", SB3)
	sb3Stroke.Color = THEMES[currentTheme].Line
	sb3Stroke.Thickness = 1.5

	local SF3 = Instance.new("Frame", SB3)
	SF3.Size = UDim2.new((SPD_VAL-16)/34, 0, 1, 0)
	SF3.BackgroundColor3 = THEMES[currentTheme].Accent
	SF3.BorderSizePixel = 0
	SF3.ZIndex = 72
	Instance.new("UICorner", SF3).CornerRadius = UDim.new(1, 0)

	local KNOB3 = Instance.new("Frame", SB3)
	KNOB3.Size = UDim2.new(0, 22, 0, 22)
	KNOB3.Position = UDim2.new((SPD_VAL-16)/34, -11, 0.5, -11)
	KNOB3.BackgroundColor3 = THEMES[currentTheme].Accent
	KNOB3.BorderSizePixel = 0
	KNOB3.ZIndex = 73
	Instance.new("UICorner", KNOB3).CornerRadius = UDim.new(1, 0)
	local knob3Stroke = Instance.new("UIStroke", KNOB3)
	knob3Stroke.Color = Color3.fromRGB(255,255,255)
	knob3Stroke.Thickness = 2

	local AB = Instance.new("TextButton", SG)
	AB.Size = UDim2.new(0, 220, 0, 36)
	AB.Position = UDim2.new(0.5, -110, 0, 120)
	AB.BackgroundColor3 = SPD_ON2 and THEMES[currentTheme].Accent or THEMES[currentTheme].Background
	AB.BorderSizePixel = 0
	AB.Text = SPD_ON2 and "🐱 GATITO: ON" or "🐱 GATITO: OFF"
	AB.TextColor3 = SPD_ON2 and Color3.fromRGB(0,0,0) or THEMES[currentTheme].TextSec
	AB.TextSize = 12
	AB.Font = Enum.Font.GothamBold
	AB.AutoButtonColor = false
	AB.ZIndex = 71
	Instance.new("UICorner", AB).CornerRadius = UDim.new(0, 8)
	local abStroke = Instance.new("UIStroke", AB)
	abStroke.Color = THEMES[currentTheme].Accent
	abStroke.Thickness = 1.5

	local XB = Instance.new("TextButton", SG)
	XB.Size = UDim2.new(0, 40, 0, 30)
	XB.Position = UDim2.new(1, -48, 0, 4)
	XB.BackgroundColor3 = Color3.fromRGB(130,55,35)
	XB.BorderSizePixel = 0
	XB.Text = "✖"
	XB.TextColor3 = Color3.fromRGB(255,255,255)
	XB.TextSize = 12
	XB.Font = Enum.Font.GothamBold
	XB.AutoButtonColor = false
	XB.ZIndex = 71
	Instance.new("UICorner", XB).CornerRadius = UDim.new(0, 6)
	local xbStroke = Instance.new("UIStroke", XB)
	xbStroke.Color = Color3.fromRGB(195,90,55)
	xbStroke.Thickness = 1
	XB.MouseButton1Click:Connect(function() SG:Destroy() SG = nil end)

	local dg3 = false
	local function su3(i)
		local p = math.clamp((i.Position.X - SB3.AbsolutePosition.X) / SB3.AbsoluteSize.X, 0, 1)
		SF3.Size = UDim2.new(p, 0, 1, 0)
		KNOB3.Position = UDim2.new(p, -11, 0.5, -11)
		SPD_VAL = math.floor(16 + p*34)
		SV.Text = "⚡ VELOCIDAD: " .. SPD_VAL
		if SPD_ON2 then
			local c = LP.Character
			if c then
				local h = c:FindFirstChildOfClass("Humanoid")
				if h then h.WalkSpeed = SPD_VAL end
			end
		end
	end
	SB3.InputBegan:Connect(function(i) if i.UserInputType.Name:find("Mouse") or i.UserInputType == Enum.UserInputType.Touch then dg3 = true su3(i) end end)
	SB3.InputEnded:Connect(function(i) if i.UserInputType.Name:find("Mouse") or i.UserInputType == Enum.UserInputType.Touch then dg3 = false end end)
	UIS.InputChanged:Connect(function(i) if dg3 then su3(i) end end)

	AB.MouseButton1Click:Connect(function()
		SPD_ON2 = not SPD_ON2
		if SPD_ON2 then
			AB.Text = "🐱 GATITO: ON"
			AB.BackgroundColor3 = THEMES[currentTheme].Accent
			AB.TextColor3 = Color3.fromRGB(0,0,0)
			aplicarSpeed()
		else
			AB.Text = "🐱 GATITO: OFF"
			AB.BackgroundColor3 = THEMES[currentTheme].Background
			AB.TextColor3 = THEMES[currentTheme].TextSec
			aplicarSpeed()
		end
	end)
end

-- ============================================================
-- 🎯 AIMBOT
-- ============================================================
local cam = workspace.CurrentCamera
local FOV_FRAME = nil
local FOV_STROKE = nil

local function crearFOVFrame()
	if FOV_FRAME then FOV_FRAME:Destroy() FOV_FRAME = nil end
	if FOV_STROKE then FOV_STROKE:Destroy() FOV_STROKE = nil end
	FOV_FRAME = Instance.new("Frame", screenGui)
	FOV_FRAME.Size = UDim2.new(0, AIM_FOV*2, 0, AIM_FOV*2)
	FOV_FRAME.Position = UDim2.new(0.5, -AIM_FOV, 0.5, -AIM_FOV)
	FOV_FRAME.BackgroundTransparency = 1
	FOV_FRAME.BorderSizePixel = 0
	FOV_FRAME.Visible = false
	FOV_FRAME.ZIndex = 5
	Instance.new("UICorner", FOV_FRAME).CornerRadius = UDim.new(1, 0)
	FOV_STROKE = Instance.new("UIStroke", FOV_FRAME)
	FOV_STROKE.Color = Color3.fromRGB(195,90,55)
	FOV_STROKE.Thickness = 2
	FOV_STROKE.Transparency = 0.4
	FOV_STROKE.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
end

local function updateFOVVisual()
	if not FOV_FRAME then return end
	local size = AIM_FOV * 2
	FOV_FRAME.Size = UDim2.new(0, size, 0, size)
	FOV_FRAME.Position = UDim2.new(0.5, -AIM_FOV, 0.5, -AIM_FOV)
	FOV_FRAME.Visible = AIM and AIM_FOV_VISIBLE
end

local function getEnemigos()
	local lista = {}
	local myChar = LP.Character
	for _, pl in ipairs(P:GetPlayers()) do
		if pl ~= LP and pl.Character then
			local hrp = pl.Character:FindFirstChild("HumanoidRootPart")
			local hum = pl.Character:FindFirstChildOfClass("Humanoid")
			if hrp and hum and hum.Health > 0 then
				if not AIM_TEAM or esEnemigo(pl) then
					local screenPos, onScreen = cam:WorldToViewportPoint(hrp.Position)
					if onScreen and screenPos.Z > 0 then
						local center = Vector2.new(cam.ViewportSize.X/2, cam.ViewportSize.Y/2)
						local dist = (Vector2.new(screenPos.X, screenPos.Y) - center).Magnitude
						if dist <= AIM_FOV then
							local visible = true
							if AIM_WALLCHECK then
								local rayParams = RaycastParams.new()
								local filtros = {cam}
								if myChar then table.insert(filtros, myChar) end
								if pl.Character then table.insert(filtros, pl.Character) end
								rayParams.FilterDescendantsInstances = filtros
								rayParams.FilterType = Enum.RaycastFilterType.Exclude
								local dir = hrp.Position - cam.CFrame.Position
								local result = workspace:Raycast(cam.CFrame.Position, dir, rayParams)
								if result and result.Instance then visible = false end
							end
							if visible then
								table.insert(lista, {pl = pl, hrp = hrp, dist = dist})
							end
						end
					end
				end
			end
		end
	end
	table.sort(lista, function(a, b) return a.dist < b.dist end)
	return lista
end

local function aimLoop()
	if not AIM then return end
	if not LP.Character then return end
	local enemigos = getEnemigos()
	if #enemigos == 0 then AIM_TARGET = nil return end
	AIM_TARGET = enemigos[1]
	local alpha = math.clamp(1 - AIM_SMOOTH, 0.05, 1)
	local targetCF = CFrame.new(cam.CFrame.Position, AIM_TARGET.hrp.Position)
	cam.CFrame = cam.CFrame:Lerp(targetCF, alpha)
	if AIM_DEBUG then print("[AIM] target:", AIM_TARGET.pl.Name, "dist:", math.floor(AIM_TARGET.dist)) end
end

local function stopAim()
	AIM = false
	AIM_TARGET = nil
	pcall(function() RS:UnbindFromRenderStep(AIM_BIND_NAME) end)
	if FOV_FRAME then FOV_FRAME.Visible = false end
	if AIM_DEBUG then print("[AIM] STOPPED") end
end

local function startAim()
	stopAim()
	crearFOVFrame()
	AIM = true
	updateFOVVisual()
	pcall(function() RS:UnbindFromRenderStep(AIM_BIND_NAME) end)
	RS:BindToRenderStep(AIM_BIND_NAME, Enum.RenderPriority.Camera.Value + 1, aimLoop)
	if AIM_DEBUG then print("[AIM] STARTED") end
end

-- ============================================================
-- 🎯 AIMBOT CONFIG GUI
-- ============================================================
local AIM_GUI = nil
local function crearAimGUI()
	if AIM_GUI then AIM_GUI:Destroy() AIM_GUI = nil end
	AIM_GUI = Instance.new("Frame", screenGui)
	AIM_GUI.Size = UDim2.new(0, 300, 0, 320)
	AIM_GUI.Position = UDim2.new(0.5, -150, 0.2, -160)
	AIM_GUI.BackgroundColor3 = THEMES[currentTheme].Sidebar
	AIM_GUI.BorderSizePixel = 0
	AIM_GUI.Active = true
	AIM_GUI.Draggable = true
	AIM_GUI.ZIndex = 80
	Instance.new("UICorner", AIM_GUI).CornerRadius = UDim.new(0, 12)
	local agStroke = Instance.new("UIStroke", AIM_GUI)
	agStroke.Color = Color3.fromRGB(195,90,55)
	agStroke.Thickness = 2.5

	local agTitle = Instance.new("TextLabel", AIM_GUI)
	agTitle.Size = UDim2.new(1, 0, 0, 36)
	agTitle.BackgroundTransparency = 1
	agTitle.Text = "🎯 AIMBOT CONFIG 🎯"
	agTitle.TextColor3 = Color3.fromRGB(195,90,55)
	agTitle.TextSize = 15
	agTitle.Font = Enum.Font.GothamBold
	agTitle.ZIndex = 81

	local XB2 = Instance.new("TextButton", AIM_GUI)
	XB2.Size = UDim2.new(0, 40, 0, 30)
	XB2.Position = UDim2.new(1, -48, 0, 4)
	XB2.BackgroundColor3 = Color3.fromRGB(130,55,35)
	XB2.BorderSizePixel = 0
	XB2.Text = "✖"
	XB2.TextColor3 = Color3.fromRGB(255,255,255)
	XB2.TextSize = 12
	XB2.Font = Enum.Font.GothamBold
	XB2.AutoButtonColor = false
	XB2.ZIndex = 81
	Instance.new("UICorner", XB2).CornerRadius = UDim.new(0, 6)
	local xb2Stroke = Instance.new("UIStroke", XB2)
	xb2Stroke.Color = Color3.fromRGB(195,90,55)
	xb2Stroke.Thickness = 1
	XB2.MouseButton1Click:Connect(function() AIM_GUI:Destroy() AIM_GUI = nil end)

	local dbgBtn = Instance.new("TextButton", AIM_GUI)
	dbgBtn.Size = UDim2.new(1, -20, 0, 28)
	dbgBtn.Position = UDim2.new(0, 10, 0, 42)
	dbgBtn.BackgroundColor3 = AIM_DEBUG and THEMES[currentTheme].Accent or THEMES[currentTheme].Background
	dbgBtn.BorderSizePixel = 0
	dbgBtn.Text = AIM_DEBUG and "🐞 DEBUG: ON" or "🐞 DEBUG: OFF"
	dbgBtn.TextColor3 = AIM_DEBUG and Color3.fromRGB(0,0,0) or THEMES[currentTheme].TextSec
	dbgBtn.TextSize = 11
	dbgBtn.Font = Enum.Font.GothamBold
	dbgBtn.AutoButtonColor = false
	dbgBtn.ZIndex = 81
	Instance.new("UICorner", dbgBtn).CornerRadius = UDim.new(0, 6)
	local dbgStroke = Instance.new("UIStroke", dbgBtn)
	dbgStroke.Color = THEMES[currentTheme].Accent
	dbgStroke.Thickness = 1.5
	dbgBtn.MouseButton1Click:Connect(function()
		AIM_DEBUG = not AIM_DEBUG
		if AIM_DEBUG then
			dbgBtn.Text = "🐞 DEBUG: ON"
			dbgBtn.BackgroundColor3 = THEMES[currentTheme].Accent
			dbgBtn.TextColor3 = Color3.fromRGB(0,0,0)
		else
			dbgBtn.Text = "🐞 DEBUG: OFF"
			dbgBtn.BackgroundColor3 = THEMES[currentTheme].Background
			dbgBtn.TextColor3 = THEMES[currentTheme].TextSec
		end
	end)

	local fovLabel = Instance.new("TextLabel", AIM_GUI)
	fovLabel.Size = UDim2.new(1, 0, 0, 20)
	fovLabel.Position = UDim2.new(0, 10, 0, 78)
	fovLabel.BackgroundTransparency = 1
	fovLabel.Text = "🎯 FOV: " .. AIM_FOV
	fovLabel.TextColor3 = Color3.fromRGB(215,170,80)
	fovLabel.TextSize = 12
	fovLabel.Font = Enum.Font.GothamBold
	fovLabel.TextXAlignment = Enum.TextXAlignment.Left
	fovLabel.ZIndex = 81

	local fovBG = Instance.new("Frame", AIM_GUI)
	fovBG.Size = UDim2.new(1, -20, 0, 8)
	fovBG.Position = UDim2.new(0, 10, 0, 102)
	fovBG.BackgroundColor3 = THEMES[currentTheme].Background
	fovBG.BorderSizePixel = 0
	fovBG.ZIndex = 81
	Instance.new("UICorner", fovBG).CornerRadius = UDim.new(1, 0)
	local fovBgStroke = Instance.new("UIStroke", fovBG)
	fovBgStroke.Color = THEMES[currentTheme].Line
	fovBgStroke.Thickness = 1.5

	local fovFill = Instance.new("Frame", fovBG)
	fovFill.Size = UDim2.new((AIM_FOV-10)/80, 0, 1, 0)
	fovFill.BackgroundColor3 = Color3.fromRGB(195,90,55)
	fovFill.BorderSizePixel = 0
	fovFill.ZIndex = 82
	Instance.new("UICorner", fovFill).CornerRadius = UDim.new(1, 0)

	local fovKnob = Instance.new("Frame", fovBG)
	fovKnob.Size = UDim2.new(0, 18, 0, 18)
	fovKnob.Position = UDim2.new((AIM_FOV-10)/80, -9, 0.5, -9)
	fovKnob.BackgroundColor3 = Color3.fromRGB(195,90,55)
	fovKnob.BorderSizePixel = 0
	fovKnob.ZIndex = 83
	Instance.new("UICorner", fovKnob).CornerRadius = UDim.new(1, 0)
	local fovKnobStroke = Instance.new("UIStroke", fovKnob)
	fovKnobStroke.Color = Color3.fromRGB(255,255,255)
	fovKnobStroke.Thickness = 2

	local fovDrag = false
	local function updateFov(i)
		local p = math.clamp((i.Position.X - fovBG.AbsolutePosition.X) / fovBG.AbsoluteSize.X, 0, 1)
		AIM_FOV = math.floor(10 + p*80)
		fovFill.Size = UDim2.new(p, 0, 1, 0)
		fovKnob.Position = UDim2.new(p, -9, 0.5, -9)
		fovLabel.Text = "🎯 FOV: " .. AIM_FOV
		updateFOVVisual()
	end
	fovBG.InputBegan:Connect(function(i) if i.UserInputType.Name:find("Mouse") or i.UserInputType == Enum.UserInputType.Touch then fovDrag = true updateFov(i) end end)
	fovBG.InputEnded:Connect(function(i) if i.UserInputType.Name:find("Mouse") or i.UserInputType == Enum.UserInputType.Touch then fovDrag = false end end)
	UIS.InputChanged:Connect(function(i) if fovDrag then updateFov(i) end end)

	local smLabel = Instance.new("TextLabel", AIM_GUI)
	smLabel.Size = UDim2.new(1, 0, 0, 20)
	smLabel.Position = UDim2.new(0, 10, 0, 128)
	smLabel.BackgroundTransparency = 1
	smLabel.Text = string.format("🌊 SMOOTH: %.2f", AIM_SMOOTH)
	smLabel.TextColor3 = Color3.fromRGB(215,170,80)
	smLabel.TextSize = 12
	smLabel.Font = Enum.Font.GothamBold
	smLabel.TextXAlignment = Enum.TextXAlignment.Left
	smLabel.ZIndex = 81

	local smBG = Instance.new("Frame", AIM_GUI)
	smBG.Size = UDim2.new(1, -20, 0, 8)
	smBG.Position = UDim2.new(0, 10, 0, 152)
	smBG.BackgroundColor3 = THEMES[currentTheme].Background
	smBG.BorderSizePixel = 0
	smBG.ZIndex = 81
	Instance.new("UICorner", smBG).CornerRadius = UDim.new(1, 0)
	local smBgStroke = Instance.new("UIStroke", smBG)
	smBgStroke.Color = THEMES[currentTheme].Line
	smBgStroke.Thickness = 1.5

	local smFill = Instance.new("Frame", smBG)
	smFill.Size = UDim2.new(AIM_SMOOTH, 0, 1, 0)
	smFill.BackgroundColor3 = Color3.fromRGB(195,90,55)
	smFill.BorderSizePixel = 0
	smFill.ZIndex = 82
	Instance.new("UICorner", smFill).CornerRadius = UDim.new(1, 0)

	local smKnob = Instance.new("Frame", smBG)
	smKnob.Size = UDim2.new(0, 18, 0, 18)
	smKnob.Position = UDim2.new(AIM_SMOOTH, -9, 0.5, -9)
	smKnob.BackgroundColor3 = Color3.fromRGB(195,90,55)
	smKnob.BorderSizePixel = 0
	smKnob.ZIndex = 83
	Instance.new("UICorner", smKnob).CornerRadius = UDim.new(1, 0)
	local smKnobStroke = Instance.new("UIStroke", smKnob)
	smKnobStroke.Color = Color3.fromRGB(255,255,255)
	smKnobStroke.Thickness = 2

	local smDrag = false
	local function updateSm(i)
		local p = math.clamp((i.Position.X - smBG.AbsolutePosition.X) / smBG.AbsoluteSize.X, 0, 1)
		AIM_SMOOTH = math.floor(p*100)/100
		smFill.Size = UDim2.new(p, 0, 1, 0)
		smKnob.Position = UDim2.new(p, -9, 0.5, -9)
		smLabel.Text = string.format("🌊 SMOOTH: %.2f", AIM_SMOOTH)
	end
	smBG.InputBegan:Connect(function(i) if i.UserInputType.Name:find("Mouse") or i.UserInputType == Enum.UserInputType.Touch then smDrag = true updateSm(i) end end)
	smBG.InputEnded:Connect(function(i) if i.UserInputType.Name:find("Mouse") or i.UserInputType == Enum.UserInputType.Touch then smDrag = false end end)
	UIS.InputChanged:Connect(function(i) if smDrag then updateSm(i) end end)

	local wcBtn = Instance.new("TextButton", AIM_GUI)
	wcBtn.Size = UDim2.new(0, 130, 0, 34)
	wcBtn.Position = UDim2.new(0, 10, 0, 178)
	wcBtn.BackgroundColor3 = AIM_WALLCHECK and THEMES[currentTheme].Accent or THEMES[currentTheme].Background
	wcBtn.BorderSizePixel = 0
	wcBtn.Text = AIM_WALLCHECK and "🧱 WALL: ON" or "🧱 WALL: OFF"
	wcBtn.TextColor3 = AIM_WALLCHECK and Color3.fromRGB(0,0,0) or THEMES[currentTheme].TextSec
	wcBtn.TextSize = 11
	wcBtn.Font = Enum.Font.GothamBold
	wcBtn.AutoButtonColor = false
	wcBtn.ZIndex = 81
	Instance.new("UICorner", wcBtn).CornerRadius = UDim.new(0, 6)
	local wcStroke = Instance.new("UIStroke", wcBtn)
	wcStroke.Color = THEMES[currentTheme].Accent
	wcStroke.Thickness = 1.5
	wcBtn.MouseButton1Click:Connect(function()
		AIM_WALLCHECK = not AIM_WALLCHECK
		if AIM_WALLCHECK then
			wcBtn.Text = "🧱 WALL: ON"
			wcBtn.BackgroundColor3 = THEMES[currentTheme].Accent
			wcBtn.TextColor3 = Color3.fromRGB(0,0,0)
		else
			wcBtn.Text = "🧱 WALL: OFF"
			wcBtn.BackgroundColor3 = THEMES[currentTheme].Background
			wcBtn.TextColor3 = THEMES[currentTheme].TextSec
		end
	end)

	local teamBtn = Instance.new("TextButton", AIM_GUI)
	teamBtn.Size = UDim2.new(0, 130, 0, 34)
	teamBtn.Position = UDim2.new(1, -140, 0, 178)
	teamBtn.BackgroundColor3 = AIM_TEAM and THEMES[currentTheme].Accent or THEMES[currentTheme].Background
	teamBtn.BorderSizePixel = 0
	teamBtn.Text = AIM_TEAM and "🌲 ENEMIGOS" or "👥 TODOS"
	teamBtn.TextColor3 = AIM_TEAM and Color3.fromRGB(0,0,0) or THEMES[currentTheme].TextSec
	teamBtn.TextSize = 11
	teamBtn.Font = Enum.Font.GothamBold
	teamBtn.AutoButtonColor = false
	teamBtn.ZIndex = 81
	Instance.new("UICorner", teamBtn).CornerRadius = UDim.new(0, 6)
	local teamStroke = Instance.new("UIStroke", teamBtn)
	teamStroke.Color = THEMES[currentTheme].Accent
	teamStroke.Thickness = 1.5
	teamBtn.MouseButton1Click:Connect(function()
		AIM_TEAM = not AIM_TEAM
		if AIM_TEAM then
			teamBtn.Text = "🌲 ENEMIGOS"
			teamBtn.BackgroundColor3 = THEMES[currentTheme].Accent
			teamBtn.TextColor3 = Color3.fromRGB(0,0,0)
		else
			teamBtn.Text = "👥 TODOS"
			teamBtn.BackgroundColor3 = THEMES[currentTheme].Background
			teamBtn.TextColor3 = THEMES[currentTheme].TextSec
		end
	end)

	local fovVisBtn = Instance.new("TextButton", AIM_GUI)
	fovVisBtn.Size = UDim2.new(0, 130, 0, 34)
	fovVisBtn.Position = UDim2.new(0, 10, 0, 220)
	fovVisBtn.BackgroundColor3 = AIM_FOV_VISIBLE and THEMES[currentTheme].Accent or THEMES[currentTheme].Background
	fovVisBtn.BorderSizePixel = 0
	fovVisBtn.Text = AIM_FOV_VISIBLE and "👁️ FOV: ON" or "👁️ FOV: OFF"
	fovVisBtn.TextColor3 = AIM_FOV_VISIBLE and Color3.fromRGB(0,0,0) or THEMES[currentTheme].TextSec
	fovVisBtn.TextSize = 11
	fovVisBtn.Font = Enum.Font.GothamBold
	fovVisBtn.AutoButtonColor = false
	fovVisBtn.ZIndex = 81
	Instance.new("UICorner", fovVisBtn).CornerRadius = UDim.new(0, 6)
	local fovVisStroke = Instance.new("UIStroke", fovVisBtn)
	fovVisStroke.Color = THEMES[currentTheme].Accent
	fovVisStroke.Thickness = 1.5
	fovVisBtn.MouseButton1Click:Connect(function()
		AIM_FOV_VISIBLE = not AIM_FOV_VISIBLE
		if AIM_FOV_VISIBLE then
			fovVisBtn.Text = "👁️ FOV: ON"
			fovVisBtn.BackgroundColor3 = THEMES[currentTheme].Accent
			fovVisBtn.TextColor3 = Color3.fromRGB(0,0,0)
		else
			fovVisBtn.Text = "👁️ FOV: OFF"
			fovVisBtn.BackgroundColor3 = THEMES[currentTheme].Background
			fovVisBtn.TextColor3 = THEMES[currentTheme].TextSec
		end
		updateFOVVisual()
	end)

	local helpTxt = Instance.new("TextLabel", AIM_GUI)
	helpTxt.Size = UDim2.new(1, -20, 0, 30)
	helpTxt.Position = UDim2.new(0, 10, 1, -46)
	helpTxt.BackgroundTransparency = 1
	helpTxt.Text = "Tecla E = mantener para apuntar\nSmooth 0 = instant / Smooth 1 = lento\nFOV máximo: 90\n👁️ FOV: Ocultar/Mostrar círculo"
	helpTxt.TextColor3 = THEMES[currentTheme].TextSec
	helpTxt.TextSize = 10
	helpTxt.Font = Enum.Font.Gotham
	helpTxt.TextWrapped = true
	helpTxt.ZIndex = 81
end

-- ============================================================
-- 🌲 HITBOX + ESP
-- ============================================================
local hitboxConns = {}
local espHighlights = {}
local hitboxOriginal = {}

local function guardarOriginal(pl, char)
	if hitboxOriginal[pl] then return end
	local data = {parts = {}, hrp = nil}
	for _, part in ipairs(char:GetDescendants()) do
		if part:IsA("BasePart") and part.Name ~= "HumanoidRootPart" then
			data.parts[part] = {size = part.Size, transparency = part.Transparency, material = part.Material, color = part.Color}
		end
	end
	local hrp = char:FindFirstChild("HumanoidRootPart")
	if hrp then data.hrp = {size = hrp.Size} end
	hitboxOriginal[pl] = data
end

local function restaurarHitbox(pl)
	local data = hitboxOriginal[pl]
	if not data then return end
	for part, info in pairs(data.parts) do
		if part and part.Parent then
			pcall(function()
				part.Size = info.size
				part.Transparency = info.transparency
				part.Material = info.material
				part.Color = info.color
			end)
		end
	end
	local char = pl.Character
	if char and data.hrp then
		local hrp = char:FindFirstChild("HumanoidRootPart")
		if hrp then pcall(function() hrp.Size = data.hrp.size end) end
	end
	hitboxOriginal[pl] = nil
end

local function applyHitboxToChar(pl, char)
	if pl == LP or not char then return end
	local hrp = char:FindFirstChild("HumanoidRootPart") or char:WaitForChild("HumanoidRootPart", 5)
	if not hrp then return end
	if hitboxConns[pl] and hitboxConns[pl].conn then
		hitboxConns[pl].conn:Disconnect()
		hitboxConns[pl] = nil
	end
	if not HB then return end
	local conn
	conn = RS.Heartbeat:Connect(function()
		if not char.Parent or not hrp.Parent or char ~= pl.Character then
			conn:Disconnect()
			if hitboxConns[pl] and hitboxConns[pl].conn == conn then hitboxConns[pl] = nil end
			restaurarHitbox(pl)
			if HB and pl.Character then
				task.wait(0.3)
				if HB and pl.Character then applyHitboxToChar(pl, pl.Character) end
			end
			return
		end
		if HB and esEnemigo(pl) then
			guardarOriginal(pl, char)
			local data = hitboxOriginal[pl]
			if not data then return end
			local factor = Sz / 2
			for part, orig in pairs(data.parts) do
				if part and part.Parent then
					local newSize = Vector3.new(orig.size.X * factor, orig.size.Y * factor, orig.size.Z * factor)
					if part.Size ~= newSize then part.Size = newSize end
					if orig.transparency < 0.5 then
						if part.Material ~= Enum.Material.Neon then part.Material = Enum.Material.Neon end
						if part.Color ~= Color3.fromRGB(195,90,55) then part.Color = Color3.fromRGB(195,90,55) end
					end
				end
			end
			if data.hrp then
				local newHrpSize = Vector3.new(data.hrp.size.X * factor, data.hrp.size.Y * factor, data.hrp.size.Z * factor)
				if hrp.Size ~= newHrpSize then hrp.Size = newHrpSize end
			end
		else
			if hitboxOriginal[pl] then restaurarHitbox(pl) end
		end
	end)
	hitboxConns[pl] = {conn = conn, char = char, hrp = hrp}
end

local MAX_HIGHLIGHTS = 255
local function contarHighlights()
	local count = 0
	for _ in pairs(espHighlights) do count = count + 1 end
	return count
end

local function applyESPToChar(pl, char)
	if pl == LP or not char then return end
	if espHighlights[pl] then espHighlights[pl]:Destroy() espHighlights[pl] = nil end
	HL[pl] = nil
	if not ESP or not esEnemigo(pl) then return end
	if contarHighlights() >= MAX_HIGHLIGHTS then return end
	local hl = Instance.new("Highlight", char)
	hl.Adornee = char
	hl.FillColor = Color3.fromRGB(195,90,55)
	hl.OutlineColor = Color3.fromRGB(195,90,55)
	hl.FillTransparency = 0.4
	hl.OutlineTransparency = 0
	espHighlights[pl] = hl
	HL[pl] = hl
end

local function setupPlayer(pl)
	if pl == LP then return end
	if pl.Character then
		applyHitboxToChar(pl, pl.Character)
		applyESPToChar(pl, pl.Character)
	end
	pl.CharacterAdded:Connect(function(char)
		task.wait(0.5)
		applyHitboxToChar(pl, char)
		applyESPToChar(pl, char)
	end)
	pl:GetPropertyChangedSignal("Team"):Connect(function()
		if pl.Character then
			applyESPToChar(pl, pl.Character)
			if not esEnemigo(pl) and hitboxOriginal[pl] then restaurarHitbox(pl) end
		end
	end)
end
for _, pl in ipairs(P:GetPlayers()) do setupPlayer(pl) end
P.PlayerAdded:Connect(setupPlayer)
P.PlayerRemoving:Connect(function(pl)
	if hitboxConns[pl] and hitboxConns[pl].conn then hitboxConns[pl].conn:Disconnect() hitboxConns[pl] = nil end
	if espHighlights[pl] then espHighlights[pl]:Destroy() espHighlights[pl] = nil end
	restaurarHitbox(pl)
	HL[pl] = nil
end)

-- ============================================================
-- 🌲 TP (lista de jugadores)
-- ============================================================
local tpPage = createPage("TP")
local tpTitle = Instance.new("TextLabel", tpPage)
tpTitle.Size = UDim2.new(1, -10, 0, 20)
tpTitle.Position = UDim2.new(0, 5, 0, 5)
tpTitle.BackgroundTransparency = 1
tpTitle.Text = "🌲 Toca un jugador para teleportarte"
tpTitle.TextColor3 = THEMES[currentTheme].Accent
tpTitle.TextSize = 11
tpTitle.Font = Enum.Font.GothamBold
tpTitle.TextXAlignment = Enum.TextXAlignment.Left

local refreshBtn = Instance.new("TextButton", tpPage)
refreshBtn.Size = UDim2.new(0, 150, 0, 32)
refreshBtn.Position = UDim2.new(0, 5, 0, 30)
refreshBtn.BackgroundColor3 = THEMES[currentTheme].Sidebar
refreshBtn.BorderSizePixel = 0
refreshBtn.Text = "🔄 REFRESCAR"
refreshBtn.TextColor3 = THEMES[currentTheme].Accent
refreshBtn.TextSize = 11
refreshBtn.Font = Enum.Font.GothamBold
refreshBtn.AutoButtonColor = false
Instance.new("UICorner", refreshBtn).CornerRadius = UDim.new(0, 6)
local refreshStroke = Instance.new("UIStroke", refreshBtn)
refreshStroke.Color = THEMES[currentTheme].Accent
refreshStroke.Thickness = 1.5

local tpScroll = Instance.new("ScrollingFrame", tpPage)
tpScroll.Size = UDim2.new(1, -10, 0, 300)
tpScroll.Position = UDim2.new(0, 5, 0, 70)
tpScroll.BackgroundColor3 = THEMES[currentTheme].Sidebar
tpScroll.BorderSizePixel = 0
tpScroll.CanvasSize = UDim2.new(0, 0, 0, 0)
tpScroll.ScrollBarThickness = 6
tpScroll.ScrollBarImageColor3 = THEMES[currentTheme].Accent
tpScroll.ScrollingDirection = Enum.ScrollingDirection.Y
Instance.new("UICorner", tpScroll).CornerRadius = UDim.new(0, 8)
local tpScrollStroke = Instance.new("UIStroke", tpScroll)
tpScrollStroke.Color = THEMES[currentTheme].Line
tpScrollStroke.Thickness = 1
local tpListLayout = Instance.new("UIListLayout", tpScroll)
tpListLayout.Padding = UDim.new(0, 5)
tpListLayout.SortOrder = Enum.SortOrder.LayoutOrder
local tpPadding = Instance.new("UIPadding", tpScroll)
tpPadding.PaddingTop = UDim.new(0, 6)
tpPadding.PaddingLeft = UDim.new(0, 6)
tpPadding.PaddingRight = UDim.new(0, 6)

local function desactivarCaida(hum)
	if not hum then return end
	pcall(function()
		hum:SetStateEnabled(Enum.HumanoidStateType.Freefall, false)
		hum:SetStateEnabled(Enum.HumanoidStateType.FallingDown, false)
		hum:SetStateEnabled(Enum.HumanoidStateType.Landed, false)
	end)
end
local function restaurarCaida(hum)
	if not hum then return end
	task.wait(0.4)
	pcall(function()
		hum:SetStateEnabled(Enum.HumanoidStateType.Freefall, true)
		hum:SetStateEnabled(Enum.HumanoidStateType.FallingDown, true)
		hum:SetStateEnabled(Enum.HumanoidStateType.Landed, true)
	end)
end

local function encontrarPosicionSegura(targetHRP)
	if not targetHRP or not targetHRP.Parent then return targetHRP.CFrame * CFrame.new(0, 15, 0) end
	local offsets = {
		{Vector3.new(0, 6, 5), "detrás-arriba"},
		{Vector3.new(0, 6, -5), "frente-arriba"},
		{Vector3.new(5, 6, 0), "derecha-arriba"},
		{Vector3.new(-5, 6, 0), "izquierda-arriba"},
		{Vector3.new(0, 10, 0), "arriba"},
		{Vector3.new(0, 15, 0), "muy-arriba"},
	}
	local rayParams = RaycastParams.new()
	rayParams.FilterDescendantsInstances = {targetHRP.Parent}
	rayParams.FilterType = Enum.RaycastFilterType.Exclude
	for _, entry in ipairs(offsets) do
		local offset, nombre = entry[1], entry[2]
		local destino = targetHRP.CFrame * CFrame.new(offset)
		local originRay = destino.Position + Vector3.new(0, 3, 0)
		local rayResult = workspace:Raycast(originRay, Vector3.new(0, -30, 0), rayParams)
		if rayResult and rayResult.Distance < 28 then return destino end
	end
	return targetHRP.CFrame * CFrame.new(0, 15, 0)
end

local function doJumpTo(myHRP, myHum, targetHRP)
	if not myHRP or not targetHRP then return end
	if not myHRP.Parent or not targetHRP.Parent then return end
	local myChar = myHRP.Parent
	desactivarCaida(myHum)
	local destino = encontrarPosicionSegura(targetHRP)
	pcall(function()
		myHRP.AssemblyLinearVelocity = Vector3.zero
		myHRP.AssemblyAngularVelocity = Vector3.zero
	end)
	if myChar and myChar:IsA("Model") then
		pcall(function() myChar:PivotTo(destino) end)
	else
		pcall(function() myHRP.CFrame = destino end)
	end
	if myHum then pcall(function() myHum:ChangeState(Enum.HumanoidStateType.Running) end) end
	task.defer(function()
		if myHRP and myHRP.Parent then
			pcall(function()
				myHRP.AssemblyLinearVelocity = Vector3.zero
				myHRP.AssemblyAngularVelocity = Vector3.zero
			end)
		end
	end)
	task.spawn(function() restaurarCaida(myHum) end)
end

local function teleportTo(target)
	if not target or target == LP then return end
	local myChar = LP.Character
	if not myChar then return end
	local myHRP = myChar:FindFirstChild("HumanoidRootPart")
	local myHum = myChar:FindFirstChildOfClass("Humanoid")
	if not myHRP or not myHum then return end
	if myHum.Sit then return end
	local targetChar = target.Character
	if targetChar then
		local targetHRP = targetChar:FindFirstChild("HumanoidRootPart")
		local targetHum = targetChar:FindFirstChildOfClass("Humanoid")
		if targetHRP and targetHum and targetHum.Health > 0 then
			doJumpTo(myHRP, myHum, targetHRP)
			return
		end
	end
	task.spawn(function()
		for i = 1, 30 do
			task.wait(0.1)
			if not target.Parent then return end
			if not LP.Character then return end
			local myNewHRP = LP.Character:FindFirstChild("HumanoidRootPart")
			local myNewHum = LP.Character:FindFirstChildOfClass("Humanoid")
			if not myNewHRP or not myNewHum then return end
			local nc = target.Character
			if nc then
				local nHRP = nc:FindFirstChild("HumanoidRootPart")
				local nHum = nc:FindFirstChildOfClass("Humanoid")
				if nHRP and nHum and nHum.Health > 0 then
					doJumpTo(myNewHRP, myNewHum, nHRP)
					return
				end
			end
		end
	end)
end

local function refreshList()
	for _, child in ipairs(tpScroll:GetChildren()) do
		if child:IsA("TextButton") then child:Destroy() end
	end
	local count = 0
	for _, pl in ipairs(P:GetPlayers()) do
		if pl ~= LP then
			count += 1
			local esEnem = esEnemigo(pl)
			local btn = Instance.new("TextButton", tpScroll)
			btn.Size = UDim2.new(1, -12, 0, 40)
			btn.BackgroundColor3 = THEMES[currentTheme].Background
			btn.BorderSizePixel = 0
			btn.Text = "  " .. (esEnem and "🌲 " or "🛡️ ") .. pl.Name
			btn.TextColor3 = esEnem and THEMES[currentTheme].Accent or Color3.fromRGB(215,170,80)
			btn.TextSize = 12
			btn.Font = Enum.Font.GothamBold
			btn.TextXAlignment = Enum.TextXAlignment.Left
			btn.AutoButtonColor = true
			btn.LayoutOrder = count
			Instance.new("UICorner", btn).CornerRadius = UDim.new(0, 8)
			local btnStroke = Instance.new("UIStroke", btn)
			btnStroke.Color = esEnem and THEMES[currentTheme].Accent or Color3.fromRGB(215,170,80)
			btnStroke.Thickness = 1
			btn.MouseButton1Click:Connect(function() teleportTo(pl) end)
		end
	end
	tpScroll.CanvasSize = UDim2.new(0, 0, 0, count*45 + 12)
end
refreshBtn.MouseButton1Click:Connect(refreshList)
refreshList()
P.PlayerAdded:Connect(function() if tpScroll.Parent then task.wait(0.5) refreshList() end end)
P.PlayerRemoving:Connect(function() if tpScroll.Parent then task.wait(0.3) refreshList() end end)

-- ============================================================
-- 🔘 CONEXIONES DE BOTONES
-- ============================================================
btnHB.MouseButton1Click:Connect(function()
	HB = not HB
	tgCard(btnHB, HB, Color3.fromRGB(195,90,55))
	for _, pl in ipairs(P:GetPlayers()) do
		if pl ~= LP and pl.Character then applyHitboxToChar(pl, pl.Character) end
	end
	if not HB then for pl, _ in pairs(hitboxOriginal) do restaurarHitbox(pl) end end
end)

btnESP.MouseButton1Click:Connect(function()
	ESP = not ESP
	tgCard(btnESP, ESP, THEMES[currentTheme].Accent)
	for _, pl in ipairs(P:GetPlayers()) do
		if pl ~= LP and pl.Character then applyESPToChar(pl, pl.Character) end
	end
	if not ESP then
		for pl, h in pairs(espHighlights) do h:Destroy() espHighlights[pl] = nil HL[pl] = nil end
	end
end)

btnAIM.MouseButton1Click:Connect(function()
	if AIM then
		stopAim()
		tgCard(btnAIM, false, Color3.fromRGB(195,90,55))
	else
		startAim()
		tgCard(btnAIM, true, Color3.fromRGB(195,90,55))
	end
end)
cardAIMCFG.MouseButton1Click:Connect(function() crearAimGUI() end)

UIS.InputBegan:Connect(function(input, gp)
	if gp then return end
	if input.KeyCode == Enum.KeyCode.E and not AIM then
		startAim()
		tgCard(btnAIM, true, Color3.fromRGB(195,90,55))
	end
end)
UIS.InputEnded:Connect(function(input)
	if input.KeyCode == Enum.KeyCode.E and AIM then
		stopAim()
		tgCard(btnAIM, false, Color3.fromRGB(195,90,55))
	end
end)

btnFLY.MouseButton1Click:Connect(function()
	if FLY then
		stopFly()
		tgCard(btnFLY, false, THEMES[currentTheme].Accent)
	else
		local c = LP.Character
		FLY = goFly(c and c:FindFirstChild("HumanoidRootPart"), 60)
		tgCard(btnFLY, FLY, THEMES[currentTheme].Accent)
	end
	tgCard(btnFC, false, THEMES[currentTheme].Accent)
end)

btnFC.MouseButton1Click:Connect(function()
	if FC then
		stopFly()
		tgCard(btnFC, false, THEMES[currentTheme].Accent)
	else
		local c = LP.Character
		local h = c and c:FindFirstChildOfClass("Humanoid")
		local s = h and h.SeatPart
		local m = s and s:FindFirstAncestorOfClass("Model")
		FC = goFly(m and (m.PrimaryPart or m:FindFirstChildWhichIsA("BasePart", true)), 80)
		tgCard(btnFC, FC, THEMES[currentTheme].Accent)
	end
	tgCard(btnFLY, false, THEMES[currentTheme].Accent)
end)

btnSPD.MouseButton1Click:Connect(function() crearSpeedGUI() end)
btnNOCLIP.MouseButton1Click:Connect(function() NOCLIP = not NOCLIP tgCard(btnNOCLIP, NOCLIP, THEMES[currentTheme].Accent) end)
btnINF.MouseButton1Click:Connect(function() INFJUMP = not INFJUMP tgCard(btnINF, INFJUMP, THEMES[currentTheme].Accent) end)

btnSP.MouseButton1Click:Connect(function()
	SPB = not SPB
	if SPB then
		local c = LP.Character
		local h = c and c:FindFirstChild("HumanoidRootPart")
		if h then
			SP = h.CFrame
			tgCard(btnSP, true, Color3.fromRGB(215,170,80))
		else
			SPB = false
			tgCard(btnSP, false, Color3.fromRGB(215,170,80))
		end
	else
		SP = nil
		tgCard(btnSP, false, Color3.fromRGB(215,170,80))
	end
end)

-- ✅ SLIDER HITBOX
local dg = false
local function su(i)
	local p = math.clamp((i.Position.X - SB.AbsolutePosition.X) / SB.AbsoluteSize.X, 0, 1)
	SF.Size = UDim2.new(p, 0, 1, 0)
	KNOB.Position = UDim2.new(p, -10, 0.5, -10)
	Sz = math.floor(2 + p*13)
	SL.Text = "🌲 TAMAÑO DEL HITBOX: " .. Sz
end
ST.InputBegan:Connect(function(i) if i.UserInputType.Name:find("Mouse") or i.UserInputType == Enum.UserInputType.Touch then dg = true su(i) end end)
ST.InputEnded:Connect(function(i) if i.UserInputType.Name:find("Mouse") or i.UserInputType == Enum.UserInputType.Touch then dg = false end end)
UIS.InputChanged:Connect(function(i) if dg then su(i) end end)

-- ============================================================
-- 🔫 GUN MODS FUNCIONALES v2 (reemplaza el script roto de Alexo)
-- ============================================================
local GunMods = {
	RapidFire = false,
	FireRate = 15,
	AutoFire = false,
	InfiniteAmmo = false,
	RemoteSpam = false,
	RemoteMultiplier = 4,
}

local gunLastFire = 0
local gunHookedAmmo = {}
local gunRemoteHooked = false

local function tryHookAmmo(tool)
	if gunHookedAmmo[tool] then return end
	gunHookedAmmo[tool] = true
	for _, name in ipairs({"Ammo", "AmmoCount", "CurrentAmmo", "Bullets", "AmmoValue", "Mag", "Magazine", "AmmoInMag", "StoredAmmo"}) do
		local val = tool:FindFirstChild(name)
		if val and val:IsA("ValueBase") then
			val.Changed:Connect(function()
				if GunMods.InfiniteAmmo then
					local n = tonumber(val.Value)
					if n and n < 100 then
						pcall(function() val.Value = 999 end)
					end
				end
			end)
		end
	end
end

local function setupRemoteHook()
	if gunRemoteHooked then return end
	if type(hookmetamethod) ~= "function" or type(getnamecallmethod) ~= "function" then
		return false
	end
	gunRemoteHooked = true
	local ok = pcall(function()
		local oldNamecall
		oldNamecall = hookmetamethod(game, "__namecall", function(self, ...)
			local method = getnamecallmethod()
			if method == "FireServer" and GunMods.RemoteSpam then
				local okName, lowName = pcall(function() return string.lower(self.Name) end)
				if okName and lowName then
					if string.find(lowName, "fire")
					or string.find(lowName, "shoot")
					or string.find(lowName, "bullet")
					or string.find(lowName, "damage")
					or string.find(lowName, "hit") then
						local args = {...}
						for i = 1, GunMods.RemoteMultiplier do
							task.spawn(function()
								pcall(function() oldNamecall(self, table.unpack(args)) end)
							end)
						end
						return
					end
				end
			end
			return oldNamecall(self, ...)
		end)
	end)
	return ok
end

RS.Heartbeat:Connect(function()
	local char = LP.Character
	if not char then return end
	local tool = char:FindFirstChildWhichIsA("Tool")
	if not tool then return end

	if GunMods.InfiniteAmmo then tryHookAmmo(tool) end

	if GunMods.RapidFire or GunMods.AutoFire then
		local shouldFire = GunMods.AutoFire or UIS:IsMouseButtonPressed(Enum.UserInputType.MouseButton1)
		if shouldFire then
			local now = os.clock()
			if now - gunLastFire >= (1 / GunMods.FireRate) then
				gunLastFire = now
				pcall(function()
					if tool:FindFirstChild("Handle") or tool:FindFirstChildWhichIsA("BasePart") then
						tool:Activate()
					end
				end)
			end
		end
	end
end)

-- ============================================================
-- 🖼️ GUI DE GUN MODS
-- ============================================================
local GM_GUI = nil
function crearGunModsGUI()
	if GM_GUI then GM_GUI:Destroy() GM_GUI = nil end
	GM_GUI = Instance.new("Frame", screenGui)
	GM_GUI.Size = UDim2.new(0, 320, 0, 420)
	GM_GUI.Position = UDim2.new(0.5, -160, 0.2, -210)
	GM_GUI.BackgroundColor3 = THEMES[currentTheme].Sidebar
	GM_GUI.BorderSizePixel = 0
	GM_GUI.Active = true
	GM_GUI.Draggable = true
	GM_GUI.ZIndex = 85
	Instance.new("UICorner", GM_GUI).CornerRadius = UDim.new(0, 12)
	local gms = Instance.new("UIStroke", GM_GUI)
	gms.Color = Color3.fromRGB(215,170,80)
	gms.Thickness = 2.5

	local gmTitle2 = Instance.new("TextLabel", GM_GUI)
	gmTitle2.Size = UDim2.new(1, 0, 0, 36)
	gmTitle2.BackgroundTransparency = 1
	gmTitle2.Text = "🔫 GUN MODS 🔫"
	gmTitle2.TextColor3 = Color3.fromRGB(215,170,80)
	gmTitle2.TextSize = 15
	gmTitle2.Font = Enum.Font.GothamBold
	gmTitle2.ZIndex = 86

	local gmX = Instance.new("TextButton", GM_GUI)
	gmX.Size = UDim2.new(0, 40, 0, 30)
	gmX.Position = UDim2.new(1, -48, 0, 4)
	gmX.BackgroundColor3 = Color3.fromRGB(130,55,35)
	gmX.Text = "✖"
	gmX.TextColor3 = Color3.fromRGB(255,255,255)
	gmX.Font = Enum.Font.GothamBold
	gmX.TextSize = 12
	gmX.BorderSizePixel = 0
	gmX.ZIndex = 86
	Instance.new("UICorner", gmX).CornerRadius = UDim.new(0, 6)
	gmX.MouseButton1Click:Connect(function() GM_GUI:Destroy() GM_GUI = nil end)

	local function makeGmToggle(y, label, key, accent, onEnable)
		local btn = Instance.new("TextButton", GM_GUI)
		btn.Size = UDim2.new(1, -20, 0, 38)
		btn.Position = UDim2.new(0, 10, 0, y)
		btn.BackgroundColor3 = GunMods[key] and accent or THEMES[currentTheme].Background
		btn.BorderSizePixel = 0
		btn.Text = label .. (GunMods[key] and ": ON" or ": OFF")
		btn.TextColor3 = GunMods[key] and Color3.fromRGB(0,0,0) or THEMES[currentTheme].TextSec
		btn.TextSize = 11
		btn.Font = Enum.Font.GothamBold
		btn.AutoButtonColor = false
		btn.ZIndex = 86
		Instance.new("UICorner", btn).CornerRadius = UDim.new(0, 6)
		local s = Instance.new("UIStroke", btn)
		s.Color = accent
		s.Thickness = 1.5
		btn.MouseButton1Click:Connect(function()
			GunMods[key] = not GunMods[key]
			if GunMods[key] and onEnable then onEnable() end
			btn.Text = label .. (GunMods[key] and ": ON" or ": OFF")
			btn.BackgroundColor3 = GunMods[key] and accent or THEMES[currentTheme].Background
			btn.TextColor3 = GunMods[key] and Color3.fromRGB(0,0,0) or THEMES[currentTheme].TextSec
		end)
	end

	makeGmToggle(42, "🔥 RAPID FIRE", "RapidFire", Color3.fromRGB(215,170,80))
	makeGmToggle(84, "🤖 AUTO FIRE", "AutoFire", Color3.fromRGB(215,170,80))
	makeGmToggle(126, "♾️ INFINITE AMMO", "InfiniteAmmo", THEMES[currentTheme].Accent)
	makeGmToggle(168, "📡 REMOTE SPAM (x" .. GunMods.RemoteMultiplier .. ")", "RemoteSpam", Color3.fromRGB(195,90,55), function()
		local ok = setupRemoteHook()
		if not ok then
			ShowNotify("Gun Mods", "Tu executor no soporta Remote Spam")
		end
	end)

	local frLbl = Instance.new("TextLabel", GM_GUI)
	frLbl.Size = UDim2.new(1, -20, 0, 20)
	frLbl.Position = UDim2.new(0, 10, 0, 214)
	frLbl.BackgroundTransparency = 1
	frLbl.Text = "⚡ FIRE RATE: " .. GunMods.FireRate .. "/s"
	frLbl.TextColor3 = Color3.fromRGB(215,170,80)
	frLbl.TextSize = 12
	frLbl.Font = Enum.Font.GothamBold
	frLbl.TextXAlignment = Enum.TextXAlignment.Left
	frLbl.ZIndex = 86

	local frBG = Instance.new("Frame", GM_GUI)
	frBG.Size = UDim2.new(1, -20, 0, 8)
	frBG.Position = UDim2.new(0, 10, 0, 238)
	frBG.BackgroundColor3 = THEMES[currentTheme].Background
	frBG.BorderSizePixel = 0
	frBG.ZIndex = 86
	Instance.new("UICorner", frBG).CornerRadius = UDim.new(1, 0)
	local frBGStroke = Instance.new("UIStroke", frBG)
	frBGStroke.Color = THEMES[currentTheme].Line
	frBGStroke.Thickness = 1.5

	local frFill = Instance.new("Frame", frBG)
	frFill.Size = UDim2.new((GunMods.FireRate-1)/29, 0, 1, 0)
	frFill.BackgroundColor3 = Color3.fromRGB(215,170,80)
	frFill.BorderSizePixel = 0
	frFill.ZIndex = 87
	Instance.new("UICorner", frFill).CornerRadius = UDim.new(1, 0)

	local frKnob = Instance.new("Frame", frBG)
	frKnob.Size = UDim2.new(0, 18, 0, 18)
	frKnob.Position = UDim2.new((GunMods.FireRate-1)/29, -9, 0.5, -9)
	frKnob.BackgroundColor3 = Color3.fromRGB(215,170,80)
	frKnob.BorderSizePixel = 0
	frKnob.ZIndex = 88
	Instance.new("UICorner", frKnob).CornerRadius = UDim.new(1, 0)
	local frKnobS = Instance.new("UIStroke", frKnob)
	frKnobS.Color = Color3.fromRGB(255,255,255)
	frKnobS.Thickness = 2

	local frDrag = false
	local function updFr(i)
		local p = math.clamp((i.Position.X - frBG.AbsolutePosition.X) / frBG.AbsoluteSize.X, 0, 1)
		GunMods.FireRate = math.floor(1 + p*29)
		frFill.Size = UDim2.new(p, 0, 1, 0)
		frKnob.Position = UDim2.new(p, -9, 0.5, -9)
		frLbl.Text = "⚡ FIRE RATE: " .. GunMods.FireRate .. "/s"
	end
	frBG.InputBegan:Connect(function(i) if i.UserInputType.Name:find("Mouse") or i.UserInputType == Enum.UserInputType.Touch then frDrag = true updFr(i) end end)
	frBG.InputEnded:Connect(function(i) if i.UserInputType.Name:find("Mouse") or i.UserInputType == Enum.UserInputType.Touch then frDrag = false end end)
	UIS.InputChanged:Connect(function(i) if frDrag then updFr(i) end end)

	local rmLbl = Instance.new("TextLabel", GM_GUI)
	rmLbl.Size = UDim2.new(1, -20, 0, 20)
	rmLbl.Position = UDim2.new(0, 10, 0, 264)
	rmLbl.BackgroundTransparency = 1
	rmLbl.Text = "📡 MULTIPLIER: x" .. GunMods.RemoteMultiplier
	rmLbl.TextColor3 = Color3.fromRGB(195,90,55)
	rmLbl.TextSize = 12
	rmLbl.Font = Enum.Font.GothamBold
	rmLbl.TextXAlignment = Enum.TextXAlignment.Left
	rmLbl.ZIndex = 86

	local rmBG = Instance.new("Frame", GM_GUI)
	rmBG.Size = UDim2.new(1, -20, 0, 8)
	rmBG.Position = UDim2.new(0, 10, 0, 288)
	rmBG.BackgroundColor3 = THEMES[currentTheme].Background
	rmBG.BorderSizePixel = 0
	rmBG.ZIndex = 86
	Instance.new("UICorner", rmBG).CornerRadius = UDim.new(1, 0)
	local rmBGStroke = Instance.new("UIStroke", rmBG)
	rmBGStroke.Color = THEMES[currentTheme].Line
	rmBGStroke.Thickness = 1.5

	local rmFill = Instance.new("Frame", rmBG)
	rmFill.Size = UDim2.new((GunMods.RemoteMultiplier-1)/9, 0, 1, 0)
	rmFill.BackgroundColor3 = Color3.fromRGB(195,90,55)
	rmFill.BorderSizePixel = 0
	rmFill.ZIndex = 87
	Instance.new("UICorner", rmFill).CornerRadius = UDim.new(1, 0)

	local rmKnob = Instance.new("Frame", rmBG)
	rmKnob.Size = UDim2.new(0, 18, 0, 18)
	rmKnob.Position = UDim2.new((GunMods.RemoteMultiplier-1)/9, -9, 0.5, -9)
	rmKnob.BackgroundColor3 = Color3.fromRGB(195,90,55)
	rmKnob.BorderSizePixel = 0
	rmKnob.ZIndex = 88
	Instance.new("UICorner", rmKnob).CornerRadius = UDim.new(1, 0)
	local rmKnobS = Instance.new("UIStroke", rmKnob)
	rmKnobS.Color = Color3.fromRGB(255,255,255)
	rmKnobS.Thickness = 2

	local rmDrag = false
	local function updRm(i)
		local p = math.clamp((i.Position.X - rmBG.AbsolutePosition.X) / rmBG.AbsoluteSize.X, 0, 1)
		GunMods.RemoteMultiplier = math.floor(1 + p*9)
		rmFill.Size = UDim2.new(p, 0, 1, 0)
		rmKnob.Position = UDim2.new(p, -9, 0.5, -9)
		rmLbl.Text = "📡 MULTIPLIER: x" .. GunMods.RemoteMultiplier
	end
	rmBG.InputBegan:Connect(function(i) if i.UserInputType.Name:find("Mouse") or i.UserInputType == Enum.UserInputType.Touch then rmDrag = true updRm(i) end end)
	rmBG.InputEnded:Connect(function(i) if i.UserInputType.Name:find("Mouse") or i.UserInputType == Enum.UserInputType.Touch then rmDrag = false end end)
	UIS.InputChanged:Connect(function(i) if rmDrag then updRm(i) end end)

	local infoGm = Instance.new("TextLabel", GM_GUI)
	infoGm.Size = UDim2.new(1, -20, 0, 90)
	infoGm.Position = UDim2.new(0, 10, 1, -100)
	infoGm.BackgroundTransparency = 1
	infoGm.Text = "• Rapid Fire → dispara más rápido (Activate real)\n• Auto Fire → dispara solo sin click\n• Infinite Ammo → munición infinita\n• Remote Spam → multiplica daño (requiere executor\n   con hookmetamethod: Synapse/Fluxus/Krnl/Wave/AWP)\n• Ajusta Fire Rate y Multiplier con los sliders"
	infoGm.TextColor3 = THEMES[currentTheme].TextSec
	infoGm.TextSize = 9
	infoGm.Font = Enum.Font.Gotham
	infoGm.TextWrapped = true
	infoGm.TextYAlignment = Enum.TextYAlignment.Top
	infoGm.TextXAlignment = Enum.TextXAlignment.Left
	infoGm.ZIndex = 86
end

btnGM.MouseButton1Click:Connect(function()
	crearGunModsGUI()
end)

-- ============================================================
-- 🌙 TEMAS + IDIOMAS
-- ============================================================
local themeBtn = Instance.new("TextButton", settingsPage)
themeBtn.Size = UDim2.new(0, 200, 0, 45)
themeBtn.Position = UDim2.new(0, 5, 0, 250)
themeBtn.BackgroundColor3 = THEMES[currentTheme].Sidebar
themeBtn.BorderSizePixel = 0
themeBtn.Text = "Mode: Dark Mode"
themeBtn.TextColor3 = THEMES[currentTheme].Text
themeBtn.TextSize = 12
themeBtn.Font = Enum.Font.GothamBold
themeBtn.AutoButtonColor = false
Instance.new("UICorner", themeBtn).CornerRadius = UDim.new(0, 8)
local themeStroke = Instance.new("UIStroke", themeBtn)
themeStroke.Color = THEMES[currentTheme].Line
themeStroke.Thickness = 1

local langBtn = Instance.new("TextButton", settingsPage)
langBtn.Size = UDim2.new(0, 200, 0, 45)
langBtn.Position = UDim2.new(0, 5, 0, 305)
langBtn.BackgroundColor3 = THEMES[currentTheme].Sidebar
langBtn.BorderSizePixel = 0
langBtn.Text = "Language: Español"
langBtn.TextColor3 = THEMES[currentTheme].Text
langBtn.TextSize = 12
langBtn.Font = Enum.Font.GothamBold
langBtn.AutoButtonColor = false
Instance.new("UICorner", langBtn).CornerRadius = UDim.new(0, 8)
local langStroke = Instance.new("UIStroke", langBtn)
langStroke.Color = THEMES[currentTheme].Line
langStroke.Thickness = 1

local function updateLanguage()
	local l = LANGS[langIdx]
	local t = (currentTheme == "Dark" and "Dark Mode" or "Light Mode")
	themeBtn.Text = l.Mode .. t
	langBtn.Text = l.Lang
	tabBtns["Home"].Text = l.Home
	tabBtns["Settings"].Text = l.Settings
end

themeBtn.MouseButton1Click:Connect(function()
	currentTheme = (currentTheme == "Dark" and "Light" or "Dark")
	local t = THEMES[currentTheme]
	local ti = TweenInfo.new(0.3)
	TweenService:Create(mainFrame, ti, {BackgroundColor3 = t.Background}):Play()
	TweenService:Create(sidebar, ti, {BackgroundColor3 = t.Sidebar}):Play()
	TweenService:Create(uiStroke, ti, {Color = t.Line}):Play()
	TweenService:Create(themeBtn, ti, {BackgroundColor3 = t.Sidebar, TextColor3 = t.Text}):Play()
	TweenService:Create(langBtn, ti, {BackgroundColor3 = t.Sidebar, TextColor3 = t.Text}):Play()
	resizeHandle.ImageColor3 = t.Accent
	updateLanguage()
	ShowNotify("Theme", "Tema cambiado a " .. currentTheme)
end)

langBtn.MouseButton1Click:Connect(function()
	langIdx = langIdx + 1
	if langIdx > #LANGS then langIdx = 1 end
	updateLanguage()
	ShowNotify(LANGS[langIdx].Name, "Language Updated!")
end)

-- ============================================================
-- 🟢 FIX: LA X MINIMIZA EL HUB + ÍCONO FLOTANTE "AD"
-- ============================================================
closeBtn.ZIndex = 10000
closeBtn.Active = true
closeBtn.AutoButtonColor = true
closeBtn2.ZIndex = 10000
closeBtn2.Active = true

local floatingIcon = Instance.new("TextButton", screenGui)
floatingIcon.Name = "AdFloatingIcon"
floatingIcon.Size = UDim2.new(0, 56, 0, 56)
floatingIcon.Position = UDim2.new(0, 25, 0.5, -28)
floatingIcon.BackgroundColor3 = THEMES[currentTheme].Sidebar
floatingIcon.Text = "AD"
floatingIcon.TextColor3 = THEMES[currentTheme].Accent
floatingIcon.Font = Enum.Font.GothamBlack
floatingIcon.TextSize = 22
floatingIcon.BorderSizePixel = 0
floatingIcon.AutoButtonColor = false
floatingIcon.Visible = false
floatingIcon.Active = true
floatingIcon.ZIndex = 10000
Instance.new("UICorner", floatingIcon).CornerRadius = UDim.new(0, 16)
local fIconStroke = Instance.new("UIStroke", floatingIcon)
fIconStroke.Color = THEMES[currentTheme].Accent
fIconStroke.Thickness = 2.5

local minimizeDebounce = false
local function minimizeHub()
	if minimizeDebounce then return end
	minimizeDebounce = true
	mainFrame.Visible = false
	floatingIcon.Visible = true
	task.wait(0.15)
	minimizeDebounce = false
end

local function restoreHub()
	mainFrame.Visible = true
	floatingIcon.Visible = false
end

closeBtn.MouseButton1Down:Connect(minimizeHub)
closeBtn.MouseButton1Click:Connect(minimizeHub)

closeBtn2.MouseButton1Down:Connect(minimizeHub)
closeBtn2.MouseButton1Click:Connect(minimizeHub)

local fDragging, fMoved = false, false
local fDragStart, fStartPos
floatingIcon.InputBegan:Connect(function(input)
	if input.UserInputType == Enum.UserInputType.MouseButton1
	or input.UserInputType == Enum.UserInputType.Touch then
		fDragging = true
		fMoved = false
		fDragStart = input.Position
		fStartPos = floatingIcon.Position
	end
end)
UserInputService.InputChanged:Connect(function(input)
	if fDragging and (input.UserInputType == Enum.UserInputType.MouseMovement
	or input.UserInputType == Enum.UserInputType.Touch) then
		local delta = input.Position - fDragStart
		if math.abs(delta.X) > 6 or math.abs(delta.Y) > 6 then fMoved = true end
		floatingIcon.Position = UDim2.new(
			fStartPos.X.Scale, fStartPos.X.Offset + delta.X,
			fStartPos.Y.Scale, fStartPos.Y.Offset + delta.Y
		)
	end
end)
UserInputService.InputEnded:Connect(function(input)
	if input.UserInputType == Enum.UserInputType.MouseButton1
	or input.UserInputType == Enum.UserInputType.Touch then
		if fDragging and not fMoved then restoreHub() end
		fDragging = false
	end
end)
floatingIcon.MouseButton1Click:Connect(function()
	if not fMoved then restoreHub() end
end)

task.spawn(function()
	while floatingIcon.Parent do
		task.wait(0.5)
		local t = THEMES[currentTheme]
		if floatingIcon.BackgroundColor3 ~= t.Sidebar then
			floatingIcon.BackgroundColor3 = t.Sidebar
			floatingIcon.TextColor3 = t.Accent
			fIconStroke.Color = t.Accent
		end
	end
end)

-- ============================================================
-- FIN DEL SCRIPT
-- ============================================================
