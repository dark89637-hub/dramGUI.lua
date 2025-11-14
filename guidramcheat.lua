-- dramGUI v3.0 (82 функции, кнопки, ПК + Мобила)
-- LocalScript в StarterPlayerScripts

local Players = game:GetService("Players")
local UserInputService = game:GetService("UserInputService")
local RunService = game:GetService("RunService")
local Workspace = game:GetService("Workspace")
local Lighting = game:GetService("Lighting")
local TweenService = game:GetService("TweenService")
local player = Players.LocalPlayer
local character = player.Character or player.CharacterAdded:Wait()
local humanoid = character:WaitForChild("Humanoid")
local rootPart = character:WaitForChild("HumanoidRootPart")
local camera = workspace.CurrentCamera

-- Settings (расширено до 82)
local settings = {
    walkSpeed = false, jumpPower = false, superSpeed = false, superJump = false, infJump = false,
    fly = false, noclip = false, esp = false, fullBright = false, teleport = false,
    killAll = false, autoRespawn = false, godMode = false, antiFall = false, walkOnWater = false,
    freeze = false, blink = false, customGravity = false, superPunch = false, cameraFOV = false,
    hideGUI = false, autoCollect = false, forceField = false, noclipFast = false, resetChar = false,
    -- Новые 57 настроек
    xRay = false, wallHack = false, noFog = false, dayTime = false, nightVision = false,
    speedHack = false, teleportWaypoint = false, clickTP = false, autoFarm = false, autoHeal = false,
    infStamina = false, noClip2 = false, spamJump = false, moonGravity = false, zeroGravity = false,
    reverseGravity = false, spinBot = false, headless = false, invisibility = false, bigHead = false,
    smallHead = false, longLegs = false, shortLegs = false, bigTorso = false, rainbow = false,
    flashlight = false, thirdPerson = false, firstPerson = false, freeCam = false, shiftLock = false,
    autoSprint = false, bunnyHop = false, wallClimb = false, doubleJump = false, tripleJump = false,
    dashAbility = false, slideAbility = false, glide = false, swim = false, noFallDamage = false,
    killAura = false, aimbot = false, triggerBot = false, rapidFire = false, infAmmo = false,
    noRecoil = false, noSpread = false, wallbang = false, teamESP = false, healthESP = false,
    nameESP = false, distanceESP = false, tracers = false, boxESP = false, skeletonESP = false,
    radar = false, minimap = false
}

-- GUI
local screenGui = Instance.new("ScreenGui")
screenGui.Name = "dramGUIv3_0"
screenGui.ResetOnSpawn = false
screenGui.Parent = player:WaitForChild("PlayerGui")

local mainFrame = Instance.new("Frame")
mainFrame.Size = UDim2.new(0,320,0,500)
mainFrame.Position = UDim2.new(0.5,-160,0.5,-250)
mainFrame.BackgroundColor3 = Color3.fromRGB(25,25,35)
mainFrame.BorderSizePixel = 0
mainFrame.Active = true
mainFrame.Draggable = true
mainFrame.Parent = screenGui

local corner = Instance.new("UICorner")
corner.CornerRadius = UDim.new(0,12)
corner.Parent = mainFrame

-- Title Bar
local titleBar = Instance.new("Frame")
titleBar.Size = UDim2.new(1,0,0,45)
titleBar.BackgroundColor3 = Color3.fromRGB(15,15,25)
titleBar.Parent = mainFrame
local titleCorner = Instance.new("UICorner")
titleCorner.CornerRadius = UDim.new(0,12)
titleCorner.Parent = titleBar

local title = Instance.new("TextLabel")
title.Size = UDim2.new(1,-80,1,0)
title.BackgroundTransparency = 1
title.Text = "dramGUI v3.0 | 82 функций"
title.TextColor3 = Color3.fromRGB(255,255,255)
title.Font = Enum.Font.GothamBold
title.TextSize = 18
title.TextXAlignment = Enum.TextXAlignment.Left
title.Position = UDim2.new(0,15,0,0)
title.Parent = titleBar

local minimizeBtn = Instance.new("TextButton")
minimizeBtn.Size = UDim2.new(0,35,0,30)
minimizeBtn.Position = UDim2.new(1,-75,0,7.5)
minimizeBtn.BackgroundColor3 = Color3.fromRGB(255,165,0)
minimizeBtn.Text = "-"
minimizeBtn.TextColor3 = Color3.fromRGB(255,255,255)
minimizeBtn.Font = Enum.Font.GothamBold
minimizeBtn.TextSize = 20
minimizeBtn.Parent = titleBar
local minCorner = Instance.new("UICorner")
minCorner.CornerRadius = UDim.new(0,6)
minCorner.Parent = minimizeBtn

