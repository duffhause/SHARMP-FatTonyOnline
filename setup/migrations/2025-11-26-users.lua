DonutTeam.Migrations.Perform("2025-11-26-users", function()
    DB.Execute([[
        CREATE TABLE IF NOT EXISTS users (
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            username TEXT NOT NULL UNIQUE,
            password_hash TEXT NOT NULL,
            operator BOOLEAN DEFAULT 0,
            remember_me BOOLEAN DEFAULT 0,
            last_ip_address TEXT NULL,
            created_at DATETIME DEFAULT CURRENT_TIMESTAMP,
            last_login DATETIME NULL
        );
    ]])
end)

DonutTeam.Migrations.Perform("2026-06-05-initial-admin-user", function()
    local initialUsername = "admin"
    local initialPassword = String.Random(9)

    local passwordHash = Cryptography.SHA256(initialPassword)

    DB.Execute([[
        INSERT INTO users (username, password_hash, operator)
        VALUES (@username, @password_hash, 1);
    ]],
    {
        username = initialUsername,
        password_hash = passwordHash
    })
    
    print("")
    print("==== Created initial user ====")
    print("Username: " .. initialUsername)
    print("Password: " .. initialPassword)
    print("")

end)