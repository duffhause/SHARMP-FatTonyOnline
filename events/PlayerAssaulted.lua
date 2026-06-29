Server.AddEventListener("PlayerAssaulted", function(e)
    local Victim = e.Victim
    local Assailant = e.Assailant

    BroadcastExplosion(Victim.Position)

    Victim:SetPosition(Engine.Vector3(355.8, 10.37, 30.61))
    --Victim:SetDynaloadData("l2z1.p3d;l2r1.p3d;l2r4.p3d;")
    Victim:SendGameResync()

    Broadcast(Assailant.NameWithoutDiscriminator .. " whacked " .. Victim.NameWithoutDiscriminator)


    --Check bounty
    if Assailant.Data.IsLoggedIn and Victim.Data.IsLoggedIn then
        DB.Connect()
        local bounties = DB.Execute([[
            SELECT * FROM bounties WHERE target = @victim AND hunter IS NULL ;
        ]], {
            victim = Victim.Data.Id
        })
        
        local prize = 0
        if bounties ~= nil and #bounties > 0 then
            for i = 1,#bounties do
                prize = prize + bounties[i].amount
            end
        end

        DB.Execute([[
            UPDATE bounties SET hunter = @hunter WHERE target = @target;
        ]], {
            hunter = Assailant.Data.Id,
            target = Victim.Data.Id
        })

        DB.Disconnect()

        if prize > 0 then
            Assailant:SendGameChatMessage(string.format("Claimed $%d from %d %s",prize, #bounties, #bounties == 1 and "bounty" or "bounties"))
            Assailant:SendGameChatMessage(string.format("+$%d", prize))
            AddCash(Assailant.Data.Id, prize)
        end
    end

    --Get current deaths
    if Victim.Data.IsLoggedIn then
        AddDeath(Victim.Data.Id)
        SubtractCash(Victim.Data.Id, 50)
        Victim:SendGameChatMessage("-$50")
        Broadcast(string.format("%s has been whacked %d times now", Victim.NameWithoutDiscriminator, GetDeaths(Victim.Data.Id)))
    else
        Victim:SendGameChatMessage("Login to see K/D stats")
    end

    if Assailant.Data.IsLoggedIn then
        AddKill(Assailant.Data.Id)
        AddCash(Assailant.Data.Id, 100)
        Assailant:SendGameChatMessage("+$100")
    else
        Assailant:SendGameChatMessage("Login to see K/D stats")
    end

end)
