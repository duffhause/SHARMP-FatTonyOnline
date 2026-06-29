DonutTeam.Migrations.Perform("2026-04-02-ban-updates", function()
    DB.Execute([[
        ALTER TABLE bans ADD COLUMN username_discriminator TEXT NULL;
    ]])
end)