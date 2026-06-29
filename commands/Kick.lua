Server.Commands.Register("kick", 1, nil, "/kick <name#discriminator> [reason]",
function(moderator, args, argN)
    local playerName = args[1]
    local reason = table.concat(args, " ", 2) or "No reason provided"

    if not moderator.IsOP then
        moderator:SendGameChatMessage("You do not have permission to use this command.")
        return
    end

    local success, result = Server.Players.GetPlayer(playerName)
    if not success then
        moderator:SendGameChatMessage(result)
        return
    end
    
    result:Kick(reason)

    moderator:SendGameChatMessage(string.format("Kicked %s for: %s", playerName, reason))
end)