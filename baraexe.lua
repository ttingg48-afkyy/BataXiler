--[[
New Script Bara X Revan Sayang
]]--

local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")
local UserInputService = game:GetService("UserInputService")
local RunService = game:GetService("RunService")
local TextChatService = game:GetService("TextChatService")
local LocalPlayer = Players.LocalPlayer

-- Main GUI
local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "BaraGlitcher"
ScreenGui.Parent = game:GetService("CoreGui")

local MainFrame = Instance.new("Frame")
MainFrame.Size = UDim2.new(0, 350, 0, 500)
MainFrame.Position = UDim2.new(0.5, -175, 0.5, -250)
MainFrame.BackgroundColor3 = Color3.fromRGB(15, 15, 25)
MainFrame.BorderSizePixel = 0
MainFrame.Visible = false
MainFrame.Active = true
MainFrame.Draggable = true
MainFrame.Parent = ScreenGui

local Corner = Instance.new("UICorner")
Corner.CornerRadius = UDim.new(0, 12)
Corner.Parent = MainFrame

-- TITLE
local Title = Instance.new("TextLabel")
Title.Size = UDim2.new(1, -40, 0, 50)
Title.Position = UDim2.new(0, 40, 0, 0)
Title.BackgroundTransparency = 1
Title.Text = "BARA GLITCHER"
Title.TextColor3 = Color3.fromRGB(0, 180, 255)
Title.Font = Enum.Font.GothamBold
Title.TextSize = 24
Title.Parent = MainFrame

-- VERSION
local Version = Instance.new("TextLabel")
Version.Size = UDim2.new(1, 0, 0, 20)
Version.Position = UDim2.new(0, 0, 0, 50)
Version.BackgroundTransparency = 1
Version.Text = "Version 1.0 | Made By @baraa"
Version.TextColor3 = Color3.fromRGB(150, 150, 150)
Version.Font = Enum.Font.Gotham
Version.TextSize = 14
Version.Parent = MainFrame

-- MINIMIZE BUTTON (-)
local MinBtn = Instance.new("TextButton")
MinBtn.Size = UDim2.new(0, 30, 0, 30)
MinBtn.Position = UDim2.new(0, 5, 0, 10)
MinBtn.Text = "-"
MinBtn.Font = Enum.Font.GothamBold
MinBtn.TextSize = 22
MinBtn.BackgroundColor3 = Color3.fromRGB(40,40,60)
MinBtn.TextColor3 = Color3.new(1,1,1)
MinBtn.Parent = MainFrame
Instance.new("UICorner", MinBtn).CornerRadius = UDim.new(0,8)

-- FLOATING OPEN TEXT
local OpenText = Instance.new("TextButton")
OpenText.Size = UDim2.new(0, 170, 0, 45)
OpenText.Position = UDim2.new(0, 50, 0, 120)
OpenText.Text = "BARA SAYANG REVAN"
OpenText.Visible = false
OpenText.Active = true
OpenText.Draggable = true
OpenText.BackgroundColor3 = Color3.fromRGB(0,120,200)
OpenText.TextColor3 = Color3.new(1,1,1)
OpenText.Font = Enum.Font.GothamBold
OpenText.TextSize = 18
OpenText.Parent = ScreenGui
Instance.new("UICorner", OpenText).CornerRadius = UDim.new(0,12)

MinBtn.MouseButton1Click:Connect(function()
	MainFrame.Visible = false
	OpenText.Visible = true
end)

OpenText.MouseButton1Click:Connect(function()
	MainFrame.Visible = true
	OpenText.Visible = false
end)

-- Toggle Text Bar
local ToggleBar = Instance.new("TextButton")
ToggleBar.Size = UDim2.new(0, 300, 0, 50)
ToggleBar.Position = UDim2.new(0.5, -150, 0, 20)
ToggleBar.BackgroundColor3 = Color3.fromRGB(0, 120, 200)
ToggleBar.Text = "BARA GANTENG"
ToggleBar.TextColor3 = Color3.new(1,1,1)
ToggleBar.Font = Enum.Font.GothamBold
ToggleBar.TextSize = 20
ToggleBar.Parent = ScreenGui
Instance.new("UICorner", ToggleBar).CornerRadius = UDim.new(0, 10)

ToggleBar.MouseButton1Click:Connect(function()
	MainFrame.Visible = not MainFrame.Visible
end)

-- Spam Section
local SpamLabel = Instance.new("TextLabel")
SpamLabel.Size = UDim2.new(1, -20, 0, 30)
SpamLabel.Position = UDim2.new(0, 10, 0, 90)
SpamLabel.BackgroundTransparency = 1
SpamLabel.Text = "SPAM CHAT"
SpamLabel.TextColor3 = Color3.new(1,1,1)
SpamLabel.Font = Enum.Font.GothamBold
SpamLabel.TextSize = 18
SpamLabel.TextXAlignment = Enum.TextXAlignment.Left
SpamLabel.Parent = MainFrame

local SpamToggle = Instance.new("TextButton")
SpamToggle.Size = UDim2.new(0, 60, 0, 30)
SpamToggle.Position = UDim2.new(1, -70, 0, 90)
SpamToggle.BackgroundColor3 = Color3.fromRGB(80, 80, 80)
SpamToggle.Text = "OFF"
SpamToggle.TextColor3 = Color3.new(1,1,1)
SpamToggle.Font = Enum.Font.GothamBold
SpamToggle.TextSize = 16
SpamToggle.Parent = MainFrame
Instance.new("UICorner", SpamToggle).CornerRadius = UDim.new(0, 8)

