-- ================================================
--   SYGKMUNII MESSAGE PANEL v1.0
--   BY SYGKMUNII | MZYY Studio
--   Panel Pesan Himbauwan Update Plugin
-- ================================================

local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")

local LocalPlayer = Players.LocalPlayer
local PlayerGui = LocalPlayer:WaitForChild("PlayerGui")

-- ================================================
-- CLEANUP PANEL LAMA
-- ================================================
local existingGui = PlayerGui:FindFirstChild("SYGKMUNII_MsgPanel")
if existingGui then existingGui:Destroy() end

-- ================================================
-- MAIN GUI
-- ================================================
local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "SYGKMUNII_MsgPanel"
ScreenGui.ResetOnSpawn = false
ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
ScreenGui.Parent = PlayerGui

-- (Overlay dihapus)

-- ================================================
-- PANEL UTAMA
-- ================================================
local Panel = Instance.new("Frame")
Panel.Name = "Panel"
Panel.Size = UDim2.new(0, 420, 0, 380)
Panel.Position = UDim2.new(0.5, -210, 0.5, -190)
Panel.BackgroundColor3 = Color3.fromRGB(14, 14, 14)
Panel.BorderSizePixel = 0
Panel.ZIndex = 11
Panel.Parent = ScreenGui

-- Corner
local PanelCorner = Instance.new("UICorner")
PanelCorner.CornerRadius = UDim.new(0, 10)
PanelCorner.Parent = Panel

-- Border merah tipis
local PanelStroke = Instance.new("UIStroke")
PanelStroke.Color = Color3.fromRGB(200, 30, 30)
PanelStroke.Thickness = 1.5
PanelStroke.Parent = Panel

-- ================================================
-- HEADER BAR (merah)
-- ================================================
local Header = Instance.new("Frame")
Header.Name = "Header"
Header.Size = UDim2.new(1, 0, 0, 48)
Header.Position = UDim2.new(0, 0, 0, 0)
Header.BackgroundColor3 = Color3.fromRGB(185, 20, 20)
Header.BorderSizePixel = 0
Header.ZIndex = 12
Header.Parent = Panel

local HeaderCorner = Instance.new("UICorner")
HeaderCorner.CornerRadius = UDim.new(0, 10)
HeaderCorner.Parent = Header

-- Fix bawah header (biar ga rounded bawah)
local HeaderFix = Instance.new("Frame")
HeaderFix.Size = UDim2.new(1, 0, 0, 14)
HeaderFix.Position = UDim2.new(0, 0, 1, -14)
HeaderFix.BackgroundColor3 = Color3.fromRGB(185, 20, 20)
HeaderFix.BorderSizePixel = 0
HeaderFix.ZIndex = 12
HeaderFix.Parent = Header

-- Icon kotak kiri header
local HeaderIcon = Instance.new("Frame")
HeaderIcon.Size = UDim2.new(0, 22, 0, 22)
HeaderIcon.Position = UDim2.new(0, 14, 0.5, -11)
HeaderIcon.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
HeaderIcon.BorderSizePixel = 0
HeaderIcon.ZIndex = 13
HeaderIcon.Parent = Header

local HeaderIconCorner = Instance.new("UICorner")
HeaderIconCorner.CornerRadius = UDim.new(0, 4)
HeaderIconCorner.Parent = HeaderIcon

local HeaderIconInner = Instance.new("Frame")
HeaderIconInner.Size = UDim2.new(0, 10, 0, 10)
HeaderIconInner.Position = UDim2.new(0.5, -5, 0.5, -5)
HeaderIconInner.BackgroundColor3 = Color3.fromRGB(185, 20, 20)
HeaderIconInner.BorderSizePixel = 0
HeaderIconInner.ZIndex = 14
HeaderIconInner.Parent = HeaderIcon

local HeaderIconInnerCorner = Instance.new("UICorner")
HeaderIconInnerCorner.CornerRadius = UDim.new(0, 2)
HeaderIconInnerCorner.Parent = HeaderIconInner

-- Title
local HeaderTitle = Instance.new("TextLabel")
HeaderTitle.Size = UDim2.new(1, -100, 1, 0)
HeaderTitle.Position = UDim2.new(0, 46, 0, 0)
HeaderTitle.BackgroundTransparency = 1
HeaderTitle.Text = "SYSTEM MESSAGE"
HeaderTitle.TextColor3 = Color3.fromRGB(255, 255, 255)
HeaderTitle.TextSize = 14
HeaderTitle.Font = Enum.Font.GothamBold
HeaderTitle.TextXAlignment = Enum.TextXAlignment.Left
HeaderTitle.ZIndex = 13
HeaderTitle.Parent = Header

