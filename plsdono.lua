local TweenService = game:GetService("TweenService")
local player = game.Players.LocalPlayer

local gui = Instance.new("ScreenGui")
gui.Parent = player:WaitForChild("PlayerGui")

-- Frame
local frame = Instance.new("Frame")
frame.Parent = gui
frame.Size = UDim2.new(0,0,0,0)
frame.Position = UDim2.new(0.5,0,0.5,0)
frame.AnchorPoint = Vector2.new(0.5,0.5)
frame.BackgroundColor3 = Color3.fromRGB(25,25,25)
frame.Active = true
frame.Draggable = true

local corner = Instance.new("UICorner")
corner.Parent = frame
corner.CornerRadius = UDim.new(0,12)

-- Title
local title = Instance.new("TextLabel")
title.Parent = frame
title.Size = UDim2.new(1,0,0,60)
title.BackgroundTransparency = 1
title.Text = "LAUNCH YOUR PLS DONATE GUI! 💰"
title.TextScaled = true
title.Font = Enum.Font.GothamBold
title.TextColor3 = Color3.new(1,1,1)

-- Button
local button = Instance.new("TextButton")
button.Parent = frame
button.Size = UDim2.new(0,200,0,60)
button.Position = UDim2.new(0.5,-100,0.6,0)
button.BackgroundColor3 = Color3.fromRGB(0,170,255)
button.Text = "Launch 🚀"
button.TextScaled = true
button.Font = Enum.Font.GothamBold
button.TextColor3 = Color3.new(1,1,1)

local bcorner = Instance.new("UICorner")
bcorner.Parent = button

-- Açılış animasyonu
TweenService:Create(
	frame,
	TweenInfo.new(0.5, Enum.EasingStyle.Back, Enum.EasingDirection.Out),
	{Size = UDim2.new(0,360,0,180)}
):Play()

-- Launch
button.MouseButton1Click:Connect(function()

	button.Text = "Launching..."

	local closeTween = TweenService:Create(
		frame,
		TweenInfo.new(0.4, Enum.EasingStyle.Back, Enum.EasingDirection.In),
		{Size = UDim2.new(0,0,0,0)}
	)

	closeTween:Play()

	closeTween.Completed:Wait()

	gui:Destroy()

	loadstring(game:HttpGet("https://pastefy.app/XKSL3IZR/raw", true))()

end)
