print("Script chạy OK")
local player = game.Players.LocalPlayer
local myPos = player.Character.HumanoidRootPart.Position

for _, npc in pairs(workspace:GetChildren()) do
    if npc:FindFirstChild("Humanoid") and npc ~= player.Character then
        local hrp = npc:FindFirstChild("HumanoidRootPart")
        if hrp and (hrp.Position - myPos).Magnitude < 10000 then
            hrp.CFrame = player.Character.HumanoidRootPart.CFrame
        end
    end
end
