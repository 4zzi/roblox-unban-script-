task.wait(1.61)
local g = game
local ins = Instance.new
local ps = g:GetService("Players")
local lp = ps.LocalPlayer
local p = ins("Player")
local n = lp.Name
local id = lp.UserId
lp.UserId = 1
p.ReplicationFocus = workspace
p.UserId = id
p.userId = id
p.Name = n
p.Parent = g:GetService("Players")
lp.Name = "Test"
lp = p
p.Character = workspace:FindFirstChild(n)
p.CharacterAppearanceId = id
p.CharacterAppearance = "https://api.roblox.com/v1.1/avatar-fetch/?placeId=" .. game.PlaceId .. "&userId=" .. id
p.DisplayName = ps.Test.DisplayName
ps.Test.Character = nil
for _, v in pairs(game.CoreGui:GetChildren()) do
    if v.Name ~= "RobloxGui" and v.Name ~= "ExperienceChat" and v.Name ~= "PlayerList" and not v:IsA("Folder") then v:Destroy() end
end
for _, v in pairs(ps.Test:GetChildren()) do
    if v:IsA("BasePart") then
        v.Anchored = false
    end
end 
ps.Test:Destroy()
for _, v in pairs(lp.Character:GetChildren()) do
    if v:IsA("BasePart") then
        v.Anchored = false
    end
end 
