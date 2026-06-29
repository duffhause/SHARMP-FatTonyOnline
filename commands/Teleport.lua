Server.Commands.Register("tp", 1, 4, "/tp [<name#discriminator> [<name#discriminator>]] | [<x> <y> <z>]",
function (player, args, argsN)
    -- If 1 arg, teleport self to Player1
    -- If 2 args, teleport Player1 to Player2
    -- If 3 args, teleport self to coords
    -- If 4 args, teleport Player1 to coords
    if argsN == 1 or argsN == 2 then
        local targetName = args[1]
        local targetPlayer = nil

        local success, result = Server.Players.GetPlayer(targetName)
        if not success then
            player:SendGameChatMessage(result)
            return
        end

        targetPlayer = result

        if targetPlayer.Session ~= player.Session then
            player:SendGameChatMessage("You can only teleport to players in the same session.")
            return
        end

        if argsN == 1 then
            player:SetPosition(targetPlayer.Position)
            player:SendGameChatMessage(string.format("Teleported to %s.", targetName))
            return
        end

        local destName = args[2]
        local destPlayer = nil
        
        local destSuccess, destResult = Server.Players.GetPlayer(destName)
        if not destSuccess then
            player:SendGameChatMessage(destResult)
            return
        end

        destPlayer = destResult

        if targetPlayer.Session ~= destPlayer.Session then
            player:SendGameChatMessage("You can only teleport players to others in the same session.")
            return
        end

        targetPlayer:SetPosition(destPlayer.Position)
        targetPlayer:SendGameChatMessage(string.format("You have been teleported to %s by %s.", destName, player.Name))
        return string.format("Teleported %s to %s.", targetName, destName)

    elseif argsN == 3 or argsN == 4 then
        local function teleportLocation(existingPosition, x, y, z)
            return Engine.Vector3(
                tonumber(x) or existingPosition.X,
                tonumber(y) or existingPosition.Y,
                tonumber(z) or existingPosition.Z
            )
        end

        -- Self coords teleport
        if argsN == 3 then
            local pos = teleportLocation(player.Position, args[1], args[2], args[3])
            
            player:SetPosition(pos)
            player:SendGameChatMessage(string.format("Teleported to coordinates (%.2f, %.2f, %.2f).", pos.X, pos.Y, pos.Z))
            return
        end

        -- Teleport another player to coords
        local targetName = args[1]
        local success, result = Server.Players.GetPlayer(targetName)

        if not success then
            player:SendGameChatMessage(result)
            return
        end

        local targetPlayer = result

        if targetPlayer.Session ~= player.Session then
            player:SendGameChatMessage("You can only teleport players in the same session.")
            return
        end

        local targetPos = teleportLocation(
            targetPlayer.Position,
            args[2],
            args[3],
            args[4]
        )

        targetPlayer:SetPosition(targetPos)

        targetPlayer:SendGameChatMessage(string.format("You were teleported to (%.2f, %.2f, %.2f) by %s.", targetPos.X, targetPos.Y, targetPos.Z, player.Name))
        player:SendGameChatMessage(string.format("Teleported %s to (%.2f, %.2f, %.2f).", targetName, targetPos.X, targetPos.Y, targetPos.Z))
    end
end)
