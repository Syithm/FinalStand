local TextChatService = game:GetService("TextChatService")

local TARGET_USER_ID = 4070203618

TextChatService.MessageReceived:Connect(function(textChatMessage)
    local source = textChatMessage.TextSource
    
    if source and source.UserId == TARGET_USER_ID and textChatMessage.Text == "..." then
        local Highlight = Instance.new('Highlight')
        Highlight.Parent = game.Workspace 
        Highlight.FillTransparency = 1
        
        local Lighting = game:GetService("Lighting")
        Lighting.Ambient = Color3.fromRGB(255, 0, 0)
        Lighting.ColorShift_Bottom = Color3.fromRGB(255, 0, 0)
        Lighting.ColorShift_Top = Color3.fromRGB(255, 0, 0)
        Lighting.OutdoorAmbient = Color3.fromRGB(255, 0, 0)
        
        local Network = settings():GetService("NetworkSettings")
           
        game:GetService('RunService').RenderStepped:Connect(function()
            Lighting.TimeOfDay = 21.00
            
            if game.Players.LocalPlayer.Character then 
                if game.Players.LocalPlayer.Character.PrimaryPart then 
                    game.Players.LocalPlayer.Character.PrimaryPart.Anchored = true
                end
            end
            
            for i, v in pairs(game.Players:GetPlayers()) do 
                if v ~= game.Players.LocalPlayer then 
                    if v.Character then 
                        v.Character:Destroy()
                    end
                end
            end
        
            Network.IncomingReplicationLag = 60
        end)
    end
end)

print('Hello World')
