function AddDeath(id)
    DB.Connect()
    DB.Execute([[
        UPDATE users
        SET deaths = deaths + 1
        WHERE id = @id;
    ]], {
        id = id
    })
    DB.Disconnect()
end

function GetDeaths(id)
    DB.Connect()
    local result = DB.Execute([[
        SELECT deaths
        FROM users
        WHERE id = @id;
    ]], {
        id = id
    })
    DB.Disconnect()
    if result and #result > 0 then
        local deaths = tonumber(result[1].deaths) or 0
        return deaths
    end
    return 0
end

function AddKill(id)
    DB.Connect()
    DB.Execute([[
        UPDATE users
        SET kills = kills + 1
        WHERE id = @id;
    ]], {
        id = id
    })
    DB.Disconnect()
end

function GetKills(id)
    DB.Connect()
    local result = DB.Execute([[
        SELECT kills
        FROM users
        WHERE id = @id;
    ]], {
        id = id
    })
    DB.Disconnect()
    if result and #result > 0 then
        local kills = tonumber(result[1].kills) or 0
        return kills
    end
    return 0
end

function AddCash(id, amount)
    DB.Connect()
    DB.Execute([[
        UPDATE users
        SET balance = balance + @amount
        WHERE id = @id;
    ]], {
        amount = amount,
        id = id
    })
    DB.Disconnect()
end

function SubtractCash(id, amount)
    DB.Connect()
    DB.Execute([[
        UPDATE users
        SET balance = balance - @amount
        WHERE id = @id;
    ]], {
        amount = amount,
        id = id
    })
    DB.Disconnect()
end

function GetCash(id)
   DB.Connect()
    local result = DB.Execute([[
        SELECT balance
        FROM users
        WHERE id = @id;
    ]], {
        id = id
    })
    DB.Disconnect()
    if result and #result > 0 then
        local bal = tonumber(result[1].balance) or 0
        return bal
    end
    return 0
end

function UserExists(username)
    DB.Connect()
    local users = DB.Execute([[
        SELECT id
        FROM users
        WHERE username = @username
        ;
    ]],
    {
        username = username
    })
    DB.Disconnect()

    if users == nil or #users == 0 then
        return nil
    end

    print_r(users[1])
    return users[1]
end

function Broadcast(msg)
    local players = Server.Players.GetPlayers()
    for i = 1,#players do
        players[i]:SendGameChatMessage(msg)
    end
end

function BroadcastExplosion(pos)
    local players = Server.Players.GetPlayers()
    for i = 1,#players do
        players[i]:SendCreateExplosion(pos)
    end
end