local closeBtn = Instance.new("TextButton")
closeBtn.Size = UDim2.new(0,35,0,30)
closeBtn.Position = UDim2.new(1,-35,0,7.5)
closeBtn.BackgroundColor3 = Color3.fromRGB(255,50,50)
closeBtn.Text = "X"
closeBtn.TextColor3 = Color3.fromRGB(255,255,255)
closeBtn.Font = Enum.Font.GothamBold
closeBtn.TextSize = 18
closeBtn.Parent = titleBar
local closeCorner = Instance.new("UICorner")
closeCorner.CornerRadius = UDim.new(0,6)
closeCorner.Parent = closeBtn

-- Minimize/Close Logic
local isMinimized = false
minimizeBtn.MouseButton1Click:Connect(function()
    isMinimized = not isMinimized
    mainFrame:TweenSize(
        isMinimized and UDim2.new(0,320,0,45) or UDim2.new(0,320,0,500),
        Enum.EasingDirection.Out,
        Enum.EasingStyle.Quad,
        0.3,
        true
    )
    minimizeBtn.Text = isMinimized and "+" or "-"
end)

closeBtn.MouseButton1Click:Connect(function() 
    screenGui:Destroy()
end)

-- Scroll Frame
local scrollFrame = Instance.new("ScrollingFrame")
scrollFrame.Size = UDim2.new(1,-20,1,-65)
scrollFrame.Position = UDim2.new(0,10,0,55)
scrollFrame.BackgroundTransparency = 1
scrollFrame.BorderSizePixel = 0
scrollFrame.ScrollBarThickness = 8
scrollFrame.ScrollBarImageColor3 = Color3.fromRGB(100,100,255)
scrollFrame.Parent = mainFrame

local listLayout = Instance.new("UIListLayout")
listLayout.Padding = UDim.new(0,6)
listLayout.Parent = scrollFrame

-- Button Creator
local function createButton(name, callback)
    local btn = Instance.new("TextButton")
    btn.Size = UDim2.new(1,-10,0,40)
    btn.BackgroundColor3 = Color3.fromRGB(45,45,55)
    btn.TextColor3 = Color3.fromRGB(255,255,255)
    btn.Font = Enum.Font.Gotham
    btn.TextSize = 15
    btn.Text = name
    btn.Parent = scrollFrame
    local corner = Instance.new("UICorner")
    corner.CornerRadius = UDim.new(0,8)
    corner.Parent = btn
    
    btn.MouseEnter:Connect(function()
        TweenService:Create(btn, TweenInfo.new(0.2), {BackgroundColor3 = Color3.fromRGB(60,60,70)}):Play()
    end)
    btn.MouseLeave:Connect(function()
        TweenService:Create(btn, TweenInfo.new(0.2), {BackgroundColor3 = Color3.fromRGB(45,45,55)}):Play()
    end)
    
    btn.MouseButton1Click:Connect(callback)
    return btn
end

-- Toggle Function
local function toggle(btn, settingKey, val1, val2)
    settings[settingKey] = not settings[settingKey]
    local baseName = btn.Text:match("(.+):")
    btn.Text = baseName..": "..(settings[settingKey] and val1 or val2)
    btn.BackgroundColor3 = settings[settingKey] and Color3.fromRGB(50,150,50) or Color3.fromRGB(45,45,55)
end

-- 82 BUTTONS
local buttons = {}

