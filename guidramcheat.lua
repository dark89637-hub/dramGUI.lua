-- dramlGUI Script for Roblox Studio
-- Umísti tento LocalScript do StarterPlayer > StarterPlayerScripts

local Players = game:GetService("Players")
local UserInputService = game:GetService("UserInputService")
local RunService = game:GetService("RunService")
local player = Players.LocalPlayer
local character = player.Character or player.CharacterAdded:Wait()
local humanoid = character:WaitForChild("Humanoid")

-- Variables
local walkSpeedEnabled = false
local jumpPowerEnabled = false
local noClipEnabled = false
local flyEnabled = false
local infJumpEnabled = false
local espEnabled = false

local defaultWalkSpeed = 16
local defaultJumpPower = 50

-- Create GUI
local screenGui = Instance.new("ScreenGui")
screenGui.Name = "dramGUI"
screenGui.ResetOnSpawn = false
screenGui.Parent = player:WaitForChild("PlayerGui")

-- Main Frame
local mainFrame = Instance.new("Frame")
mainFrame.Name = "MainFrame"
mainFrame.Size = UDim2.new(0, 300, 0, 430)
mainFrame.Position = UDim2.new(0.5, -150, 0.5, -200)
mainFrame.BackgroundColor3 = Color3.fromRGB(35, 35, 45)
mainFrame.BorderSizePixel = 0
mainFrame.Active = true
mainFrame.Draggable = true
mainFrame.Parent = screenGui

-- Corner
local corner = Instance.new("UICorner")
corner.CornerRadius = UDim.new(0, 10)
corner.Parent = mainFrame

-- Title
local title = Instance.new("TextLabel")
title.Name = "Title"
title.Size = UDim2.new(1, 0, 0, 40)
title.BackgroundColor3 = Color3.fromRGB(25, 25, 35)
title.BorderSizePixel = 0
title.Text = "dramGUI v1.1"
title.TextColor3 = Color3.fromRGB(255, 255, 255)
title.TextSize = 20
title.Font = Enum.Font.GothamBold
title.Parent = mainFrame

local titleCorner = Instance.new("UICorner")
titleCorner.CornerRadius = UDim.new(0, 10)
titleCorner.Parent = title

-- Close Button
local closeBtn = Instance.new("TextButton")
closeBtn.Size = UDim2.new(0, 30, 0, 30)
closeBtn.Position = UDim2.new(1, -35, 0, 5)
closeBtn.BackgroundColor3 = Color3.fromRGB(255, 50, 50)
closeBtn.Text = "X"
closeBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
closeBtn.TextSize = 18
closeBtn.Font = Enum.Font.GothamBold
closeBtn.Parent = title

local closeBtnCorner = Instance.new("UICorner")
closeBtnCorner.CornerRadius = UDim.new(0, 5)
closeBtnCorner.Parent = closeBtn

closeBtn.MouseButton1Click:Connect(function()
	mainFrame.Visible = not mainFrame.Visible
end)

-- Scroll Frame
local scrollFrame = Instance.new("ScrollingFrame")
scrollFrame.Size = UDim2.new(1, -20, 1, -60)
scrollFrame.Position = UDim2.new(0, 10, 0, 50)
scrollFrame.BackgroundTransparency = 1
scrollFrame.BorderSizePixel = 0
scrollFrame.ScrollBarThickness = 6
scrollFrame.Parent = mainFrame

-- UI List Layout
local listLayout = Instance.new("UIListLayout")
listLayout.Padding = UDim.new(0, 10)
listLayout.Parent = scrollFrame

-- Function to create button
local function createButton(name, callback)
	local button = Instance.new("TextButton")
	button.Name = name
	button.Size = UDim2.new(1, -10, 0, 40)
	button.BackgroundColor3 = Color3.fromRGB(50, 50, 60)
	button.Text = name
	button.TextColor3 = Color3.fromRGB(255, 255, 255)
	button.TextSize = 16
	button.Font = Enum.Font.Gotham
	button.Parent = scrollFrame

	local btnCorner = Instance.new("UICorner")
	btnCorner.CornerRadius = UDim.new(0, 8)
	btnCorner.Parent = button

	button.MouseButton1Click:Connect(callback)
	return button
end

-- Speed Boost
local speedBtn = createButton("Speed Boost: OFF", function()
	walkSpeedEnabled = not walkSpeedEnabled
	if walkSpeedEnabled then
		humanoid.WalkSpeed = 50
		speedBtn.Text = "Speed Boost: ON"
		speedBtn.BackgroundColor3 = Color3.fromRGB(50, 200, 50)
	else
		humanoid.WalkSpeed = defaultWalkSpeed
		speedBtn.Text = "Speed Boost: OFF"
		speedBtn.BackgroundColor3 = Color3.fromRGB(50, 50, 60)
	end
end)

-- Jump Power
local jumpBtn = createButton("Jump Power: OFF", function()
	jumpPowerEnabled = not jumpPowerEnabled
	if jumpPowerEnabled then
		humanoid.JumpPower = 100
		jumpBtn.Text = "Jump Power: ON"
		jumpBtn.BackgroundColor3 = Color3.fromRGB(50, 200, 50)
	else
		humanoid.JumpPower = defaultJumpPower
		jumpBtn.Text = "Jump Power: OFF"
		jumpBtn.BackgroundColor3 = Color3.fromRGB(50, 50, 60)
	end
end)

-- Infinite Jump
local infJumpBtn = createButton("Infinite Jump: OFF", function()
	infJumpEnabled = not infJumpEnabled
	if infJumpEnabled then
		infJumpBtn.Text = "Infinite Jump: ON"
		infJumpBtn.BackgroundColor3 = Color3.fromRGB(50, 200, 50)
	else
		infJumpBtn.Text = "Infinite Jump: OFF"
		infJumpBtn.BackgroundColor3 = Color3.fromRGB(50, 50, 60)
	end
end)

