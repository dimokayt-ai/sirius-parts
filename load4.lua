-- SiriusBETA smooth loader: 4000 parts, 6s initial wait, 0.09s between parts
-- works even if the executor has no task library
local sleep = (type(task) == "table" and task.wait) or wait
sleep(6)

local base = "https://raw.githubusercontent.com/dimokayt-ai/sirius-parts/main/p4000/"
local get
if type(game.HttpGet) == "function" then
	get = function(url) return game:HttpGet(url) end
elseif game.HttpService and type(game.HttpService.HttpGetAsync) == "function" then
	get = function(url) return game.HttpService:HttpGetAsync(url) end
else
	error("no HTTP method available (need game:HttpGet or HttpGetAsync)")
end

local src = {}
for i = 1, 4000 do
	local n = string.format("%04d", i)
	local ok, chunk = pcall(get, base .. n)
	if not ok or type(chunk) ~= "string" or #chunk == 0 then
		error("failed to download part " .. n .. ": " .. tostring(chunk))
	end
	src[i] = chunk
	sleep(0.09)
end

local fn, err = loadstring(table.concat(src))
if not fn then
	error("loadstring failed: " .. tostring(err))
end

fn()
