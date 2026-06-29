Server.Commands.Register("bounty", 2, 2, "/bounty <user> <amount>",
function (player, args, argsN)
    --Check user exists
    local bountyAmount = tonumber(args[2])

    if not player.Data.IsLoggedIn then
        player:SendGameChatMessage("You must log in before setting a bounty")
        return
    end

    local user = UserExists(args[1])
    if user == nil then
        player:SendGameChatMessage("No user " .. args[1] .. " found")
        return
    end

    --Check sufficient funds
    local funds = GetCash(player.Data.Id)
    if funds < bountyAmount then
        player:SendGameChatMessage("Insufficient funds")
        return
    end

    --Take funds
    SubtractCash(player.Data.Id, bountyAmount)

    --Add bounty to table
    DB.Connect()
    DB.Execute([[
        INSERT INTO bounties (bondsman, target, amount)
        VALUES (@bondsman, @target, @amount);
    ]],
    {
        bondsman = player.Data.Id,
        target = user.id,
        amount = bountyAmount
    })

    DB.Execute([[
        UPDATE users
        SET last_bounty_set = CURRENT_TIMESTAMP
        WHERE id = @id;
    ]], {
        id = id
    })

    DB.Disconnect()

    player:SendGameChatMessage(string.format("-$%d", bountyAmount))
    Broadcast(string.format("Bounty set on %s for $%d by %s", args[1], bountyAmount, player.NameWithoutDiscriminator))
end)