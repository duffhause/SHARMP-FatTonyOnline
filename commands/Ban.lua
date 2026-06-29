Server.Commands.Register("ban", 1, nil, "/ban <name> [reason]",
function(moderator, args, argsN)
    if not moderator.IsOP then
        moderator:SendGameChatMessage("You do not have permission to use this command.")
        return
    end

    local playerName = args[1]
    local reason = table.concat(args, " ", 2) or "No reason provided"

    local success, result = Server.Players.GetPlayer(playerName)
    if not success then
        moderator:SendGameChatMessage(result)
        return
    end

    result:Kick(reason)

    DB.Connect()

    DB.Execute([[
        INSERT INTO bans (user_id, ip_address, banned_by, reason)
        VALUES (@user_id, @ip_address, @banned_by, @reason);
    ]],
    {
        user_id = DB.NULL,
        ip_address = result.IPAddress,
        banned_by = 1, -- TODO: Get moderator ID
        reason = reason
    })

    DB.Disconnect()

    moderator:SendGameChatMessage(string.format("Banned %s for: %s", playerName, reason))
end)