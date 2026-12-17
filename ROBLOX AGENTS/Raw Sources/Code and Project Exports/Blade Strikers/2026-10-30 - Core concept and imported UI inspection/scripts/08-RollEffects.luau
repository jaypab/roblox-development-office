local TweenService = game:GetService("TweenService")
local UserInputService = game:GetService("UserInputService")
local root = script.Parent
local button = root:WaitForChild("RollHitTarget")
local scale = root:WaitForChild("RollScale")
local function setting(name, fallback)
 local value = script:GetAttribute(name)
 return if value == nil then fallback else value
end
local baseScale = scale.Scale
local hovered, focused, pressed = false, false, false
local activeInput
local scaleTween
local hoverSound = Instance.new("Sound")
hoverSound.Name = "RollHoverSound"
hoverSound.Parent = button
local pressSound = Instance.new("Sound")
pressSound.Name = "RollPressSound"
pressSound.Parent = button
local clickSound = Instance.new("Sound")
clickSound.Name = "RollClickSound"
clickSound.Parent = button
local function sound(instance, attribute, pitch)
 if not setting("SoundsEnabled", true) then return end
 local id = setting(attribute, "rbxasset://sounds/electronicpingshort.wav")
 if id == "" then return end
 instance.SoundId = id
 instance.Volume = setting(attribute:gsub("SoundId", "Volume"), setting("SoundVolume", 0.16))
 instance.PlaybackSpeed = pitch
 instance:Play()
end
local function refresh()
 local engaged = hovered or focused or pressed
 local target = if pressed then setting("PressScale", 0.94) elseif engaged then setting("HoverScale", 1.06) else 1
 if scaleTween then scaleTween:Cancel() end
 local duration = if pressed then 0.10 else setting("TransitionDuration", 0.18)
 scaleTween = TweenService:Create(scale, TweenInfo.new(duration, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {Scale = baseScale * target})
 scaleTween:Play()
end
button.MouseEnter:Connect(function()
 if UserInputService.TouchEnabled and not UserInputService.MouseEnabled then return end
 hovered = true
 sound(hoverSound, "HoverSoundId", 1.1)
 refresh()
end)
button.MouseLeave:Connect(function() hovered = false; refresh() end)
button.SelectionGained:Connect(function() focused = true; refresh() end)
button.SelectionLost:Connect(function() focused = false; pressed = false; refresh() end)
button.InputBegan:Connect(function(input)
 if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch or input.KeyCode == Enum.KeyCode.ButtonA then
  if pressed then return end
  if input.UserInputType == Enum.UserInputType.Touch then hovered = false; focused = false end
  activeInput = input
  pressed = true
  sound(pressSound, "PressSoundId", 1)
  refresh()
 end
end)
UserInputService.InputEnded:Connect(function(input)
 if input == activeInput or (pressed and input.UserInputType == Enum.UserInputType.MouseButton1) then
  activeInput = nil
  pressed = false
  refresh()
 end
end)
button.Activated:Connect(function()
 sound(clickSound, "ClickSoundId", 1 + Random.new():NextNumber(-0.06, 0.06))
end)
UserInputService.WindowFocusReleased:Connect(function()
 hovered = false; focused = false; pressed = false; activeInput = nil; refresh()
end)

