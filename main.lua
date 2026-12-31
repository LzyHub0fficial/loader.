-- Lzy hub loader
-- Runs the owner's script directly; its own key system handles verification.
local SCRIPT_URL = "https://raw.githubusercontent.com/muhawalrajab-glitch/Lzu-hub/main/lzyhub.txt"

local ok, source = pcall(function()
	return game:HttpGet(SCRIPT_URL)
end)
if not ok or not source then
	warn("[Lzy hub] Failed to download script.")
	return
end

local chunk, err = loadstring(source)
if not chunk then
	warn("[Lzy hub] Script error: " .. tostring(err))
	return
end

chunk()
