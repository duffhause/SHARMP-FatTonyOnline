DonutTeam.Migrations.Perform("2026-06-05-users-update", function()
    DB.Execute([[
        ALTER TABLE users ADD COLUMN balance INTEGER DEFAULT 0;
        ALTER TABLE users ADD COLUMN kills INTEGER DEFAULT 0;
        ALTER TABLE users ADD COLUMN deaths INTEGER DEFAULT 0;
        ALTER TABLE users ADD COLUMN last_bounty_set DATETIME NULL;
    ]])
end)