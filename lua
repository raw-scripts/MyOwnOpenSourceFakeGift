local Players = game:GetService("Players")
local UserInputService = game:GetService("UserInputService")

local Player = Players.LocalPlayer

local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "AnyaScriptsUI"
ScreenGui.Parent = Player:WaitForChild("PlayerGui")
ScreenGui.ResetOnSpawn = false

-- Main Frame
local Main = Instance.new("Frame")
Main.Parent = ScreenGui
Main.Size = UDim2.new(0, 240, 0, 135)
Main.Position = UDim2.new(0.5, -120, 0.5, -67)
Main.BackgroundColor3 = Color3.fromRGB(12, 12, 12)
Main.BorderSizePixel = 0

local MainCorner = Instance.new("UICorner")
MainCorner.CornerRadius = UDim.new(0, 12)
MainCorner.Parent = Main

-- Anya Scripts
local Anya = Instance.new("TextLabel")
Anya.Parent = Main
Anya.BackgroundTransparency = 1
Anya.Position = UDim2.new(0, 12, 0, 6)
Anya.Size = UDim2.new(0, 120, 0, 14)
Anya.Font = Enum.Font.GothamBold
Anya.Text = "Anya Scripts"
Anya.TextColor3 = Color3.fromRGB(150, 150, 150)
Anya.TextSize = 10
Anya.TextXAlignment = Enum.TextXAlignment.Left

-- Title
local Title = Instance.new("TextLabel")
Title.Parent = Main
Title.BackgroundTransparency = 1
Title.Position = UDim2.new(0, 12, 0, 18)
Title.Size = UDim2.new(0, 180, 0, 22)
Title.Font = Enum.Font.GothamBlack
Title.Text = "Fake Gift ðŸŽ"
Title.TextColor3 = Color3.fromRGB(255, 255, 255)
Title.TextSize = 18
Title.TextXAlignment = Enum.TextXAlignment.Left

-- Close Button
local Close = Instance.new("TextButton")
Close.Parent = Main
Close.Size = UDim2.new(0, 22, 0, 22)
Close.Position = UDim2.new(1, -30, 0, 8)
Close.BackgroundColor3 = Color3.fromRGB(25, 25, 25)
Close.Text = "-"
Close.TextColor3 = Color3.fromRGB(255, 255, 255)
Close.Font = Enum.Font.GothamBold
Close.TextSize = 16

local CloseCorner = Instance.new("UICorner")
CloseCorner.CornerRadius = UDim.new(0, 7)
CloseCorner.Parent = Close

-- Label
local Label = Instance.new("TextLabel")
Label.Parent = Main
Label.BackgroundTransparency = 1
Label.Position = UDim2.new(0, 12, 0, 50)
Label.Size = UDim2.new(0, 120, 0, 12)
Label.Text = "ROBUX AMOUNT"
Label.TextColor3 = Color3.fromRGB(140, 140, 140)
Label.Font = Enum.Font.GothamBold
Label.TextSize = 9
Label.TextXAlignment = Enum.TextXAlignment.Left

-- TextBox
local Box = Instance.new("TextBox")
Box.Parent = Main
Box.Size = UDim2.new(0, 216, 0, 30)
Box.Position = UDim2.new(0, 12, 0, 66)
Box.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
Box.Text = ""
Box.PlaceholderText = "Enter Robux Amount"
Box.PlaceholderColor3 = Color3.fromRGB(120, 120, 120)
Box.TextColor3 = Color3.fromRGB(255, 255, 255)
Box.Font = Enum.Font.Gotham
Box.TextSize = 14

local BoxCorner = Instance.new("UICorner")
BoxCorner.CornerRadius = UDim.new(0, 8)
BoxCorner.Parent = Box

-- Apply Button
local Apply = Instance.new("TextButton")
Apply.Parent = Main
Apply.Size = UDim2.new(0, 216, 0, 28)
Apply.Position = UDim2.new(0, 12, 0, 102)
Apply.BackgroundColor3 = Color3.fromRGB(8, 8, 8)
Apply.Text = "APPLY"
Apply.TextColor3 = Color3.fromRGB(255, 255, 255)
Apply.Font = Enum.Font.GothamBlack
Apply.TextSize = 14

local ApplyCorner = Instance.new("UICorner")
ApplyCorner.CornerRadius = UDim.new(0, 8)
ApplyCorner.Parent = Apply

-- Close Function
Close.MouseButton1Click:Connect(function()
    ScreenGui:Destroy()
end)

-- Drag UI Script (PC + Mobile Compatible)
local dragging
local dragStart
local initialPosition

Main.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
        dragging = true
        dragStart = input.Position
        initialPosition = Main.Position
    end
end)

Main.InputChanged:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch then
        if dragging then
            local delta = input.Position - dragStart
            Main.Position = UDim2.new(
                initialPosition.X.Scale,
                initialPosition.X.Offset + delta.X,
                initialPosition.Y.Scale,
                initialPosition.Y.Offset + delta.Y
            )
        end
    end
end)

Main.InputEnded:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
        dragging = false
    end
end)
