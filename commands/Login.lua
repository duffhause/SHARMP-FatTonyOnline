Server.Commands.Register("login", 1, 1, "/login <password>",
function(player, args, argN)
    local password = args[1]

    if password == nil or password == "" then
        player:SendGameChatMessage("Usage: /login <password>")
        return
    end

    DB.Connect()

    local users = DB.Execute([[
        SELECT id, password_hash, operator
        FROM users
        WHERE username = @username;
    ]],
    {
        username = player.NameWithoutDiscriminator
    })

    if users == nil or #users == 0 then
        player:SendGameChatMessage("No account found with that username.")
        DB.Disconnect()
        return
    end

    local user = users[1]
    local passwordHash = Cryptography.SHA256(password)

    if user.password_hash ~= passwordHash then
        player:SendGameChatMessage("Invalid username or password.")
        DB.Disconnect()
        return
    end

    DB.Execute([[
        UPDATE users
        SET last_login = CURRENT_TIMESTAMP,
            last_ip_address = @last_ip_address
        WHERE id = @id;
    ]],
    {
        id = user.id,
        last_ip_address = player.IPAddress
    })

    player:SetOperator(user.operator == 1)

    player:SendGameChatMessage("Login successful.")
    
    DB.Disconnect()

    player.Data.IsLoggedIn = true
    player.Data.Id = user.id

    local result = DB.Execute([[
            SELECT deaths
            FROM users
            WHERE id = @id;
        ]], {
            id = player.Data.Id
        })

end)