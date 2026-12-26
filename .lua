local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")
local RunService = game:GetService("RunService")

local LocalPlayer = Players.LocalPlayer
local PlayerGui = LocalPlayer:WaitForChild("PlayerGui")

local ICON_PRIMARY = "rbxassetid://126629266609458"
local ICON_FALLBACK = "rbxassetid://83783588603075"
local ACCENT_COLOR = Color3.fromRGB(0, 255, 102)
local SCRIPT_URL = "https://obfuscatorhub.lol/api/TzZBYgQp"

local function getGuiParent()
	if type(gethui) == "function" then
		local ok, hui = pcall(gethui)
		if ok and typeof(hui) == "Instance" then
			return hui
		end
	end
	return PlayerGui
end

local function fetchSource(url)
	local req = (type(request) == "function" and request)
		or (type(http_request) == "function" and http_request)
		or (type(syn) == "table" and type(syn.request) == "function" and syn.request)
		or (type(http) == "table" and type(http.request) == "function" and http.request)
		or nil

	if req then
		local ok, res = pcall(req, {
			Url = url,
			Method = "GET",
		})
		if ok and type(res) == "table" then
			local code = tonumber(res.StatusCode or res.Status) or 200
			if code >= 200 and code < 300 and type(res.Body) == "string" and #res.Body > 0 then
				return true, res.Body
			end
		end
	end

	local okHttp, body = pcall(function()
		return game:HttpGet(url)
	end)
	if okHttp and type(body) == "string" and #body > 0 then
		return true, body
	end

	return false, "fetch failed"
end

if not game:IsLoaded() then
	game.Loaded:Wait()
end

local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "SpectroXLoadingUI"
ScreenGui.ResetOnSpawn = false
ScreenGui.IgnoreGuiInset = true
ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
ScreenGui.DisplayOrder = 2147483647
ScreenGui.Parent = getGuiParent()

local Backdrop = Instance.new("Frame")
Backdrop.Name = "Backdrop"
Backdrop.Size = UDim2.fromScale(1, 1)
Backdrop.BackgroundColor3 = Color3.fromRGB(8, 8, 9)
Backdrop.BorderSizePixel = 0
Backdrop.ClipsDescendants = true
Backdrop.ZIndex = 1
Backdrop.Parent = ScreenGui

local BackdropGradient = Instance.new("UIGradient")
BackdropGradient.Color = ColorSequence.new({
	ColorSequenceKeypoint.new(0, Color3.fromRGB(22, 22, 25)),
	ColorSequenceKeypoint.new(0.55, Color3.fromRGB(10, 10, 12)),
	ColorSequenceKeypoint.new(1, Color3.fromRGB(5, 5, 6)),
})
BackdropGradient.Rotation = 115
BackdropGradient.Parent = Backdrop

local OuterBorder = Instance.new("Frame")
OuterBorder.Name = "OuterBorder"
OuterBorder.Size = UDim2.new(1, -20, 1, -20)
OuterBorder.Position = UDim2.fromScale(0.5, 0.5)
OuterBorder.AnchorPoint = Vector2.new(0.5, 0.5)
OuterBorder.BackgroundTransparency = 1
OuterBorder.ZIndex = 3
OuterBorder.Parent = Backdrop
Instance.new("UICorner", OuterBorder).CornerRadius = UDim.new(0, 16)

local OuterStroke = Instance.new("UIStroke")
OuterStroke.Color = Color3.fromRGB(255, 255, 255)
OuterStroke.Thickness = 1.15
OuterStroke.Transparency = 0.45
OuterStroke.Parent = OuterBorder

local OuterStrokeGradient = Instance.new("UIGradient")
OuterStrokeGradient.Color = ColorSequence.new({
	ColorSequenceKeypoint.new(0, Color3.fromRGB(0, 0, 0)),
	ColorSequenceKeypoint.new(0.25, Color3.fromRGB(255, 255, 255)),
	ColorSequenceKeypoint.new(0.5, Color3.fromRGB(0, 0, 0)),
	ColorSequenceKeypoint.new(0.75, Color3.fromRGB(255, 255, 255)),
	ColorSequenceKeypoint.new(1, Color3.fromRGB(0, 0, 0)),
})
OuterStrokeGradient.Parent = OuterStroke

local Spinner = Instance.new("Frame")
Spinner.Name = "Spinner"
Spinner.AnchorPoint = Vector2.new(0.5, 0.5)
Spinner.Position = UDim2.fromScale(0.5, 0.46)
Spinner.Size = UDim2.fromOffset(62, 62)
Spinner.BackgroundTransparency = 1
Spinner.ZIndex = 10
Spinner.Parent = Backdrop
Instance.new("UICorner", Spinner).CornerRadius = UDim.new(1, 0)

local SpinnerStroke = Instance.new("UIStroke")
SpinnerStroke.Color = Color3.fromRGB(255, 255, 255)
SpinnerStroke.Thickness = 3.5
SpinnerStroke.Transparency = 0.05
SpinnerStroke.Parent = Spinner