UserInputService.JumpRequest:Connect(function()
	if infJumpEnabled then
		humanoid:ChangeState(Enum.HumanoidStateType.Jumping)
	end
end)

-- NoClip
local noclipBtn = createButton("NoClip: OFF", function()
	noClipEnabled = not noClipEnabled
	if noClipEnabled then
		noclipBtn.Text = "NoClip: ON"
		noclipBtn.BackgroundColor3 = Color3.fromRGB(50, 200, 50)
	else
		noclipBtn.Text = "NoClip: OFF"
		noclipBtn.BackgroundColor3 = Color3.fromRGB(50, 50, 60)
	end
end)

RunService.Stepped:Connect(function()
	if noClipEnabled and character then
		for _, part in pairs(character:GetDescendants()) do
			if part:IsA("BasePart") then
				part.CanCollide = false
			end
		end
	end
end)

-- Fly
local flyBtn = createButton("Fly: OFF", function()
	flyEnabled = not flyEnabled
	if flyEnabled then
		flyBtn.Text = "Fly: ON"
		flyBtn.BackgroundColor3 = Color3.fromRGB(50, 200, 50)
	else
		flyBtn.Text = "Fly: OFF"
		flyBtn.BackgroundColor3 = Color3.fromRGB(50, 50, 60)
	end
end)

local flyConnection
local function fly()
	local root = character:FindFirstChild("HumanoidRootPart")
	if not root then return end

	local bodyVelocity = Instance.new("BodyVelocity")
	bodyVelocity.MaxForce = Vector3.new(100000, 100000, 100000)
	bodyVelocity.Velocity = Vector3.new(0, 0, 0)
	bodyVelocity.Parent = root

	local bodyGyro = Instance.new("BodyGyro")
	bodyGyro.MaxTorque = Vector3.new(100000, 100000, 100000)
	bodyGyro.P = 10000
	bodyGyro.Parent = root

	flyConnection = RunService.Heartbeat:Connect(function()
		if not flyEnabled then
			bodyVelocity:Destroy()
			bodyGyro:Destroy()
			flyConnection:Disconnect()
			return
		end

		local camera = workspace.CurrentCamera
		local moveDirection = Vector3.new()

		if UserInputService:IsKeyDown(Enum.KeyCode.W) then moveDirection += camera.CFrame.LookVector end
		if UserInputService:IsKeyDown(Enum.KeyCode.S) then moveDirection -= camera.CFrame.LookVector end
		if UserInputService:IsKeyDown(Enum.KeyCode.A) then moveDirection -= camera.CFrame.RightVector end
		if UserInputService:IsKeyDown(Enum.KeyCode.D) then moveDirection += camera.CFrame.RightVector end
		if UserInputService:IsKeyDown(Enum.KeyCode.Space) then moveDirection += Vector3.new(0, 1, 0) end
		if UserInputService:IsKeyDown(Enum.KeyCode.LeftShift) then moveDirection -= Vector3.new(0, 1, 0) end

		bodyVelocity.Velocity = moveDirection * 50
		bodyGyro.CFrame = camera.CFrame
	end)
end

RunService.Heartbeat:Connect(function()
	if flyEnabled and not flyConnection then
		fly()
	end
end)

-- FullBright
createButton("FullBright", function()
	local lighting = game:GetService("Lighting")
	lighting.Brightness = 2
	lighting.ClockTime = 14
	lighting.FogEnd = 100000
	lighting.GlobalShadows = false
	lighting.OutdoorAmbient = Color3.fromRGB(128, 128, 128)
end)

-- ESP Functionality
local function toggleESP(state)
	for _, plr in pairs(Players:GetPlayers()) do
		if plr ~= player and plr.Character then
			local highlight = plr.Character:FindFirstChild("dramESPHighlight")
			if state then
				if not highlight then
					local hl = Instance.new("Highlight")
					hl.Name = "dramESPHighlight"
					hl.FillTransparency = 1
					hl.OutlineColor = Color3.fromRGB(0, 255, 255)
					hl.OutlineTransparency = 0
					hl.Parent = plr.Character
				end
			else
				if highlight then highlight:Destroy() end
			end
		end
	end
end

local espBtn = createButton("ESP: OFF", function()
	espEnabled = not espEnabled
	toggleESP(espEnabled)
	if espEnabled then
		espBtn.Text = "ESP: ON"
		espBtn.BackgroundColor3 = Color3.fromRGB(50, 200, 50)
	else
		espBtn.Text = "ESP: OFF"
		espBtn.BackgroundColor3 = Color3.fromRGB(50, 50, 60)
	end
end)

Players.PlayerAdded:Connect(function(plr)
	plr.CharacterAdded:Connect(function()
		if espEnabled then
			task.wait(1)
			toggleESP(true)
		end
	end)
end)

-- Reset Character
createButton("Reset Character", function()
	if humanoid then humanoid.Health = 0 end
end)

-- Toggle GUI Keybind (Right Ctrl)
UserInputService.InputBegan:Connect(function(input, gameProcessed)
	if not gameProcessed and input.KeyCode == Enum.KeyCode.RightControl then
		mainFrame.Visible = not mainFrame.Visible
	end
end)

-- Auto update scroll
listLayout:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(function()
	scrollFrame.CanvasSize = UDim2.new(0, 0, 0, listLayout.AbsoluteContentSize.Y + 10)
end)

scrollFrame.CanvasSize = UDim2.new(0, 0, 0, listLayout.AbsoluteContentSize.Y + 10)

print("dramGUI načteno! Stiskni pravý Ctrl pro zobrazení/skrytí GUI")

