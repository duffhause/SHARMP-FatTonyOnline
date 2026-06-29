File.RequireOnce("setup/inc/Migrations.lua")

DB.Connect()

-- Check if the table 'migrations`, if not perform first time setup
local checkTable = DB.Execute([[
    SELECT name FROM sqlite_master WHERE type='table' AND name='migrations';
]])

-- If the migrations table does not exist, create it
if checkTable == nil or #checkTable == 0 then
    print("Performing first time setup...")

    DB.Execute([[
        CREATE TABLE IF NOT EXISTS migrations (
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            name TEXT NOT NULL,
            applied_at DATETIME DEFAULT CURRENT_TIMESTAMP
        );
    ]])
end

DB.Disconnect()

-- Scan all migration files and run them
local scannedFiles = Directory.Scan("setup/migrations", "*.lua")
table.sort(scannedFiles)

for i = 1, #scannedFiles do
    File.Require(scannedFiles[i])
end