-- Sub title
local HeaderSub = Instance.new("TextLabel")
HeaderSub.Size = UDim2.new(1, -100, 0, 16)
HeaderSub.Position = UDim2.new(0, 46, 0, 26)
HeaderSub.BackgroundTransparency = 1
HeaderSub.Text = "MZYY Studio | BY SYGKMUNII"
HeaderSub.TextColor3 = Color3.fromRGB(255, 180, 180)
HeaderSub.TextSize = 10
HeaderSub.Font = Enum.Font.Gotham
HeaderSub.TextXAlignment = Enum.TextXAlignment.Left
HeaderSub.ZIndex = 13
HeaderSub.Parent = Header

-- ================================================
-- BADGE "PENTING" 
-- ================================================
local Badge = Instance.new("Frame")
Badge.Name = "Badge"
Badge.Size = UDim2.new(0, 90, 0, 26)
Badge.Position = UDim2.new(0, 14, 0, 64)
Badge.BackgroundColor3 = Color3.fromRGB(185, 20, 20)
Badge.BorderSizePixel = 0
Badge.ZIndex = 12
Badge.Parent = Panel

local BadgeCorner = Instance.new("UICorner")
BadgeCorner.CornerRadius = UDim.new(0, 6)
BadgeCorner.Parent = Badge

local BadgeText = Instance.new("TextLabel")
BadgeText.Size = UDim2.new(1, 0, 1, 0)
BadgeText.BackgroundTransparency = 1
BadgeText.Text = "⚠  PENTING"
BadgeText.TextColor3 = Color3.fromRGB(255, 255, 255)
BadgeText.TextSize = 11
BadgeText.Font = Enum.Font.GothamBold
BadgeText.ZIndex = 13
BadgeText.Parent = Badge

-- ================================================
-- GARIS PEMISAH
-- ================================================
local Divider = Instance.new("Frame")
Divider.Size = UDim2.new(1, -28, 0, 1)
Divider.Position = UDim2.new(0, 14, 0, 100)
Divider.BackgroundColor3 = Color3.fromRGB(45, 45, 45)
Divider.BorderSizePixel = 0
Divider.ZIndex = 12
Divider.Parent = Panel

-- ================================================
-- KONTEN PESAN
-- ================================================
local MsgBox = Instance.new("Frame")
MsgBox.Name = "MsgBox"
MsgBox.Size = UDim2.new(1, -28, 0, 170)
MsgBox.Position = UDim2.new(0, 14, 0, 112)
MsgBox.BackgroundColor3 = Color3.fromRGB(22, 22, 22)
MsgBox.BorderSizePixel = 0
MsgBox.ZIndex = 12
MsgBox.Parent = Panel

local MsgBoxCorner = Instance.new("UICorner")
MsgBoxCorner.CornerRadius = UDim.new(0, 8)
MsgBoxCorner.Parent = MsgBox

local MsgBoxStroke = Instance.new("UIStroke")
MsgBoxStroke.Color = Color3.fromRGB(40, 40, 40)
MsgBoxStroke.Thickness = 1
MsgBoxStroke.Parent = MsgBox

-- Teks pesan utama
local MsgText = Instance.new("TextLabel")
MsgText.Size = UDim2.new(1, -20, 1, -16)
MsgText.Position = UDim2.new(0, 10, 0, 10)
MsgText.BackgroundTransparency = 1
MsgText.Text = 
	"Kepada seluruh pengguna plugin MZYY Studio,\n\n" ..
	"Harap diperhatikan bahwa terdapat\nPEMBARUAN / UPDATE WAJIB untuk plugin ini.\n\n" ..
	"Segera hubungi SYGKMUNII \ncopy dan berikan ID Roblox kamu untuk\nmendapatkan akses plugin."
MsgText.TextColor3 = Color3.fromRGB(220, 220, 220)
MsgText.TextSize = 12
MsgText.Font = Enum.Font.Gotham
MsgText.TextXAlignment = Enum.TextXAlignment.Left
MsgText.TextYAlignment = Enum.TextYAlignment.Top
MsgText.TextWrapped = true
MsgText.ZIndex = 13
MsgText.Parent = MsgBox

-- ================================================
-- INFO ID ROBLOX (kotak biru gelap)
-- ================================================
local IdBox = Instance.new("Frame")
IdBox.Name = "IdBox"
IdBox.Size = UDim2.new(1, -28, 0, 38)
IdBox.Position = UDim2.new(0, 14, 0, 292)
IdBox.BackgroundColor3 = Color3.fromRGB(18, 30, 50)
IdBox.BorderSizePixel = 0
IdBox.ZIndex = 12
IdBox.Parent = Panel