local SpinnerGradient = Instance.new("UIGradient")
SpinnerGradient.Color = ColorSequence.new({
	ColorSequenceKeypoint.new(0, ACCENT_COLOR),
	ColorSequenceKeypoint.new(0.35, Color3.fromRGB(255, 255, 255)),
	ColorSequenceKeypoint.new(0.75, Color3.fromRGB(35, 35, 42)),
	ColorSequenceKeypoint.new(1, Color3.fromRGB(8, 8, 9)),
})
SpinnerGradient.Transparency = NumberSequence.new({
	NumberSequenceKeypoint.new(0, 0),
	NumberSequenceKeypoint.new(0.45, 0.15),
	NumberSequenceKeypoint.new(0.85, 0.85),
	NumberSequenceKeypoint.new(1, 1),
})
SpinnerGradient.Parent = SpinnerStroke

local BrandIcon = Instance.new("ImageLabel")
BrandIcon.Name = "BrandIcon"
BrandIcon.AnchorPoint = Vector2.new(0.5, 0.5)
BrandIcon.Position = UDim2.fromScale(0.5, 0.46)
BrandIcon.Size = UDim2.fromOffset(30, 30)
BrandIcon.BackgroundTransparency = 1
BrandIcon.Image = ICON_PRIMARY
BrandIcon.ScaleType = Enum.ScaleType.Fit
BrandIcon.ZIndex = 11
BrandIcon.Parent = Backdrop

BrandIcon:GetPropertyChangedSignal("IsLoaded"):Connect(function()
	if BrandIcon.Image == ICON_PRIMARY and not BrandIcon.IsLoaded then
		BrandIcon.Image = ICON_FALLBACK
	end
end)

local WaitNote = Instance.new("TextLabel")
WaitNote.Name = "WaitNote"
WaitNote.AnchorPoint = Vector2.new(0.5, 0.5)
WaitNote.Position = UDim2.fromScale(0.5, 0.57)
WaitNote.Size = UDim2.new(0.85, 0, 0, 24)
WaitNote.BackgroundTransparency = 1
WaitNote.Text = "SpectroX is a very early Script Hub, do not expect alot of scripts"
WaitNote.TextColor3 = Color3.fromRGB(165, 165, 174)
WaitNote.Font = Enum.Font.GothamMedium
WaitNote.TextSize = 13
WaitNote.TextWrapped = true
WaitNote.ZIndex = 11
WaitNote.Parent = Backdrop

local strokeAngle = 0
local spinnerAngle = 0
local conn
conn = RunService.RenderStepped:Connect(function(dt)
	if not ScreenGui or not ScreenGui.Parent then
		if conn then conn:Disconnect() end
		return
	end
	dt = math.min(dt, 0.05)
	strokeAngle = (strokeAngle + (48 * dt)) % 360
	spinnerAngle = (spinnerAngle + (340 * dt)) % 360
	OuterStrokeGradient.Rotation = strokeAngle
	SpinnerGradient.Rotation = spinnerAngle
end)

local function destroyLoadingUI()
	if conn and conn.Connected then
		conn:Disconnect()
	end
	local fade = TweenService:Create(
		Backdrop,
		TweenInfo.new(0.25, Enum.EasingStyle.Quad, Enum.EasingDirection.Out),
		{ BackgroundTransparency = 1 }
	)
	for _, d in ipairs(Backdrop:GetDescendants()) do
		if d:IsA("ImageLabel") then
			TweenService:Create(d, TweenInfo.new(0.22), { ImageTransparency = 1 }):Play()
		elseif d:IsA("UIStroke") then
			TweenService:Create(d, TweenInfo.new(0.22), { Transparency = 1 }):Play()
		elseif d:IsA("TextLabel") then
			TweenService:Create(d, TweenInfo.new(0.22), { TextTransparency = 1 }):Play()
		end
	end
	fade:Play()
	fade.Completed:Once(function()
		if ScreenGui and ScreenGui.Parent then
			ScreenGui:Destroy()
		end
	end)
end

task.spawn(function()
	RunService.Heartbeat:Wait()

	local fetched, source = fetchSource(SCRIPT_URL)
	if not fetched then
		WaitNote.Text = "Failed to fetch loader"
		task.wait(1.2)
		destroyLoadingUI()
		return
	end

	local trimmed = source:match("^%s*(.-)%s*$") or ""
	if trimmed:sub(1, 1) == "<" then
		WaitNote.Text = "Blocked response"
		task.wait(1.2)
		destroyLoadingUI()
		return
	end

	local chunk, compileErr = loadstring(source)
	if type(chunk) ~= "function" then
		WaitNote.Text = "Invalid script response"
		warn("loadstring failed", compileErr)
		task.wait(1.2)
		destroyLoadingUI()
		return
	end

	local ok, runErr = xpcall(chunk, debug.traceback)
	if not ok then
		warn("chunk failed", runErr)
	end
	destroyLoadingUI()
end)
