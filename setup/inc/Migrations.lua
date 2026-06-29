DonutTeam = DonutTeam or {}

DonutTeam.Migrations = DonutTeam.Migrations or {}

--
function DonutTeam.Migrations.Perform(name, callable)
    local existing = DB.Execute([[
        SELECT * FROM migrations WHERE name = @name;
    ]],
    {
        name = name
    })


    if existing == nil or #existing == 0 then
        print("Applying migration: " .. name)
        callable()
        DB.Execute([[
            INSERT INTO migrations (name) VALUES (@name);
        ]], 
        {
            name = name
        })
    end
end