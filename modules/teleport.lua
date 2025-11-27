local Teleport = {}

function Teleport.run()
    game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(0, 20, 0)
end

return Teleport
