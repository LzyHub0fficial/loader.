--[[
    Lzu-hub | Chop Tree and Grow an Egg
    Direct loader: no game-selection menu. Running this file opens the
    Chop Tree feature UI straight away.
]]

local SCRIPT_URL = "https://raw.githubusercontent.com/muhawalrajab-glitch/loader./refs/heads/main/games/chop-tree.lua?v=6"

local ok, err = pcall(function()
	local source = game:HttpGet(SCRIPT_URL)
	local chunk, compileError = loadstring(source)
	if not chunk then
		error(compileError or "Script failed to compile")
	end
	chunk()
end)

if not ok then
	warn("[Lzu-hub] Failed to load Chop Tree script: " .. tostring(err))
end
