_G.BoxFarm = true

local player = game.Players.LocalPlayer
local tweenService = game:GetService("TweenService")
local replicatedStorage = game:GetService("ReplicatedStorage")
local flySpeed = 140

local remote = replicatedStorage:WaitForChild("de5e0aa6-1562-47e3-9a3b-35a1b0a935b0")

local TakeBoxPos = Vector3.new(-23.70, 5.36, -456.97)
local DropBoxPos = Vector3.new(49.30, 4.40, -473.44)

local function smoothMove(targetPos)
    local char = player.Character or player.CharacterAdded:Wait()
    local hrp = char:WaitForChild("HumanoidRootPart", 5)
    if not hrp then return end
    
    local distance = (hrp.Position - targetPos).Magnitude
    local duration = distance / flySpeed
    
    local tweenInfo = TweenInfo.new(duration, Enum.EasingStyle.Linear)
    local tween = tweenService:Create(hrp, tweenInfo, {CFrame = CFrame.new(targetPos)})
    tween:Play()
    tween.Completed:Wait()
end

task.spawn(function()
    while _G.BoxFarm do
        local char = player.Character or player.CharacterAdded:Wait()
        local hrp = char:WaitForChild("HumanoidRootPart", 5)
        
        if hrp and remote then
            smoothMove(TakeBoxPos)
            task.wait(0.1)
            remote:FireServer()
            task.wait(0.2)
            
            smoothMove(DropBoxPos)
            task.wait(0.1)
            remote:FireServer()
            task.wait(0.2)
        else
            task.wait(1)
        end
    end
end)
