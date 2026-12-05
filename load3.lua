-- SiriusBETA: smooth loader, 400 parts, 6s initial wait, 0.09s between parts
task.wait(6)

local base = "https://raw.githubusercontent.com/dimokayt-ai/sirius-parts/main/p400/"
local src = {}

for i = 1, 400 do
	local n = string.format("%03d", i)
	local ok, chunk = pcall(game.HttpGet, game, base .. n)
	if not ok or type(chunk) ~= "string" or #chunk == 0 then
		error("failed to download part " .. n .. ": " .. tostring(chunk))
	end
	src[i] = chunk
	task.wait(0.09)
end

local fn, err = loadstring(table.concat(src))
if not fn then
	error("loadstring failed: " .. tostring(err))
end

fn()
