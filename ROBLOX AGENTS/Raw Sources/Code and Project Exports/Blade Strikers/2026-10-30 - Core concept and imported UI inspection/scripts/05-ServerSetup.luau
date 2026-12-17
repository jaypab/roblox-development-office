-- One-time installer so the whole HUD can ship as a single file in StarterGui.
-- On server start it moves:
--   Shared/*        -> ReplicatedStorage (config, remotes, gift row template)
--   HUDServer       -> ServerScriptService (saving, rewards, codes, wheel, shop, gifting)
-- then moves itself out, so the copies of MainHUD that players get don't run it again.
local StarterGui = game:GetService("StarterGui")
if not script:IsDescendantOf(StarterGui) then
	return
end
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local ServerScriptService = game:GetService("ServerScriptService")

local shared = script:WaitForChild("Shared")
for _, item in shared:GetChildren() do
	if not ReplicatedStorage:FindFirstChild(item.Name) then
		item.Parent = ReplicatedStorage
	end
end
local server = script:WaitForChild("HUDServer")
if not ServerScriptService:FindFirstChild("HUDServer") then
	server.Parent = ServerScriptService
	server.Enabled = true
end
script.Parent = ServerScriptService

