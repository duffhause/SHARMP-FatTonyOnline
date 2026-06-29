local scannedFiles = Directory.Scan("events", "*.lua")

for i = 1, #scannedFiles do
    File.RequireOnce(scannedFiles[i])
end