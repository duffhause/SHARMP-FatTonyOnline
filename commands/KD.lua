Server.Commands.Register("kd", 0, 1, "/kd [<user>]",
function (player, args, argsN)
    -- If 0 args, show own KD
    -- If 1 arg, show Player1's KD

    local Id = nil
    local Name = nil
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
        Name = args[1]
    else
        Id = player.Data.Id
        Name = player.NameWithoutDiscriminator
    end

    local k, d = GetKills(Id), GetDeaths(Id)

    player:SendGameChatMessage(string.format("%s's KD\nKills: %d / Deaths: %d",Name, k, d))

end)