DonutTeam = DonutTeam or {}

DonutTeam.Commands = DonutTeam.Commands or {}

local scannedFiles = Directory.Scan("commands", "*.lua")

for i = 1, #scannedFiles do
    File.RequireOnce(scannedFiles[i])
end