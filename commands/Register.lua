Server.Commands.Register("register", 1, 1, "/register <password>",
function(player, args, argN)
    local password = args[1]

    if password == nil or password == "" then
        player:SendGameChatMessage("Usage: /register <password>")
        return
    end

    DB.Connect()

    local existing = DB.Execute([[
        SELECT id FROM users WHERE username = @username;
    ]],
    {
        username = player.NameWithoutDiscriminator
    })

    if existing ~= nil and #existing > 0 then
        player:SendGameChatMessage("That username is already registered.")
        DB.Disconnect()
        return
    end

    local passwordHash = Cryptography.SHA256(password)

    DB.Execute([[
        INSERT INTO users (username, password_hash, last_ip_address)
        VALUES (@username, @password_hash, @last_ip_address);
    ]],
    {
        username = player.NameWithoutDiscriminator,
        password_hash = passwordHash,
        last_ip_address = player.IPAddress
    })

    DB.Disconnect()

    player:SendGameChatMessage("Registration successful. Use /login to sign in.")
end)