-- Скорость, которая будет после нажатия
local speed = 50

-- Создаём кнопку
local ScreenGui = Instance.new("ScreenGui")
local TextButton = Instance.new("TextButton")

ScreenGui.Parent = game.CoreGui

TextButton.Parent = ScreenGui
TextButton.Size = UDim2.new(0, 150, 0, 50)
TextButton.Position = UDim2.new(0.5, -75, 0.8, 0)
TextButton.Text = "Speed ON"

-- При нажатии меняем скорость
TextButton.MouseButton1Click:Connect(function()
    local player = game.Players.LocalPlayer
    if player and player.Character then
        local humanoid = player.Character:FindFirstChild("Humanoid")
        if humanoid then
            humanoid.WalkSpeed = speed
        end
    end
end)