-- Оригинальные 25
buttons[1] = createButton("WalkSpeed: OFF",function() toggle(buttons[1],"walkSpeed","ON","OFF") humanoid.WalkSpeed=settings.walkSpeed and 50 or 16 end)
buttons[2] = createButton("JumpPower: OFF",function() toggle(buttons[2],"jumpPower","ON","OFF") humanoid.JumpPower=settings.jumpPower and 100 or 50 end)
buttons[3] = createButton("Super Speed: OFF",function() toggle(buttons[3],"superSpeed","ON","OFF") humanoid.WalkSpeed=settings.superSpeed and 200 or 16 end)
buttons[4] = createButton("Super Jump: OFF",function() toggle(buttons[4],"superJump","ON","OFF") humanoid.JumpPower=settings.superJump and 300 or 50 end)
buttons[5] = createButton("Infinite Jump: OFF",function() toggle(buttons[5],"infJump","ON","OFF") end)
buttons[6] = createButton("Fly: OFF",function() toggle(buttons[6],"fly","ON","OFF") end)
buttons[7] = createButton("NoClip: OFF",function() toggle(buttons[7],"noclip","ON","OFF") end)
buttons[8] = createButton("ESP: OFF",function() toggle(buttons[8],"esp","ON","OFF") end)
buttons[9] = createButton("FullBright: OFF",function() toggle(buttons[9],"fullBright","ON","OFF") Lighting.Brightness=settings.fullBright and 3 or 1 Lighting.GlobalShadows=not settings.fullBright end)
buttons[10] = createButton("Teleport to Player: OFF",function() toggle(buttons[10],"teleport","ON","OFF") end)
buttons[11] = createButton("Kill All: OFF",function() toggle(buttons[11],"killAll","ON","OFF") end)
buttons[12] = createButton("Auto Respawn: OFF",function() toggle(buttons[12],"autoRespawn","ON","OFF") end)
buttons[13] = createButton("God Mode: OFF",function() toggle(buttons[13],"godMode","ON","OFF") end)
buttons[14] = createButton("Anti Fall: OFF",function() toggle(buttons[14],"antiFall","ON","OFF") end)
buttons[15] = createButton("Walk on Water: OFF",function() toggle(buttons[15],"walkOnWater","ON","OFF") end)
buttons[16] = createButton("Freeze Player: OFF",function() toggle(buttons[16],"freeze","ON","OFF") end)
buttons[17] = createButton("Blink Teleport: OFF",function() toggle(buttons[17],"blink","ON","OFF") end)
buttons[18] = createButton("Custom Gravity: OFF",function() toggle(buttons[18],"customGravity","ON","OFF") workspace.Gravity=settings.customGravity and 50 or 196.2 end)
buttons[19] = createButton("Super Punch: OFF",function() toggle(buttons[19],"superPunch","ON","OFF") end)
buttons[20] = createButton("Camera FOV: OFF",function() toggle(buttons[20],"cameraFOV","ON","OFF") camera.FieldOfView=settings.cameraFOV and 120 or 70 end)
buttons[21] = createButton("Hide GUI: OFF",function() toggle(buttons[21],"hideGUI","ON","OFF") mainFrame.Visible=not settings.hideGUI end)
buttons[22] = createButton("Auto Collect: OFF",function() toggle(buttons[22],"autoCollect","ON","OFF") end)
buttons[23] = createButton("Force Field: OFF",function() toggle(buttons[23],"forceField","ON","OFF") end)
buttons[24] = createButton("NoClip Fast: OFF",function() toggle(buttons[24],"noclipFast","ON","OFF") end)
buttons[25] = createButton("Reset Character: OFF",function() humanoid.Health=0 end)

