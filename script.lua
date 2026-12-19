-- 🔥 FER WAR AIMBOT V1
-- BODY AIMBOT + HEAD AIMBOT

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local Camera = workspace.CurrentCamera
local LocalPlayer = Players.LocalPlayer

_G.Aimbot = true
_G.TargetPart = "Head" -- Head / HumanoidRootPart
_G.FOV = 150
_G.TeamCheck = true

local function GetTarget()
    local Target = nil
    local Shortest = _G.FOV

    for _, Player in pairs(Players:GetPlayers()) do
        if Player ~= LocalPlayer and Player.Character then
            local Humanoid = Player.Character:FindFirstChildOfClass("Humanoid")
            local Part = Player.Character:FindFirstChild(_G.TargetPart)

            if Humanoid and Part and Humanoid.Health > 0 then
                local Position, Visible =
                    Camera:WorldToViewportPoint(Part.Position)

                if Visible then
                    local Distance = (
                        Vector2.new(Position.X, Position.Y) -
                        (Camera.ViewportSize / 2)
                    ).Magnitude

                    if Distance < Shortest then
                        Shortest = Distance
                        Target = Part
                    end
                end
            end
        end
    end

    return Target
end

RunService.RenderStepped:Connect(function()
    if _G.Aimbot then
        local Target = GetTarget()

        if Target then
            Camera.CFrame = CFrame.new(
                Camera.CFrame.Position,
                Target.Position
            )
        end
    end
end)
