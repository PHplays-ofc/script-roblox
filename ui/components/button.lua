local Theme = require(script.Parent.Parent.theme)

return function(parent, text, callback)
    local Button = Instance.new("TextButton")
    Button.Size = UDim2.new(1, -20, 0, 40)
    Button.Position = UDim2.new(0, 10, 0, 0)
    Button.BackgroundColor3 = Theme.Foreground
    Button.Text = text
    Button.TextColor3 = Theme.Text
    Button.Font = Enum.Font.GothamBold
    Button.TextSize = 16
    Button.Parent = parent

    Button.MouseButton1Click:Connect(callback)

    return Button
end