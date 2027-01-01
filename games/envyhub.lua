-- Lzy hub
local Players = game:GetService("Players")
local LocalPlayer = Players.LocalPlayer
task.spawn(function()
	while true do
		local pg = LocalPlayer:FindFirstChildOfClass("PlayerGui")
		if pg then
			for _, v in ipairs(pg:GetDescendants()) do
				if v:IsA("TextLabel") or v:IsA("TextButton") or v:IsA("TextBox") then
					local t = v.Text
					if type(t) == "string" and t ~= "" then
						local n = t:gsub("[Ee][Nn][Vv][Yy]%s*[Hh][Uu][Bb]", "Lzy hub"):gsub("[Ee][Nn][Vv][Yy][Hh][Uu][Bb]", "Lzy hub"):gsub("[Ee][Nn][Vv][Yy]", "Lzy")
						n = n:gsub("https://discord%.gg/[%w%-_]+", "https://discord.gg/s8Vf4Zj78"):gsub("discord%.gg/[%w%-_]+", "discord.gg/s8Vf4Zj78")
						if n ~= t then v.Text = n end
					end
				end
			end
		end
		task.wait(1)
	end
end)
loadstring(game:HttpGet("https://raw.githubusercontent.com/sabxscript/envyhub/refs/heads/main/lua"))()