-- SPAM LOGIC (TEXT DIGANTI)
local spamActive = false
local spamThread
local spamText = "BARA TEMEN REVAN😂"

SpamToggle.MouseButton1Click:Connect(function()
	spamActive = not spamActive
	if spamActive then
		SpamToggle.Text = "ON"
		SpamToggle.BackgroundColor3 = Color3.fromRGB(0, 200, 0)

		if not spamThread then
			spamThread = task.spawn(function()
				while spamActive do
					pcall(function()
						TextChatService.TextChannels.RBXGeneral:SendAsync(spamText)
					end)
					task.wait(0.4)
				end
				spamThread = nil
			end)
		end
	else
		SpamToggle.Text = "OFF"
		SpamToggle.BackgroundColor3 = Color3.fromRGB(80, 80, 80)
	end
end)

-- Copy Hat Button (ORIGINAL)
local CopyHatBtn = Instance.new("TextButton")
CopyHatBtn.Size = UDim2.new(1, -20, 0, 50)
CopyHatBtn.Position = UDim2.new(0, 10, 0, 140)
CopyHatBtn.BackgroundColor3 = Color3.fromRGB(30, 30, 50)
CopyHatBtn.Text = "COPY HAT"
CopyHatBtn.TextColor3 = Color3.new(1,1,1)
CopyHatBtn.Font = Enum.Font.GothamBold
CopyHatBtn.TextSize = 18
CopyHatBtn.Parent = MainFrame
Instance.new("UICorner", CopyHatBtn).CornerRadius = UDim.new(0, 10)

CopyHatBtn.MouseButton1Click:Connect(function()
	setclipboard("88676111792618 115869670697835 115959405843119 88877550009373")
	game.StarterGui:SetCore("SendNotification", {
		Title = "Copied!";
		Text = "Hat IDs copied to clipboard";
		Duration = 3;
	})
end)

-- Glitch Mode
local ModeLabel = Instance.new("TextLabel")
ModeLabel.Size = UDim2.new(1, -20, 0, 30)
ModeLabel.Position = UDim2.new(0, 10, 0, 210)
ModeLabel.BackgroundTransparency = 1
ModeLabel.Text = "PILIH MODE"
ModeLabel.TextColor3 = Color3.new(1,1,1)
ModeLabel.Font = Enum.Font.GothamBold
ModeLabel.TextSize = 18
ModeLabel.TextXAlignment = Enum.TextXAlignment.Left
ModeLabel.Parent = MainFrame

local ModeButton = Instance.new("TextButton")
ModeButton.Size = UDim2.new(1, -20, 0, 40)
ModeButton.Position = UDim2.new(0, 10, 0, 245)
ModeButton.BackgroundColor3 = Color3.fromRGB(30, 30, 50)
ModeButton.Text = "CALM MODE"
ModeButton.TextColor3 = Color3.new(1,1,1)
ModeButton.Font = Enum.Font.GothamBold
ModeButton.TextSize = 16
ModeButton.Parent = MainFrame
Instance.new("UICorner", ModeButton)

local modes = {"CALM MODE", "BRUTAL MODE", "HARD MODE"}
local currentMode = 1

ModeButton.MouseButton1Click:Connect(function()
	currentMode += 1
	if currentMode > #modes then currentMode = 1 end
	ModeButton.Text = modes[currentMode]
end)

-- Activate Glitch
local ActivateBtn = Instance.new("TextButton")
ActivateBtn.Size = UDim2.new(1, -20, 0, 60)
ActivateBtn.Position = UDim2.new(0, 10, 0, 310)
ActivateBtn.BackgroundColor3 = Color3.fromRGB(0, 140, 255)
ActivateBtn.Text = "AKTIFKAN GLITCH"
ActivateBtn.TextColor3 = Color3.new(1,1,1)
ActivateBtn.Font = Enum.Font.GothamBold
ActivateBtn.TextSize = 22
ActivateBtn.Parent = MainFrame
Instance.new("UICorner", ActivateBtn).CornerRadius = UDim.new(0, 12)

local glitchActive = false
local spinConnection

ActivateBtn.MouseButton1Click:Connect(function()
	glitchActive = not glitchActive
	if glitchActive then
		ActivateBtn.Text = "GLITCH ON"
		ActivateBtn.BackgroundColor3 = Color3.fromRGB(0, 220, 0)

		local char = LocalPlayer.Character or LocalPlayer.CharacterAdded:Wait()
		local hrp = char:WaitForChild("HumanoidRootPart")

		local speed = (currentMode == 2 and 30) or (currentMode == 3 and 60) or 10

		spinConnection = RunService.Heartbeat:Connect(function()
			hrp.CFrame *= CFrame.Angles(0, math.rad(speed), 0)
		end)
	else
		ActivateBtn.Text = "AKTIFKAN GLITCH"
		ActivateBtn.BackgroundColor3 = Color3.fromRGB(0, 140, 255)
		if spinConnection then spinConnection:Disconnect() end
	end
end)

print("Bara GLITCHER loaded | minimize + spam + glitch OK")
