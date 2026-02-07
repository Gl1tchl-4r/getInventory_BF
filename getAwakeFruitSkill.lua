local tool = game:GetService("Players").LocalPlayer.Backpack["Dough-Dough"]
if not tool then return end

local data = require(tool:WaitForChild("Data"))

for _, key in ipairs({"Z","X","C","V","F","TAP"}) do
    local isAwake = tool:FindFirstChild("AwakenedMoves")
        and tool.AwakenedMoves:FindFirstChild(key)

    if isAwake then
        print(key, "Awakened | CD:", data.Awakening.Cooldown[key])
    else
        print(key, "Normal | CD:", data.Cooldown[key])
    end
end
