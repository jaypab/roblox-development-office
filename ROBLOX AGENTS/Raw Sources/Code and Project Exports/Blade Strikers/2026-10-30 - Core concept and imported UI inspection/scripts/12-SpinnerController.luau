local RunService = game:GetService("RunService")
local TweenService = game:GetService("TweenService")
local Lighting = game:GetService("Lighting")
local panel = script.Parent
local config = require(panel:WaitForChild("RewardConfig"))
local gui = panel.Parent
local hit = gui:WaitForChild("RollButton"):WaitForChild("RollHitTarget")
local reel = panel:WaitForChild("Reel")
local strip = reel:WaitForChild("Strip")
local template = panel:WaitForChild("CardTemplate")
local panelScale = panel:WaitForChild("PanelScale")
local pointerTop = panel:WaitForChild("PointerTop")
local pointerBottom = panel:WaitForChild("PointerBottom")
local winFX = panel:WaitForChild("WinFX")
local popup = panel:WaitForChild("RewardPopup")
local popupScale = popup:WaitForChild("PopupScale")
local popupIcon = popup:WaitForChild("RewardIcon")
local popupText = popup:WaitForChild("RewardText")
local tickSound = panel:WaitForChild("TickSound")
local rollingSound = panel:WaitForChild("RollingSound")
local rollingVolume = rollingSound.Volume
local winSound = panel:WaitForChild("WinSound")
local rewardWon = panel:WaitForChild("RewardWon")
local function setting(name, fallback)
 local value = script:GetAttribute(name)
 return if value == nil then fallback else value
end
local COUNT = 50
local WIN_INDEX = 44
local CARD_WIDTH = template.Size.X.Offset
local random = Random.new()
local reelWidth = reel.Size.X.Offset
local function step() return CARD_WIDTH + setting("TileGap", 14) end
-- Card 1 sits on the right and later cards go further left, so the strip rolls left to right.
local function slotOf(i) return COUNT - i end
local function crop(image, rect)
 image.Image = config.Sheet
 image.ImageRectOffset = Vector2.new(rect[1], rect[2])
 image.ImageRectSize = Vector2.new(rect[3], rect[4])
end
local function picture(image, value)
 if typeof(value) == "string" then
  image.Image = value
  image.ImageRectOffset = Vector2.zero
  image.ImageRectSize = Vector2.zero
 else
  crop(image, value)
 end
