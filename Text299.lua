local Players = game:GetService("Players")
local RunService = game:GetService("RunService")

local player = Players.LocalPlayer

local function teleportTo(part)
	if player.Character and player.Character:FindFirstChild("HumanoidRootPart") then
		player.Character.HumanoidRootPart.CFrame = part.CFrame + Vector3.new(0,3,0)
	end
end

RunService.RenderStepped:Connect(function()
	for _, v in pairs(workspace:GetDescendants()) do
		if v:IsA("ProximityPrompt")
		and v.Enabled
		and v.Parent
		and v.Parent.Name == "heart_2"
		and v.Parent.Parent
		and v.Parent.Parent.Name == "Heart2" then
			
			teleportTo(v.Parent)
			task.wait(0.1)
			fireproximityprompt(v)
			
			break
		end
	end
end)
