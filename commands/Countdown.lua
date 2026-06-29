Server.Commands.Register("countdown", 1, 1, "/countdown <count>",
function(player, args)
    local count = tonumber(args[1])

    if player.Session == nil then
        player:SendGameChatMessage("You are not in a session.")
        return
    end

    if count == nil or count <= 0 or count > 10 then
        player:SendGameChatMessage("Please provide a valid count between 1 and 10.")
        return
    end

    for i=count,0,-1 do
        local players = Server.Players.GetPlayersWhere({
            session = player.Session
        })

        if player.Session == nil then
            for j = 1, #players do
                players[j]:SendGameChatMessage("Countdown cancelled because the initiator left the session.")
            end
            break
        end

        for j = 1, #players do
            if i > 0 then
                players[j]:SendGameChatMessage(string.format("%d", i))
            else 
                players[j]:SendGameChatMessage("GO!")
            end
        end

        System.Sleep(1000)
    end
end)