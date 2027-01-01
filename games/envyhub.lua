-- Lzy hub
task.spawn(function()
	local Players = game:GetService("Players")
	local LocalPlayer = Players.LocalPlayer
	while true do
		pcall(function()
			local roots = {}
			local pg = LocalPlayer:FindFirstChildOfClass("PlayerGui")
			if pg then table.insert(roots, pg) end
			if gethui then local ok, h = pcall(gethui) if ok and h then table.insert(roots, h) end end
			local ok2, cg = pcall(function() return game:GetService("CoreGui") end) if ok2 and cg then table.insert(roots, cg) end
			for _, root in ipairs(roots) do
				for _, v in ipairs(root:GetDescendants()) do
					if v:IsA("TextLabel") or v:IsA("TextButton") then
						local t = v.Text
						if type(t) == "string" and t ~= "" then
							local n = t:gsub("[Aa][Cc][Ee]%s*[Dd][Uu][Ee][Ll]", "Lzy hub"):gsub("[Ee][Nn][Vv][Yy]%s*[Hh][Uu][Bb]", "Lzy hub"):gsub("[Aa][Cc][Ee]", "Lzy"):gsub("[Ee][Nn][Vv][Yy]", "Lzy"):gsub("[Ss][Aa][Bb][Xx]", "Lzy"):gsub("[Ee][Cc][Hh][Oo]%s*[Hh][Uu][Bb]", "Lzy hub"):gsub("[Ee][Cc][Hh][Oo]", "Lzy"):gsub("[Vv][Aa][Mm][Pp][Ii][Rr][Ee]%s*[Hh][Uu][Bb]", "Lzy hub"):gsub("[Vv][Aa][Mm][Pp][Ii][Rr][Ee]", "Lzy"):gsub("^VAMP$", "LZY"):gsub("^IRE$", "HUB"):gsub("LEAKED BY[^%w]*[%w_%-/ ]*", "Lzy hub")
							n = n:gsub("https://discord%.gg/[%w%-_]+", "https://discord.gg/s8Vf4Zj78"):gsub("discord%.gg/[%w%-_]+", "discord.gg/s8Vf4Zj78")
							if n ~= t then v.Text = n end
						end
					end
				end
			end
		end)
		task.wait(1)
	end
end)
loadstring(game:HttpGet("https://raw.githubusercontent.com/script-Ez/Scripts/main/Vampirehub_luau.lua"))()
