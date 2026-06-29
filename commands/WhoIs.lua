Server.Commands.Register("whois", 1, nil, "/whois <name#discriminator>",
function(moderator, args, argN)
    local playerName = args[1]
    
    if not moderator.IsOP then
        moderator:SendGameChatMessage("You do not have permission to use this command.")
        return
    end

    local success, result = Server.Players.GetPlayer(playerName)
    if not success then
        moderator:SendGameChatMessage(result)
        return
    end
    
    moderator:SendGameChatMessage(string.format("%s has the IP address: %s", playerName, result.IPAddress))
end)