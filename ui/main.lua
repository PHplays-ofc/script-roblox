local Theme = require(script.theme)
local Drag = require(script.utils.drag)

local Button = require(script.components.button)
local Toggle = require(script.components.toggle)
local Slider = require(script.components.slider)

local MainUI = {}

function MainUI:init(modules)

    local ScreenGui = Instance.new("ScreenGui")
    ScreenGui.Parent = game.Players.LocalPlayer.PlayerGui

    local Frame = Instance.new("Frame")
    Frame.BackgroundColor3 = Theme.Background
    Frame.Size = UDim2.new(0, 350, 0, 420)
    Frame.Position = UDim2.new(0.25, 0, 0.25, 0)
    Frame.Parent = ScreenGui

    Drag(Frame)

    local Title = Instance.new("TextLabel")
    Title.Size = UDim2.new(1, 0, 0, 40)
    Title.BackgroundColor3 = Theme.Foreground
    Title.Text = "Painel Personalizado"
    Title.Font = Enum.Font.GothamBold
    Title.TextSize = 20
    Title.TextColor3 = Theme.Text
    Title.Parent = Frame

    local container = Instance.new("Frame")
    container.BackgroundTransparency = 1
    container.Size = UDim2.new(1, 0, 1, -40)
    container.Position = UDim2.new(0, 0, 0, 40)
    container.Parent = Frame

    Button(container, "Teleportar", modules.teleport.run)
    Toggle(container, "ESP", false, modules.esp.run)
    Slider(container, "Velocidade", 16, 200, 50, modules.speed.run)

end

return MainUI
