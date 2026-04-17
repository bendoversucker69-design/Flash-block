-- L HUB: INTEGRATED EDITION (HYPER-SPEED)
-- Fastest Possible Reset + Flash TP + Auto Steal

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local ProximityPromptService = game:GetService("ProximityPromptService")
local player = Players.LocalPlayer
local PlayerGui = player:WaitForChild("PlayerGui")
local camera = workspace.CurrentCamera

local autoStealActive = false
local balloonEnabled = false
local deathCoords = CFrame.new(1000000, 1000000, 1000000) -- Further void distance

-- 1. SETUP CORE GUI
local sg = Instance.new("ScreenGui")
sg.Name = "L_Hub_Integrated"
sg.ResetOnSpawn = false
sg.DisplayOrder = 999
if not pcall(function() sg.Parent = game:GetService("CoreGui") end) then
	sg.Parent = PlayerGui
end

local function makeStroke(parent)
	local st = Instance.new("UIStroke", parent)
	st.Thickness = 2.5
	st.Color = Color3.fromRGB(170, 0, 255)
	local g = Instance.new("UIGradient")
	g.Color = ColorSequence.new({
		ColorSequenceKeypoint.new(0, Color3.fromRGB(170, 0, 255)),
		ColorSequenceKeypoint.new(0.5, Color3.fromRGB(50, 0, 100)),
		ColorSequenceKeypoint.new(1, Color3.fromRGB(170, 0, 255))
	})
	g.Parent = st
	task.spawn(function()
		while task.wait() do
			for i = 0, 360, 5 do -- Faster spin
				g.Rotation = i
				task.wait()
			end
		end
	end)
end

-- 2. BUILD MAIN UI
local mainFrame = Instance.new("Frame")
mainFrame.Size = UDim2.new(0, 180, 0, 185)
mainFrame.Position = UDim2.new(1, -195, 0.4, 0)
mainFrame.BackgroundColor3 = Color3.fromRGB(10, 10, 12)
mainFrame.BorderSizePixel = 0
mainFrame.Active = true
mainFrame.Draggable = true 
mainFrame.Parent = sg
Instance.new("UICorner", mainFrame).CornerRadius = UDim.new(0, 10)
makeStroke(mainFrame)

local titleLabel = Instance.new("TextLabel")
titleLabel.Size = UDim2.new(1, 0, 0, 35)
titleLabel.BackgroundTransparency = 1
titleLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
titleLabel.Text = "L hub"
titleLabel.Font = Enum.Font.GothamBold
titleLabel.TextSize = 16
titleLabel.Parent = mainFrame

local tpBtn = Instance.new("TextButton")
tpBtn.Size = UDim2.new(1, -20, 0, 40)
tpBtn.Position = UDim2.new(0, 10, 0, 40)
tpBtn.BackgroundColor3 = Color3.fromRGB(25, 20, 35)
tpBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
tpBtn.Text = "Flash TP"
tpBtn.Font = Enum.Font.GothamBold
tpBtn.TextSize = 12
tpBtn.Parent = mainFrame
Instance.new("UICorner", tpBtn).CornerRadius = UDim.new(0, 6)

local resetBtn = Instance.new("TextButton")
resetBtn.Size = UDim2.new(1, -20, 0, 40)
resetBtn.Position = UDim2.new(0, 10, 0, 85)
resetBtn.BackgroundColor3 = Color3.fromRGB(45, 0, 0) -- Brighter Red for Danger
resetBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
resetBtn.Text = "HYPER RESET"
resetBtn.Font = Enum.Font.GothamBold
resetBtn.TextSize = 12
resetBtn.Parent = mainFrame
Instance.new("UICorner", resetBtn).CornerRadius = UDim.new(0, 6)

local balloonBtn = Instance.new("TextButton")
balloonBtn.Size = UDim2.new(1, -20, 0, 35)
balloonBtn.Position = UDim2.new(0, 10, 0, 130)
balloonBtn.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
balloonBtn.TextColor3 = Color3.fromRGB(120, 120, 120)
balloonBtn.Text = "o  Reset On Balloon"
balloonBtn.Font = Enum.Font.GothamBold
balloonBtn.TextSize = 11
balloonBtn.Parent = mainFrame
Instance.new("UICorner", balloonBtn).CornerRadius = UDim.new(0, 6)

-- 3. HYPER-SPEED RESET LOGIC
local function tpAndDie()
	local char = player.Character
	local hum = char and char:FindFirstChildOfClass("Humanoid")
	local hrp = char and char:FindFirstChild("HumanoidRootPart")
	
	if hum and hrp then
		-- Method: State Change (Faster than setting Health = 0)
		hum:ChangeState(Enum.HumanoidStateType.Dead)
		hum.Health = 0
		hrp.CFrame = deathCoords
		
		-- Direct cleanup/void snap
		task.spawn(function()
			for i = 1, 5 do
				hrp.CFrame = deathCoords
				RunService.Stepped:Wait()
			end
		end)
	end
end

-- 4. BUTTON CONNECTIONS
tpBtn.MouseButton1Click:Connect(function()
    local char = player.Character
    if not char or not char:FindFirstChild("HumanoidRootPart") then return end
    local hum = char:WaitForChild("Humanoid")
    local root = char.HumanoidRootPart

    camera.CameraType = Enum.CameraType.Scriptable
    camera.CFrame = CFrame.new(-342.018, -2.532, 77.531, 0.970, 0.057, -0.235, 0.000, 0.971, 0.237, 0.242, -0.230, 0.943)
    task.delay(0.03, function() camera.CameraType = Enum.CameraType.Custom end)

    local carpet = player.Backpack:FindFirstChild("Flying Carpet") or char:FindFirstChild("Flying Carpet")
    if carpet then hum:EquipTool(carpet) end
    root.CFrame = CFrame.new(-340.78, -7.00, 65.33)

    autoStealActive = true
    task.delay(2.5, function() autoStealActive = false end)

    task.wait(0.2)
    local flash = player.Backpack:FindFirstChild("Flash Teleport") or char:FindFirstChild("Flash Teleport")
    if flash then
        hum:EquipTool(flash)
        flash:Activate()
    end
end)

resetBtn.MouseButton1Click:Connect(tpAndDie)

balloonBtn.MouseButton1Click:Connect(function()
	balloonEnabled = not balloonEnabled
	balloonBtn.TextColor3 = balloonEnabled and Color3.fromRGB(255, 255, 255) or Color3.fromRGB(120, 120, 120)
	balloonBtn.Text = balloonEnabled and "●  Reset On Balloon" or "o  Reset On Balloon"
end)

-- 5. UTILITY
ProximityPromptService.PromptShown:Connect(function(prompt)
    if autoStealActive and prompt.Parent and prompt.Parent.Name == "PromptAttachment" then
        fireproximityprompt(prompt)
    end
end)

local function checkText(text)
	if balloonEnabled and string.find(string.lower(text), 'ran "balloon" on you!') then
		tpAndDie()
	end
end

local function setupGuiWatcher(gui)
	gui.DescendantAdded:Connect(function(desc)
		if desc:IsA("TextLabel") or desc:IsA("TextButton") then
			checkText(desc.Text)
			desc:GetPropertyChangedSignal("Text"):Connect(function() checkText(desc.Text) end)
		end
	end)
end

for _, gui in ipairs(PlayerGui:GetChildren()) do setupGuiWatcher(gui) end
PlayerGui.ChildAdded:Connect(setupGuiWatcher)
