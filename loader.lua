-- loader.lua  â€”  universal bootstrap for YOUR hub
-- Give users ONE link:
--   loadstring(game:HttpGet("<RAW_BASE>/loader.lua"))()
-- It reads the current PlaceId and pulls the matching game module from YOUR repo.

--========================= EDIT THESE =========================--
local RAW_BASE = "https://raw.githubusercontent.com/celticslilac/secrethub-fork/main"
-- NOTE: raw.githubusercontent is CDN-cached ~5 min, so pushes are NOT instant.
-- For near-instant updates use jsDelivr instead (and drop the ?v= cache-bust below):
--   local RAW_BASE = "https://cdn.jsdelivr.net/gh/celticslilac/secrethub-fork@latest"

-- Map each game's PlaceId -> its module in this repo.
local GAMES = {
	-- [PLACE_ID_HERE] = "games/steal-an-egg.lua",
	-- [PLACE_ID_HERE] = "games/game-two.lua",
	-- [PLACE_ID_HERE] = "games/game-three.lua",
}
--==============================================================--

local function fetch(path)
	-- ?v= busts the CDN cache so clients always get the newest push.
	-- Remove it if you switch RAW_BASE to a jsDelivr @latest / @<commit> URL.
	local url = RAW_BASE .. "/" .. path .. "?v=" .. tostring(os.time())
	return game:HttpGet(url)
end

local target = GAMES[game.PlaceId]
if not target then
	warn(("[Hub] Unsupported game (PlaceId %s)"):format(tostring(game.PlaceId)))
	return
end

local src = fetch(target)
local chunk, err = loadstring(src)
assert(chunk, err)
return chunk()
