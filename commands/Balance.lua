Server.Commands.Register("balance", 0, 1, "/balance [<user>]",
function (player, args, argsN)
    -- If 0 args, show own KD
    -- If 1 arg, show Player1's KD

    local Id = nil
    if argsN > 0 then
        
        DB.Connect()
        local result DB.Execute([[
            SELECT id
            FROM users
            WHERE username = @username;
        ]],
        {
            username = args[1]
        })
        DB.Disconnect()
        if result == nil or #results == 0 then
            player:SendGameChatMessage("Player doesnt exist?")
            return
        end
        Id = results[1].id
    else
        Id = player.Data.Id
    end
    local bal = GetCash(Id)

    player:SendGameChatMessage(string.format("Balance $%d", bal))

end)