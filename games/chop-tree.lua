--[[
    Lzy Hub — Chop Tree and Grow an Egg
    ------------------------------------------------------------
    Versi ini cuma pakai satu sumber script:
    https://pastefy.app/i75PqdR9/raw

    Tidak ada loader daftar-game dan tidak ada script game lain.
    File ini langsung download lalu menjalankan script dari Pastefy.

    Cara pakai:
    loadstring(game:HttpGet("https://raw.githubusercontent.com/muhawalrajab-glitch/loader./refs/heads/main/main.lua"))()
]]

local SOURCE_URL = "https://pastefy.app/i75PqdR9/raw"
local MAX_ATTEMPTS = 3

local function notify(message)
    pcall(function()
        game:GetService("StarterGui"):SetCore("SendNotification", {
            Title = "Lzy Hub",
            Text = message,
            Duration = 5,
        })
    end)
    warn("[Lzy Hub] " .. tostring(message))
end

local source = nil
local lastError = nil

for attempt = 1, MAX_ATTEMPTS do
    local ok, result = pcall(function()
        return game:HttpGet(SOURCE_URL, true)
    end)

    if ok and type(result) == "string" and #result > 1000 then
        source = result
        break
    end

    lastError = result
    if attempt < MAX_ATTEMPTS then
        task.wait(1)
    end
end

if not source then
    notify("Gagal download script Chop Tree dari Pastefy.")
    warn("[Lzy Hub] Download error: " .. tostring(lastError))
    return
end

if typeof(loadstring) ~= "function" then
    notify("loadstring tidak tersedia di environment ini.")
    return
end

local chunk, loadError = loadstring(source, "LzyHubChopTree")
if not chunk then
    notify("Script Chop Tree gagal di-load.")
    warn("[Lzy Hub] Load error: " .. tostring(loadError))
    return
end

local ok, runError = pcall(chunk)
if not ok then
    notify("Script Chop Tree error saat dijalankan.")
    warn("[Lzy Hub] Runtime error: " .. tostring(runError))
end
