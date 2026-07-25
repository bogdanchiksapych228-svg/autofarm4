local ReplicatedStorage = game:GetService("ReplicatedStorage")
local remoteEvent = Instance.new("RemoteEvent", ReplicatedStorage)
remoteEvent.Name = "ToggleAutoFarm"

local activeFarms = {}

remoteEvent.OnServerEvent:Connect(function(player, state)
	activeFarms[player] = state
	
	if state then
		task.spawn(function()
			while activeFarms[player] do
				local character = player.Character
				local hrp = character and character:FindFirstChild("HumanoidRootPart")
				local coinsFolder = workspace:FindFirstChild("Coins")
				
				if hrp and coinsFolder then
					local closestCoin = nil
					local minDistance = math.huge
					
					-- Поиск ближайшей монеты
					for _, coin in pairs(coinsFolder:GetChildren()) do
						if coin:IsA("BasePart") then
							local dist = (hrp.Position - coin.Position).Magnitude
							if dist < minDistance then
								minDistance = dist
								closestCoin = coin
							end
						end
					end
					
					-- Перемещение персонажа к монете
					if closestCoin then
						hrp.CFrame = closestCoin.CFrame
					end
				end
				
				task.wait(0.5) -- Интервал проверки
			end
		end)
	end
end)
