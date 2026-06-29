DonutTeam.Migrations.Perform("2026-06-05-bounties", function()
    DB.Execute([[
        CREATE TABLE IF NOT EXISTS bounties (
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            bondsman INTEGER NOT NULL,
            target INTEGER NOT NULL,
            amount INTEGER NOT NULL,
            hunter INTEGER
        );
    ]])

    print("Created Bounties table")
end)