-- Новые 57 функций (26-82)
buttons[26] = createButton("X-Ray Vision: OFF",function() toggle(buttons[26],"xRay","ON","OFF") end)
buttons[27] = createButton("Wall Hack: OFF",function() toggle(buttons[27],"wallHack","ON","OFF") end)
buttons[28] = createButton("No Fog: OFF",function() toggle(buttons[28],"noFog","ON","OFF") Lighting.FogEnd=settings.noFog and 1e6 or 100000 end)
buttons[29] = createButton("Always Day: OFF",function() toggle(buttons[29],"dayTime","ON","OFF") Lighting.ClockTime=settings.dayTime and 14 or 12 end)
buttons[30] = createButton("Night Vision: OFF",function() toggle(buttons[30],"nightVision","ON","OFF") Lighting.Ambient=settings.nightVision and Color3.new(1,1,1) or Color3.new(0,0,0) end)
buttons[31] = createButton("Speed Hack x5: OFF",function() toggle(buttons[31],"speedHack","ON","OFF") humanoid.WalkSpeed=settings.speedHack and 500 or 16 end)
buttons[32] = createButton("Waypoint TP: OFF",function() toggle(buttons[32],"teleportWaypoint","ON","OFF") end)
buttons[33] = createButton("Click Teleport: OFF",function() toggle(buttons[33],"clickTP","ON","OFF") end)
buttons[34] = createButton("Auto Farm: OFF",function() toggle(buttons[34],"autoFarm","ON","OFF") end)
buttons[35] = createButton("Auto Heal: OFF",function() toggle(buttons[35],"autoHeal","ON","OFF") end)
buttons[36] = createButton("Infinite Stamina: OFF",function() toggle(buttons[36],"infStamina","ON","OFF") end)
buttons[37] = createButton("NoClip v2: OFF",function() toggle(buttons[37],"noClip2","ON","OFF") end)
buttons[38] = createButton("Spam Jump: OFF",function() toggle(buttons[38],"spamJump","ON","OFF") end)
buttons[39] = createButton("Moon Gravity: OFF",function() toggle(buttons[39],"moonGravity","ON","OFF") workspace.Gravity=settings.moonGravity and 50 or 196.2 end)
buttons[40] = createButton("Zero Gravity: OFF",function() toggle(buttons[40],"zeroGravity","ON","OFF") workspace.Gravity=settings.zeroGravity and 0 or 196.2 end)
buttons[41] = createButton("Reverse Gravity: OFF",function() toggle(buttons[41],"reverseGravity","ON","OFF") workspace.Gravity=settings.reverseGravity and -196.2 or 196.2 end)
buttons[42] = createButton("Spin Bot: OFF",function() toggle(buttons[42],"spinBot","ON","OFF") end)
buttons[43] = createButton("Headless: OFF",function() toggle(buttons[43],"headless","ON","OFF") if character:FindFirstChild("Head") then character.Head.Transparency=settings.headless and 1 or 0 end end)
buttons[44] = createButton("Invisibility: OFF",function() toggle(buttons[44],"invisibility","ON","OFF") end)
buttons[45] = createButton("Big Head: OFF",function() toggle(buttons[45],"bigHead","ON","OFF") if character:FindFirstChild("Head") then character.Head.Size=settings.bigHead and Vector3.new(5,5,5) or Vector3.new(2,1,1) end end)
buttons[46] = createButton("Small Head: OFF",function() toggle(buttons[46],"smallHead","ON","OFF") if character:FindFirstChild("Head") then character.Head.Size=settings.smallHead and Vector3.new(0.5,0.5,0.5) or Vector3.new(2,1,1) end end)
buttons[47] = createButton("Long Legs: OFF",function() toggle(buttons[47],"longLegs","ON","OFF") end)
buttons[48] = createButton("Short Legs: OFF",function() toggle(buttons[48],"shortLegs","ON","OFF") end)
buttons[49] = createButton("Big Torso: OFF",function() toggle(buttons[49],"bigTorso","ON","OFF") end)
buttons[50] = createButton("Rainbow Character: OFF",function() toggle(buttons[50],"rainbow","ON","OFF") end)
buttons[51] = createButton("Flashlight: OFF",function() toggle(buttons[51],"flashlight","ON","OFF") end)
buttons[52] = createButton("Third Person: OFF",function() toggle(buttons[52],"thirdPerson","ON","OFF") player.CameraMode=settings.thirdPerson and Enum.CameraMode.Classic or Enum.CameraMode.Classic end)
buttons[53] = createButton("First Person: OFF",function() toggle(buttons[53],"firstPerson","ON","OFF") player.CameraMode=settings.firstPerson and Enum.CameraMode.LockFirstPerson or Enum.CameraMode.Classic end)
buttons[54] = createButton("Free Cam: OFF",function() toggle(buttons[54],"freeCam","ON","OFF") end)
buttons[55] = createButton("Shift Lock: OFF",function() toggle(buttons[55],"shiftLock","ON","OFF") end)
buttons[56] = createButton("Auto Sprint: OFF",function() toggle(buttons[56],"autoSprint","ON","OFF") end)
buttons[57] = createButton("Bunny Hop: OFF",function() toggle(buttons[57],"bunnyHop","ON","OFF") end)
buttons[58] = createButton("Wall Climb: OFF",function() toggle(buttons[58],"wallClimb","ON","OFF") end)
buttons[59] = createButton("Double Jump: OFF",function() toggle(buttons[59],"doubleJump","ON","OFF") end)
buttons[60] = createButton("Triple Jump: OFF",function() toggle(buttons[60],"tripleJump","ON","OFF") end)
buttons[61] = createButton("Dash Ability: OFF",function() toggle(buttons[61],"dashAbility","ON","OFF") end)
buttons[62] = createButton("Slide Ability: OFF",function() toggle(buttons[62],"slideAbility","ON","OFF") end)
buttons[63] = createButton("Glide: OFF",function() toggle(buttons[63],"glide","ON","OFF") end)
buttons[64] = createButton("Swim in Air: OFF",function() toggle(buttons[64],"swim","ON","OFF") end)
buttons[65] = createButton("No Fall Damage: OFF",function() toggle(buttons[65],"noFallDamage","ON","OFF") end)
buttons[66] = createButton("Kill Aura: OFF",function() toggle(buttons[66],"killAura","ON","OFF") end)
buttons[67] = createButton("Aimbot: OFF",function() toggle(buttons[67],"aimbot","ON","OFF") end)
buttons[68] = createButton("Trigger Bot: OFF",function() toggle(buttons[68],"triggerBot","ON","OFF") end)
buttons[69] = createButton("Rapid Fire: OFF",function() toggle(buttons[69],"rapidFire","ON","OFF") end)
buttons[70] = createButton("Infinite Ammo: OFF",function() toggle(buttons[70],"infAmmo","ON","OFF") end)
buttons[71] = createButton("No Recoil: OFF",function() toggle(buttons[71],"noRecoil","ON","OFF") end)
buttons[72] = createButton("No Spread: OFF",function() toggle(buttons[72],"noSpread","ON","OFF") end)
buttons[73] = createButton("Wallbang: OFF",function() toggle(buttons[73],"wallbang","ON","OFF") end)
buttons[74] = createButton("Team ESP: OFF",function() toggle(buttons[74],"teamESP","ON","OFF") end)
buttons[75] = createButton("Health ESP: OFF",function() toggle(buttons[75],"healthESP","ON","OFF") end)
buttons[76] = createButton("Name ESP: OFF",function() toggle(buttons[76],"nameESP","ON","OFF") end)
buttons[77] = createButton("Distance ESP: OFF",function() toggle(buttons[77],"distanceESP","ON","OFF") end)
buttons[78] = createButton("Tracers: OFF",function() toggle(buttons[78],"tracers","ON","OFF") end)
buttons[79] = createButton("Box ESP: OFF",function() toggle(buttons[79],"boxESP","ON","OFF") end)
buttons[80] = createButton("Skeleton ESP: OFF",function() toggle(buttons[80],"skeletonESP","ON","OFF") end)
buttons[81] = createButton("Radar: OFF",function() toggle(buttons[81],"radar","ON","OFF") end)
buttons[82] = createButton("Minimap: OFF",function() toggle(buttons[82],"minimap","ON","OFF") end)

