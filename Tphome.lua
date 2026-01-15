local plr = game.Players.LocalPlayer
local char = plr.Character or plr.CharacterAdded:Wait()
local hum = char:WaitForChild("Humanoid")
local root = char:WaitForChild("HumanoidRootPart")

-- Lưu vị trí HOME
local homeCFrame = root.CFrame

-- GUI
local gui = Instance.new("ScreenGui", plr.PlayerGui)
gui.Name = "TPHomeGui"

local frame = Instance.new("Frame", gui)
frame.Size = UDim2.new(0,200,0,150)
frame.Position = UDim2.new(0,20,0.4,0)
frame.BackgroundColor3 = Color3.fromRGB(30,30,30)
frame.Active = true
frame.Draggable = true

-- TP HOME button
local tpBtn = Instance.new("TextButton", frame)
tpBtn.Size = UDim2.new(1,-20,0,40)
tpBtn.Position = UDim2.new(0,10,0,10)
tpBtn.Text = "TP HOME"
tpBtn.BackgroundColor3 = Color3.fromRGB(0,170,255)
tpBtn.TextColor3 = Color3.new(1,1,1)

tpBtn.MouseButton1Click:Connect(function()
	root.CFrame = homeCFrame
end)

-- Speed label
local speedLabel = Instance.new("TextLabel", frame)
speedLabel.Size = UDim2.new(1,-20,0,30)
speedLabel.Position = UDim2.new(0,10,0,60)
speedLabel.Text = "Speed: "..hum.WalkSpeed
speedLabel.TextColor3 = Color3.new(1,1,1)
speedLabel.BackgroundTransparency = 1

-- Speed + button
local plus = Instance.new("TextButton", frame)
plus.Size = UDim2.new(0.45,0,0,30)
plus.Position = UDim2.new(0.05,0,0,100)
plus.Text = "+"
plus.BackgroundColor3 = Color3.fromRGB(0,200,0)
plus.TextColor3 = Color3.new(1,1,1)

-- Speed - button
local minus = Instance.new("TextButton", frame)
minus.Size = UDim2.new(0.45,0,0,30)
minus.Position = UDim2.new(0.5,0,0,100)
minus.Text = "-"
minus.BackgroundColor3 = Color3.fromRGB(200,0,0)
minus.TextColor3 = Color3.new(1,1,1)

plus.MouseButton1Click:Connect(function()
	hum.WalkSpeed += 5
	speedLabel.Text = "Speed: "..hum.WalkSpeed
end)

minus.MouseButton1Click:Connect(function()
	hum.WalkSpeed = math.max(5, hum.WalkSpeed - 5)
	speedLabel.Text = "Speed: "..hum.WalkSpeed
end)
