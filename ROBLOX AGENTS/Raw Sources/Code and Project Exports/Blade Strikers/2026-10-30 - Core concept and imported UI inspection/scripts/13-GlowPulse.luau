local RunService = game:GetService("RunService")
local panel = script.Parent
local function setting(name, fallback)
 local value = script:GetAttribute(name)
 return if value == nil then fallback else value
end
-- Each Glow image (a blurred copy of the art's outline) breathes: brightness and a little size.
local glows = {}
for _, glow in panel:GetDescendants() do
 if glow:IsA("ImageLabel") and glow.Name == "Glow" and glow:GetAttribute("BaseScale") then
  table.insert(glows, {image = glow, scale = glow:GetAttribute("BaseScale"), base = glow:GetAttribute("BaseTransparency"), phase = math.random() * math.pi * 2})
 end
end
local clock = 0
RunService.RenderStepped:Connect(function(dt)
 if not panel.Visible then return end
 clock += dt
 for _, glow in glows do
  local wave = (math.sin(clock * math.pi * 2 / setting("PulseTime", 1.6) + glow.phase) + 1) / 2
  local grow = 1 + setting("PulseAmount", 0.08) * wave
  glow.image.Size = UDim2.fromScale(glow.scale.X * grow, glow.scale.Y * grow)
  glow.image.ImageTransparency = glow.base + 0.3 * (1 - wave)
 end
end)

