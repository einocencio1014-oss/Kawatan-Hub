-- Kawatan Hub (Glass UI)

local player = game.Players.LocalPlayer
local UIS = game:GetService("UserInputService")
local char = player.Character or player.CharacterAdded:Wait()

local gui = Instance.new("ScreenGui", player.PlayerGui)
gui.Name = "KawatanHub"

-- MAIN WINDOW
local main = Instance.new("Frame", gui)
main.Size = UDim2.new(0,420,0,260)
main.Position = UDim2.new(0.5,-210,0.5,-130)
main.BackgroundColor3 = Color3.fromRGB(20,40,70)
main.Active = true
main.Draggable = true

local grad = Instance.new("UIGradient", main)
grad.Color = ColorSequence.new{
	ColorSequenceKeypoint.new(0,Color3.fromRGB(70,140,255)),
	ColorSequenceKeypoint.new(1,Color3.fromRGB(15,40,90))
}

local corner = Instance.new("UICorner", main)
corner.CornerRadius = UDim.new(0,12)

-- TITLE BAR (SEPARATE)
local titleBar = Instance.new("Frame", main)
titleBar.Size = UDim2.new(1,0,0,40)
titleBar.BackgroundColor3 = Color3.fromRGB(90,170,255)

local title = Instance.new("TextLabel", titleBar)
title.Size = UDim2.new(1,0,1,0)
title.BackgroundTransparency = 1
title.Text = "Kawatan Hub"
title.TextScaled = true
title.TextColor3 = Color3.new(1,1,1)
title.Font = Enum.Font.GothamBold

-- MENU PANEL (LEFT)
local menu = Instance.new("Frame", main)
menu.Size = UDim2.new(0,180,0,170)
menu.Position = UDim2.new(0.03,0,0.2,0)
menu.BackgroundColor3 = Color3.fromRGB(30,70,130)

local menuLabel = Instance.new("TextLabel", menu)
menuLabel.Size = UDim2.new(1,0,0,25)
menuLabel.BackgroundTransparency = 1
menuLabel.Text = "Menu"
menuLabel.TextScaled = true
menuLabel.TextColor3 = Color3.new(1,1,1)

-- FLOAT PANEL (RIGHT)
local floatPanel = Instance.new("Frame", main)
floatPanel.Size = UDim2.new(0,180,0,170)
floatPanel.Position = UDim2.new(0.54,0,0.2,0)
floatPanel.BackgroundColor3 = Color3.fromRGB(40,90,160)

local floatLabel = Instance.new("TextLabel", floatPanel)
floatLabel.Size = UDim2.new(1,0,0,25)
floatLabel.BackgroundTransparency = 1
floatLabel.Text = "Float"
floatLabel.TextScaled = true
floatLabel.TextColor3 = Color3.new(1,1,1)

-- BOTTOM STEAL BAR
local stealBar = Instance.new("Frame", main)
stealBar.Size = UDim2.new(1,0,0,40)
stealBar.Position = UDim2.new(0,0,1,-40)
stealBar.BackgroundColor3 = Color3.fromRGB(70,140,255)

-- BUTTON MAKER
local function makeButton(parent,text,pos)
	local b = Instance.new("TextButton", parent)
	b.Size = UDim2.new(0.8,0,0,28)
	b.Position = pos
	b.Text = text
	b.BackgroundColor3 = Color3.fromRGB(90,170,255)
	b.TextColor3 = Color3.new(1,1,1)
	Instance.new("UICorner", b).CornerRadius = UDim.new(0,6)
	return b
end

-- SPEED
local speedBox = Instance.new("TextBox", menu)
speedBox.Size = UDim2.new(0.8,0,0,24)
speedBox.Position = UDim2.new(0.1,0,0.2,0)
speedBox.PlaceholderText = "Speed"

local speedBtn = makeButton(menu,"Apply Speed",UDim2.new(0.1,0,0.35,0))

speedBtn.MouseButton1Click:Connect(function()
	local hum = player.Character:FindFirstChild("Humanoid")
	local v = tonumber(speedBox.Text)
	if hum and v then hum.WalkSpeed = v end
end)

-- STEAL SPEED
local stealBox = Instance.new("TextBox", menu)
stealBox.Size = UDim2.new(0.8,0,0,24)
stealBox.Position = UDim2.new(0.1,0,0.5,0)
stealBox.PlaceholderText = "Steal Speed"

-- ANTI RAGDOLL
local anti = false
local antiBtn = makeButton(menu,"Anti Ragdoll: OFF",UDim2.new(0.1,0,0.65,0))

antiBtn.MouseButton1Click:Connect(function()
	anti = not anti
	antiBtn.Text = "Anti Ragdoll: "..(anti and "ON" or "OFF")
end)

task.spawn(function()
	while true do
		task.wait(0.2)
		if anti then
			local hum = player.Character and player.Character:FindFirstChildOfClass("Humanoid")
			if hum then hum:ChangeState(Enum.HumanoidStateType.GettingUp) end
		end
	end
end)

-- INFINITE JUMP
local infJump = false
local jumpBtn = makeButton(menu,"Infinite Jump: OFF",UDim2.new(0.1,0,0.82,0))

jumpBtn.MouseButton1Click:Connect(function()
	infJump = not infJump
	jumpBtn.Text = "Infinite Jump: "..(infJump and "ON" or "OFF")
end)

UIS.JumpRequest:Connect(function()
	if infJump then
		local hum = player.Character and player.Character:FindFirstChildOfClass("Humanoid")
		if hum then hum:ChangeState(Enum.HumanoidStateType.Jumping) end
	end
end)

-- FLOAT
local floating = false
local floatForce

local floatBtn = makeButton(floatPanel,"Toggle Float",UDim2.new(0.1,0,0.35,0))

floatBtn.MouseButton1Click:Connect(function()
	floating = not floating
	local root = player.Character:FindFirstChild("HumanoidRootPart")

	if floating and root then
		floatForce = Instance.new("BodyVelocity")
		floatForce.Velocity = Vector3.new(0,6,0)
		floatForce.MaxForce = Vector3.new(0,5000,0)
		floatForce.Parent = root
	else
		if floatForce then floatForce:Destroy() end
	end
end)

-- AUTO STEAL LEFT
local stealLeft = Instance.new("TextButton", stealBar)
stealLeft.Size = UDim2.new(0.45,0,0.8,0)
stealLeft.Position = UDim2.new(0.03,0,0.1,0)
stealLeft.Text = "Auto Steal Left"

stealLeft.MouseButton1Click:Connect(function()
	local delay = tonumber(stealBox.Text) or 0.5
	while true do
		task.wait(delay)
		local root = player.Character:FindFirstChild("HumanoidRootPart")
		if root then root.CFrame = root.CFrame * CFrame.new(-3,0,0) end
	end
end)

-- AUTO STEAL RIGHT
local stealRight = Instance.new("TextButton", stealBar)
stealRight.Size = UDim2.new(0.45,0,0.8,0)
stealRight.Position = UDim2.new(0.52,0,0.1,0)
stealRight.Text = "Auto Steal Right"

stealRight.MouseButton1Click:Connect(function()
	local delay = tonumber(stealBox.Text) or 0.5
	while true do
		task.wait(delay)
		local root = player.Character:FindFirstChild("HumanoidRootPart")
		if root then root.CFrame = root.CFrame * CFrame.new(3,0,0) end
	end
end)
