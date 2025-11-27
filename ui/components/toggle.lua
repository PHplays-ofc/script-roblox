local Theme = require(script.Parent.Parent.theme)

return function(parent, text, default, callback)
    local Frame = Instance.new("Frame")
    Frame.Size = UDim2.new(1, -20, 0, 40)
    Frame.Position = UDim2.new(0, 10, 0, 0)
    Frame.Parent = parent
    Frame.BackgroundColor3 = Theme.Foreground

    local Label = Instance.new("TextLabel")
    Label.Text = text
    Label.Size = UDim2.new(0.7, 0, 1, 0)
    Label.BackgroundTransparency = 1
    Label.TextColor3 = Theme.Text
    Label.Font = Enum.Font.GothamBold
    Label.TextSize = 16
    Label.Parent = Frame

    local Switch = Instance.new("TextButton")
    Switch.Size = UDim2.new(0.3, -10, 0, 40)
    Switch.Position = UDim2.new(0.7, 0, 0, 0)
    Switch.Parent = Frame
    Switch.BackgroundColor3 = default and Theme.Accent or Theme.Shadow
    Switch.Text = ""

    local state = default

    Switch.MouseButton1Click:Connect(function()
        state = not state
        Switch.BackgroundColor3 = state and Theme.Accent or Theme.Shadow
        callback(state)
    end)
end