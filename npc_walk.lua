local npc = workspace.NPC
local humanoid = npc:WaitForChild("Humanoid")
local hrp = npc:WaitForChild("HumanoidRootPart")

local pointA = workspace.PointA
local pointB = workspace.PointB

local currentTarget = pointA

while true do
    humanoid:MoveTo(currentTarget.Position)
    humanoid.MoveToFinished:Wait()

    if currentTarget == pointA then
        currentTarget = pointB
    else
        currentTarget = pointA
    end

    task.wait(1)
end