local IdBoxCorner = Instance.new("UICorner")
IdBoxCorner.CornerRadius = UDim.new(0, 8)
IdBoxCorner.Parent = IdBox

local IdBoxStroke = Instance.new("UIStroke")
IdBoxStroke.Color = Color3.fromRGB(50, 80, 130)
IdBoxStroke.Thickness = 1
IdBoxStroke.Parent = IdBox

local IdLabel = Instance.new("TextLabel")
IdLabel.Size = UDim2.new(0, 80, 1, 0)
IdLabel.Position = UDim2.new(0, 12, 0, 0)
IdLabel.BackgroundTransparency = 1
IdLabel.Text = "ID Kamu:"
IdLabel.TextColor3 = Color3.fromRGB(120, 160, 220)
IdLabel.TextSize = 12
IdLabel.Font = Enum.Font.GothamBold
IdLabel.TextXAlignment = Enum.TextXAlignment.Left
IdLabel.ZIndex = 13
IdLabel.Parent = IdBox

local IdValue = Instance.new("TextLabel")
IdValue.Size = UDim2.new(1, -100, 1, 0)
IdValue.Position = UDim2.new(0, 92, 0, 0)
IdValue.BackgroundTransparency = 1
IdValue.Text = tostring(LocalPlayer.UserId)
IdValue.TextColor3 = Color3.fromRGB(255, 255, 255)
IdValue.TextSize = 13
IdValue.Font = Enum.Font.GothamBold
IdValue.TextXAlignment = Enum.TextXAlignment.Left
IdValue.ZIndex = 13
IdValue.Parent = IdBox

-- ================================================
-- TOMBOL TUTUP
-- ================================================
local CloseBtn = Instance.new("TextButton")
CloseBtn.Name = "CloseBtn"
CloseBtn.Size = UDim2.new(1, -28, 0, 36)
CloseBtn.Position = UDim2.new(0, 14, 0, 338)
CloseBtn.BackgroundColor3 = Color3.fromRGB(185, 20, 20)
CloseBtn.BorderSizePixel = 0
CloseBtn.Text = "TUTUP"
CloseBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
CloseBtn.TextSize = 13
CloseBtn.Font = Enum.Font.GothamBold
CloseBtn.AutoButtonColor = false
CloseBtn.ZIndex = 12
CloseBtn.Parent = Panel

local CloseBtnCorner = Instance.new("UICorner")
CloseBtnCorner.CornerRadius = UDim.new(0, 8)
CloseBtnCorner.Parent = CloseBtn

-- Hover effect
CloseBtn.MouseEnter:Connect(function()
	TweenService:Create(CloseBtn, TweenInfo.new(0.15), {
		BackgroundColor3 = Color3.fromRGB(220, 40, 40)
	}):Play()
end)
CloseBtn.MouseLeave:Connect(function()
	TweenService:Create(CloseBtn, TweenInfo.new(0.15), {
		BackgroundColor3 = Color3.fromRGB(185, 20, 20)
	}):Play()
end)

-- ================================================
-- BRANDING FOOTER
-- ================================================
local Footer = Instance.new("TextLabel")
Footer.Size = UDim2.new(1, 0, 0, 20)
Footer.Position = UDim2.new(0, 0, 1, 8)
Footer.BackgroundTransparency = 1
Footer.Text = "BY SYGKMUNII  •  MZYY Studio  •  v1.0"
Footer.TextColor3 = Color3.fromRGB(90, 90, 90)
Footer.TextSize = 10
Footer.Font = Enum.Font.Gotham
Footer.ZIndex = 12
Footer.Parent = Panel

-- ================================================
-- ANIMASI MASUK
-- ================================================
Panel.Position = UDim2.new(0.5, -210, 0.5, -170)
Panel.BackgroundTransparency = 1

local tweenIn = TweenService:Create(Panel, TweenInfo.new(0.35, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), {
	Position = UDim2.new(0.5, -210, 0.5, -190),
	BackgroundTransparency = 0
})
tweenIn:Play()



-- ================================================
-- CLOSE LOGIC
-- ================================================
local function closePanel()
	TweenService:Create(Panel, TweenInfo.new(0.25, Enum.EasingStyle.Quart, Enum.EasingDirection.In), {
		Position = UDim2.new(0.5, -210, 0.5, -160),
		BackgroundTransparency = 1
	}):Play()
	task.delay(0.3, function()
		ScreenGui:Destroy()
	end)
end

CloseBtn.MouseButton1Click:Connect(closePanel)

print("[SYGKMUNII] Message Panel loaded.")
