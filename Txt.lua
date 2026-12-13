local StarterGui = game:GetService("StarterGui")

local main = function(model)
    local character = game.Players.LocalPlayer.Character
    
    if not character then
        return model:Destroy()
    end

    local constrained, charparts  = {}, {}

    for i, part in ipairs(character:GetDescendants()) do
        if part:IsA("BasePart") then
            table.insert(charparts, part)
        end
    end

    while model:IsDescendantOf(Workspace) do
        local children = model:GetChildren()

        for i = 1, #children do
            local modelpart = children[i]

            if modelpart:IsA("BasePart") and not constrained[modelpart] then
                constrained[modelpart] = true

                for j = 1, #charparts do
                    local constraint = Instance.new("NoCollisionConstraint")
                    local charpart = charparts[j]

                    constraint.Part0 = modelpart
                    constraint.Part1 = charpart
                    constraint.Parent = modelpart
                end
            end
        end

        task.wait()
    end
end

local dispatcher = function(v)
    if v:IsA("Script") and v.Name == "Weld" then
        task.defer(main, v.Parent)
    end
end

workspace.DescendantAdded:Connect(dispatcher)

game:GetService('RunService').Stepped:Connect(function()
    for i, player in ipairs(game.Players:GetPlayers()) do
    	if player == game.Players.LocalPlayer and not player.Character then 
    		continue
    	end

        for i, part in ipairs(player.Character:GetDescendants()) do
            if part:IsA("BasePart") and part.CanCollide then
                part.CanCollide = false
            end
        end
    end
end)

for _, v in ipairs(workspace:GetDescendants()) do
    dispatcher(v)
end

StarterGui:SetCore("SendNotification", {
    Title = "Update",
    Text = '* Attempted to fix anti player fling. \n* Discord: sythem',
    Duration = 15,
    Button1 = "OK",
    Callback = function()
       
    end,
})