end
local function pick()
 local total = 0
 for _, reward in config.Rewards do total += reward.Weight end
 local roll = random:NextNumber(0, total)
 for _, reward in config.Rewards do
  roll -= reward.Weight
  if roll <= 0 then return reward end
 end
 return config.Rewards[#config.Rewards]
end
-- Cards are clones of CardTemplate (Shop Cart FX button parts), recoloured per rarity.
for _, preview in strip:GetChildren() do preview:Destroy() end
local tiles = {}
for i = 1, COUNT do
 local card = template:Clone()
 card.Name = string.format("Card%02d", i)
 card.Visible = true
 card.Parent = strip
 local background = card:WaitForChild("ButtonBackground")
 tiles[i] = {
  card = card,
  scale = card:WaitForChild("TileScale"),
  icon = card:WaitForChild("ItemIcon"),
  fill = background:WaitForChild("BackgroundGradient"),
  ring = background:WaitForChild("InnerStroke"):WaitForChild("InnerStrokeGradient"),
 }
end
local function assign(i, reward)
 local tile, style = tiles[i], reward.Style
 tile.reward = reward
 tile.card.BackgroundColor3 = style.Base
 tile.fill.Color = ColorSequence.new(style.Top, style.Bottom)
 tile.ring.Color = ColorSequence.new(style.RingA, style.RingB)
 picture(tile.icon, reward.Icon)
end
local function layout()
 local s = step()
 strip.Size = UDim2.new(0, COUNT * s, 1, 0)
 for i, tile in tiles do tile.card.Position = UDim2.new(0, slotOf(i) * s + s / 2, 0.5, 0) end
end
local function centreOffset(i) return reelWidth / 2 - (slotOf(i) * step() + step() / 2) end
layout()
for i = 1, COUNT do assign(i, pick()) end
local current = 3
strip.Position = UDim2.fromOffset(centreOffset(current), 0)
-- Centre card is bigger; inner strokes spin like the Shop button's.
local winPop = Instance.new("NumberValue")
local winIndex
local ringAngle = 0
RunService.RenderStepped:Connect(function(dt)
 if not panel.Visible then return end
 local s = step()
 local x = strip.Position.X.Offset
 ringAngle = (ringAngle + dt * setting("RingSpeed", 60)) % 360
 local side, centre = setting("SideScale", 0.9), setting("CentreScale", 1.15)
 for i, tile in tiles do
  local distance = math.abs(x + slotOf(i) * s + s / 2 - reelWidth / 2)
  local k = math.max(0, 1 - distance / s)
  tile.scale.Scale = side + (centre - side) * k + (if i == winIndex then winPop.Value else 0)
  tile.ring.Rotation = -90 + ringAngle
 end
end)
-- Open/close scale is combined with the screen-fit scale.
local fitScale = 1
local open = Instance.new("NumberValue")
local function applyScale() panelScale.Scale = fitScale * open.Value end
open.Changed:Connect(applyScale)
local blur = Instance.new("BlurEffect")
blur.Name = "RollBlur"
blur.Size = 0
blur.Parent = Lighting
panel.Visible = false
local function show(visible)
 local fade = TweenInfo.new(0.3, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
 if visible then
  panel.Visible = true
  TweenService:Create(blur, fade, {Size = setting("BlurSize", 18)}):Play()
  local pop = TweenService:Create(open, TweenInfo.new(0.35, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {Value = 1})
  pop:Play()
  pop.Completed:Wait()
 else
  TweenService:Create(blur, fade, {Size = 0}):Play()
  local close = TweenService:Create(open, TweenInfo.new(0.25, Enum.EasingStyle.Back, Enum.EasingDirection.In), {Value = 0})
  close:Play()
  close.Completed:Wait()
  panel.Visible = false
 end
end
local function fit()
 local camera = workspace.CurrentCamera
 if camera then fitScale = math.min(camera.ViewportSize.X * setting("ScreenWidth", 0.7) / panel.Size.X.Offset, camera.ViewportSize.Y * setting("ScreenHeight", 0.45) / panel.Size.Y.Offset) end
 applyScale()
end
fit()
workspace:GetPropertyChangedSignal("CurrentCamera"):Connect(fit)
if workspace.CurrentCamera then workspace.CurrentCamera:GetPropertyChangedSignal("ViewportSize"):Connect(fit) end
local pointerTopY, pointerBottomY = pointerTop.Position, pointerBottom.Position
local function bump()
 local info = TweenInfo.new(0.12, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, true)
 TweenService:Create(pointerTop, info, {Position = pointerTopY + UDim2.fromOffset(0, -6)}):Play()
 TweenService:Create(pointerBottom, info, {Position = pointerBottomY + UDim2.fromOffset(0, 6)}):Play()
end
local function celebrate(reward)
 winSound:Play()
 bump()
 winPop.Value = 0
 TweenService:Create(winPop, TweenInfo.new(0.35, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {Value = 0.14}):Play()
 -- sparkle burst in the reward's colour
 crop(winFX, reward.FX)
 winFX.ImageColor3 = reward.FXTint or Color3.new(1, 1, 1)
 winFX.Visible = true
 winFX.ImageTransparency = 0
 winFX.Size = UDim2.fromOffset(140, 110)
 winFX.Rotation = 0
 TweenService:Create(winFX, TweenInfo.new(1.4, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {Size = UDim2.fromOffset(300, 230), ImageTransparency = 1, Rotation = 12}):Play()
 -- reward popup
 picture(popupIcon, reward.Icon)
 popupText.Text = "YOU GOT\n" .. reward.Name .. "!"
 popupText.TextColor3 = reward.Colour
 popup.Visible = true
 popupScale.Scale = 0
 TweenService:Create(popupScale, TweenInfo.new(0.35, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {Scale = 1}):Play()
 rewardWon:Fire(reward.Id)
 panel:SetAttribute("LastReward", reward.Id)
 task.wait(setting("PopupTime", 2))
 TweenService:Create(winPop, TweenInfo.new(0.3), {Value = 0}):Play()
 local close = TweenService:Create(popupScale, TweenInfo.new(0.22, Enum.EasingStyle.Back, Enum.EasingDirection.In), {Scale = 0})
 close:Play()
 close.Completed:Wait()
 popup.Visible = false
end
local spinning = false
local function spin()
 if spinning then return end
 spinning = true
 winIndex = nil
 winPop.Value = 0
 popup.Visible = false
 show(true)
 -- keep what's on screen now at the start of the new strip so there's no jump
 local keep = {}
 for o = -3, 3 do keep[o] = if tiles[current + o] then tiles[current + o].reward else pick() end
 for o = -3, 3 do assign(4 + o, keep[o]) end
 for i = 8, COUNT do assign(i, pick()) end
 local winner = pick()
 assign(WIN_INDEX, winner)
 local s = step()
 local startX = centreOffset(4)
 local landX = centreOffset(WIN_INDEX)
 local endX = landX + random:NextNumber(-0.38, 0.38) * CARD_WIDTH
 strip.Position = UDim2.fromOffset(startX, 0)
 rollingSound.Volume = rollingVolume
 rollingSound.PlaybackSpeed = 5.22 / setting("SpinTime", 5)
 rollingSound.TimePosition = 0
 rollingSound:Play()
 local duration = setting("SpinTime", 5)
 local elapsed = 0
 local lastSlot
 local done = Instance.new("BindableEvent")
 local connection
 connection = RunService.RenderStepped:Connect(function(dt)
  elapsed += dt
  local t = math.min(elapsed / duration, 1)
  local eased = 1 - (1 - t) ^ 5
  local x = startX + (endX - startX) * eased
  strip.Position = UDim2.fromOffset(x, 0)
  local slot = math.floor((reelWidth / 2 - x) / s)
  if slot ~= lastSlot then
   if lastSlot then
    tickSound.PlaybackSpeed = 1 + random:NextNumber(-0.05, 0.05)
    tickSound.TimePosition = 0
    tickSound:Play()
    bump()
   end
   lastSlot = slot
  end
  if t >= 1 then connection:Disconnect(); done:Fire() end
 end)
 done.Event:Wait()
 done:Destroy()
 TweenService:Create(rollingSound, TweenInfo.new(0.3), {Volume = 0}):Play()
 task.delay(0.3, function() rollingSound:Stop() end)
 -- settle exactly onto the winner
 local settle = TweenService:Create(strip, TweenInfo.new(0.3, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {Position = UDim2.fromOffset(landX, 0)})
 settle:Play()
 settle.Completed:Wait()
 current = WIN_INDEX
 winIndex = WIN_INDEX
 celebrate(winner)
 task.wait(0.15)
 show(false)
 spinning = false
end
hit.Activated:Connect(function() task.spawn(spin) end)

