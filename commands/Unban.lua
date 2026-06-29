Server.Commands.Register("unban", 1, nil, "/unban <name#discriminator>",
function(moderator, args, argsN)
    if not moderator.IsOP then
        moderator:SendGameChatMessage("You do not have permission to use this command.")
        return
    end

    local playerName = args[1]

    DB.Connect()

    local users = DB.Execute([[
        SELECT id
        FROM bans
        WHERE username_discriminator = @username
    ]],
    {
        username = playerName
    })

    if #users == 0 then
        moderator:SendGameChatMessage(string.format("No ban found for %s", playerName))
        DB.Disconnect()
        return
    end

    DB.Execute([[
        DELETE FROM bans
        WHERE id = @id
    ]],
    {
        id = users[1].id
    })

    DB.Disconnect()

    moderator:SendGameChatMessage(string.format("Unbanned %s", playerName))
end)