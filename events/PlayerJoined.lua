Server.AddEventListener("PlayerJoined", function(e)
    local player = e.Client
    player.Data.IsLoggedIn = false
    
    DB.Connect()

    local bans = DB.Execute([[
        SELECT id, username_discriminator, reason FROM bans
        WHERE ip_address = @ip_address;
    ]],
    {
        ip_address = player.IPAddress
    })

    DB.Disconnect()

    local players = Server.Players.GetPlayers()
    for i = 1, #players do
        if players[i].Name ~= player.Name then
            if (players[i].NameWithoutDiscriminator == player.NameWithoutDiscriminator) and players[i].Data.IsLoggedIn then
                player:Kick("User " .. player.NameWithoutDiscriminator .. " is already playing")
            end
        end
    end

    if bans ~= nil and #bans > 0 then
        local ban = bans[1]
        if ban.reason == nil then
            ban.reason = "No reason specified"
        end

        if ban.username_discriminator == nil then
            ban.username_discriminator = "Unknown"
        end

        player:Kick("You are banned from this server. Reason: " .. ban.reason .. " (Ref: " .. ban.username_discriminator .. ")")
        return
    end

    player:SendGameChatMessage("Welcome to " .. Server.Config.ServerName .. "!")
end)