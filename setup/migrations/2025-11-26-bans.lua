DonutTeam.Migrations.Perform("2025-11-26-bans", function()
    DB.Execute([[
        CREATE TABLE IF NOT EXISTS bans (
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            user_id INTEGER NULL,
            ip_address TEXT NULL,
            banned_by INTEGER NOT NULL,
            reason TEXT NOT NULL,
            banned_at DATETIME DEFAULT CURRENT_TIMESTAMP,
            banned_until DATETIME NULL,
            FOREIGN KEY(user_id) REFERENCES users(id),
            FOREIGN KEY(banned_by) REFERENCES users(id)
        );
    ]])
end)