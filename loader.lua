-- SiriusBETA chunked loader
-- each part is < 1 MB so game:HttpGet does not hit Roblox's response cap
local base = "https://raw.githubusercontent.com/dimokayt-ai/sirius-parts/main/part"
local src = {}

for i = 1, 7 do
	local n = string.format("%02d", i)
	local ok, chunk = pcall(game.HttpGet, game, base .. n)
	if not ok or type(chunk) ~= "string" or #chunk == 0 then
		error("failed to download part " .. n .. ": " .. tostring(chunk))
	end
	src[i] = chunk
end

local fn, err = loadstring(table.concat(src))
if not fn then
	error("loadstring failed: " .. tostring(err))
end

fn()
