--[[
    Lzy Hub — Chop Tree and Grow an Egg
    ------------------------------------------------------------
    Versi ini cuma pakai satu sumber script:
    https://pastefy.app/i75PqdR9/raw

    Tidak ada loader daftar-game dan tidak ada script game lain.
    File ini langsung download lalu menjalankan script dari Pastefy.

    Download dicoba lewat request function executor dulu, lalu
    game:HttpGet. Semua hasil download yang valid dicoba di-load
    satu-satu, jadi kalau satu cara hasilnya kepotong / rusak,
    cara berikutnya masih bisa dipakai.

    Cara pakai:
    loadstring(game:HttpGet("https://raw.githubusercontent.com/muhawalrajab-glitch/loader./refs/heads/main/main.lua"))()
]]

local SOURCE_URL = "https://pastefy.app/i75PqdR9/raw"

local function notify(message, duration)
    pcall(function()
        game:GetService("StarterGui"):SetCore("SendNotification", {
            Title = "Lzy Hub",
            Text = message,
            Duration = duration or 5,
        })
    end)
    warn("[Lzy Hub] " .. tostring(message))
end

local function copyToClipboard(text)
    pcall(function()
        if typeof(setclipboard) == "function" then
            setclipboard(text)
        end
    end)
end

local function normalizeSource(source)
    if type(source) ~= "string" then
        return nil
    end

    -- Buang BOM UTF-8 kalau ada.
    if string.sub(source, 1, 3) == "\239\187\191" then
        source = string.sub(source, 4)
    end

    source = string.gsub(source, "\r\n", "\n")
    source = string.gsub(source, "\r", "\n")
    source = string.gsub(source, "^%s+", "")

    return source
end

local function isValidSource(source)
    if type(source) ~= "string" or #source < 10000 then
        return false
    end
    if string.sub(source, 1, 1) == "<" then
        return false
    end
    return string.find(source, "CTGE", 1, true) ~= nil
        or string.find(source, "Chop", 1, true) ~= nil
end

local function getRequestFunction()
    local requestFunction = nil
    pcall(function()
        requestFunction = (syn and syn.request)
            or (http and http.request)
            or http_request
            or request
    end)
    if typeof(requestFunction) == "function" then
        return requestFunction
    end
    return nil
end

local function fetchWithRequest()
    local requestFunction = getRequestFunction()
    if not requestFunction then
        return nil, "request function tidak tersedia"
    end

    local ok, response = pcall(function()
        return requestFunction({
            Url = SOURCE_URL,
            Method = "GET",
            Headers = {
                ["User-Agent"] = "Mozilla/5.0",
                ["Accept"] = "text/plain,*/*",
            },
        })
    end)

    if not ok then
        return nil, tostring(response)
    end
    if type(response) == "string" then
        return normalizeSource(response), nil
    end
    if type(response) ~= "table" then
        return nil, "response request tidak dikenal: " .. typeof(response)
    end

    local status = response.StatusCode or response.status_code or response.Status
    if status and tonumber(status) and tonumber(status) >= 400 then
        return nil, "HTTP " .. tostring(status)
    end

    local body = response.Body or response.body or response.Content or response.content
    if type(body) ~= "string" then
        return nil, "body response kosong"
    end

    return normalizeSource(body), nil
end

local function fetchWithHttpGet()
    local ok, result = pcall(function()
        return game:HttpGet(SOURCE_URL, true)
    end)
    if not ok then
        return nil, tostring(result)
    end
    return normalizeSource(result), nil
end

if typeof(loadstring) ~= "function" then
    notify("loadstring tidak tersedia di environment ini.", 10)
    return
end

notify("Download script Chop Tree...")

local candidates = {}
local diagnostics = {}

local function addCandidate(method, source, fetchError)
    if fetchError then
        table.insert(diagnostics, method .. ": download error: " .. tostring(fetchError))
        return
    end
    if not isValidSource(source) then
        local size = type(source) == "string" and #source or 0
        table.insert(diagnostics, method .. ": source tidak valid (" .. tostring(size) .. " byte)")
        return
    end

    for _, candidate in ipairs(candidates) do
        if candidate.source == source then
            table.insert(diagnostics, method .. ": sama dengan " .. candidate.method)
            return
        end
    end

    table.insert(candidates, {
        method = method,
        source = source,
    })
    table.insert(diagnostics, method .. ": " .. tostring(#source) .. " byte")
end

-- Coba dua cara download. Urutan ini sengaja request dulu karena
-- game:HttpGet di beberapa executor bisa motong file besar.
local requestSource, requestError = fetchWithRequest()
addCandidate("request", requestSource, requestError)

local httpGetSource, httpGetError = fetchWithHttpGet()
addCandidate("HttpGet", httpGetSource, httpGetError)

-- Kalau dua-duanya gagal download, coba sekali lagi.
if #candidates == 0 then
    task.wait(1)
    local retrySource, retryError = fetchWithRequest()
    addCandidate("request retry", retrySource, retryError)

    local retryHttpSource, retryHttpError = fetchWithHttpGet()
    addCandidate("HttpGet retry", retryHttpSource, retryHttpError)
end

if #candidates == 0 then
    local detail = table.concat(diagnostics, "\n")
    copyToClipboard("[Lzy Hub] Download gagal\n" .. detail)
    notify("Gagal download script Chop Tree. Detail error sudah di-copy.", 10)
    warn("[Lzy Hub] Download gagal\n" .. detail)
    return
end

-- Source paling panjang dicoba duluan, biasanya itu yang paling utuh.
table.sort(candidates, function(a, b)
    return #a.source > #b.source
end)

local lastLoadError = nil

for _, candidate in ipairs(candidates) do
    local chunk, loadError = loadstring(candidate.source)
    if chunk then
        notify("Script Chop Tree jalan (" .. candidate.method .. ").")
        local ok, runError = pcall(chunk)
        if not ok then
            local detail = tostring(runError)
            copyToClipboard("[Lzy Hub] Runtime error\n" .. detail)
            notify("Runtime error: " .. string.sub(detail, 1, 180), 10)
            warn("[Lzy Hub] Runtime error: " .. detail)
        end
        return
    end

    lastLoadError = tostring(loadError)
    table.insert(
        diagnostics,
        candidate.method .. " load error (" .. tostring(#candidate.source) .. " byte): " .. lastLoadError
    )
end

local detail = table.concat(diagnostics, "\n")
copyToClipboard("[Lzy Hub] Load gagal\n" .. detail)
notify("Gagal di-load: " .. string.sub(tostring(lastLoadError), 1, 180), 10)
warn("[Lzy Hub] Load gagal\n" .. detail)
