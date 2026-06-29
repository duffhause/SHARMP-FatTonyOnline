Server.Commands.Register("position", 0, 1, "/position [<name#discriminator>]",
function (player, args, argsN)
    -- If 0 args, show own position
    -- If 1 arg, show Player1's position
    if argsN <= 0 then
        local pos = player.Position
        if pos == nil then
            player:SendGameChatMessage("Your position is not available.")
            return
        end

        player:SendGameChatMessage(string.format("Your position: (%.2f, %.2f, %.2f)", pos.X, pos.Y, pos.Z))
        return
    end

    local targetName = args[1]

    local success, result = Server.Players.GetPlayer(name, discriminator)
    if not success then 
        player:SendGameChatMessage(result)
        return
    end
    
    local targetPlayer = result
    
    local pos = targetPlayer.Position
    if pos == nil then
        player:SendGameChatMessage(string.format("Position for player %s is not available.", targetName))
        return
    end

    player:SendGameChatMessage(string.format("Position of %s: (%.2f, %.2f, %.2f)", targetName, pos.X, pos.Y, pos.Z))
end)