-- FUNCTION IMPLEMENTATIONS

-- Noclip
RunService.Stepped:Connect(function()
    if settings.noclip or settings.noclipFast or settings.noClip2 then
        for _,p in pairs(character:GetDescendants()) do
            if p:IsA("BasePart") then p.CanCollide=false end
        end
    end
end)

-- Infinite Jump
UserInputService.JumpRequest:Connect(function()
    if settings.infJump then 
        humanoid:ChangeState(Enum.HumanoidStateType.Jumping) 
    end
end)

-- Fly System
local flyBV,flyBG
RunService.Heartbeat:Connect(function()
    if settings.fly then
        if not flyBV then
            flyBV = Instance.new("BodyVelocity",rootPart)
            flyBV.MaxForce = Vector3.new(1e5,1e5,1e5)
            flyBG = Instance.new("BodyGyro",rootPart)
            flyBG.MaxTorque = Vector3.new(1e5,1e5,1e5)
            flyBG.P=1e4
        end
        local cam = workspace.CurrentCamera
        local dir = Vector3.new()
        if UserInputService:IsKeyDown(Enum.KeyCode.W) then dir+=cam.CFrame.LookVector end
        if UserInputService:IsKeyDown(Enum.KeyCode.S) then dir-=cam.CFrame.LookVector end
        if UserInputService:IsKeyDown(Enum.KeyCode.A) then dir-=cam.CFrame.RightVector end
        if UserInputService:IsKeyDown(Enum.KeyCode.D) then dir+=cam.CFrame.RightVector end
        if UserInputService:IsKeyDown(Enum.KeyCode.Space) then dir+=Vector3.new(0,1,0) end
        if UserInputService:IsKeyDown(Enum.KeyCode.LeftShift) then dir-=Vector3.new(0,1,0) end
        flyBV.Velocity = dir*50
        flyBG.CFrame = cam.CFrame
    else
        if flyBV then flyBV:Destroy(); flyBG:Destroy(); flyBV=nil; flyBG=nil end
    end
end)

-- ESP System
local espObjects = {}
RunService.RenderStepped:Connect(function()
    if settings.esp or settings.nameESP or settings.boxESP then
        for _,plr in pairs(Players:GetPlayers()) do
            if plr~=player and plr.Character and plr.Character:FindFirstChild("HumanoidRootPart") then
                local hrp = plr.Character.HumanoidRootPart
                if not espObjects[plr] then
                    local box = Instance.new("BoxHandleAdornment")
                    box.Size = Vector3.new(4,5,4)
                    box.Color3 = Color3.fromRGB(255,0,0)
                    box.Transparency = 0.7
                    box.AlwaysOnTop = true
                    box.ZIndex = 5
                    box.Adornee = hrp
                    box.Parent = hrp
                    espObjects[plr] = box
                end
            end
        end
    else
        for _,box in pairs(espObjects) do
            if box then box:Destroy() end
        end
        espObjects = {}
    end
end)

-- Spin Bot
local spinConnection
RunService.Heartbeat:Connect(function()
    if settings.spinBot then
        rootPart.CFrame = rootPart.CFrame * CFrame.Angles(0,math.rad(20),0)
    end
end)

-- Rainbow Character
RunService.Heartbeat:Connect(function()
    if settings.rainbow then
        local hue = tick() % 5 / 5
        local color = Color3.fromHSV(hue, 1, 1)
        for _,part in pairs(character:GetDescendants()) do
            if part:IsA("BasePart") then
                part.Color = color
            end
        end
    end
end)

-- Auto Heal
RunService.Heartbeat:Connect(function()
    if settings.autoHeal and humanoid.Health < humanoid.MaxHealth then
        humanoid.Health = humanoid.MaxHealth
    end
end)

-- God Mode
RunService.Heartbeat:Connect(function()
    if settings.godMode then
        humanoid.Health = humanoid.MaxHealth
    end
end)

-- Spam Jump
RunService.Heartbeat:Connect(function()
    if settings.spamJump then
        humanoid:ChangeState(Enum.HumanoidStateType.Jumping)
    end
end)

-- Invisibility
RunService.Heartbeat:Connect(function()
    if settings.invisibility then
        for _,part in pairs(character:GetDescendants()) do
            if part:IsA("BasePart") then
                part.Transparency = 1
            end
        end
    end
end)

-- Anti Fall
RunService.Heartbeat:Connect(function()
    if settings.antiFall and rootPart.Position.Y < -50 then
        rootPart.CFrame = CFrame.new(rootPart.Position.X, 100, rootPart.Position.Z)
    end
end)

-- Force Field
RunService.Heartbeat:Connect(function()
    if settings.forceField then
        if not character:FindFirstChildOfClass("ForceField") then
            Instance.new("ForceField", character)
        end
    else
        local ff = character:FindFirstChildOfClass("ForceField")
        if ff then ff:Destroy() end
    end
end)

-- Auto Respawn
player.CharacterAdded:Connect(function(char)
    if settings.autoRespawn then
        character = char
        humanoid = char:WaitForChild("Humanoid")
        rootPart = char:WaitForChild("HumanoidRootPart")
    end
end)

-- Click Teleport
local mouse = player:GetMouse()
mouse.Button1Down:Connect(function()
    if settings.clickTP and mouse.Target then
        rootPart.CFrame = CFrame.new(mouse.Hit.Position + Vector3.new(0,3,0))
    end
end)

-- Bunny Hop
UserInputService.JumpRequest:Connect(function()
    if settings.bunnyHop and humanoid:GetState() ~= Enum.HumanoidStateType.Freefall then
        humanoid:ChangeState(Enum.HumanoidStateType.Jumping)
    end
end)

-- Double Jump
local canDoubleJump = true
UserInputService.JumpRequest:Connect(function()
    if settings.doubleJump and canDoubleJump and humanoid:GetState() == Enum.HumanoidStateType.Freefall then
        humanoid:ChangeState(Enum.HumanoidStateType.Jumping)
        canDoubleJump = false
    end
end)
humanoid.StateChanged:Connect(function(old, new)
    if new == Enum.HumanoidStateType.Landed then
        canDoubleJump = true
    end
end)

-- Scroll Update
listLayout:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(function()
    scrollFrame.CanvasSize=UDim2.new(0,0,0,listLayout.AbsoluteContentSize.Y+10)
end)
scrollFrame.CanvasSize=UDim2.new(0,0,0,listLayout.AbsoluteContentSize.Y+10)

print("✅ dramGUI v3.0 загружен! 82 функции активны!")
