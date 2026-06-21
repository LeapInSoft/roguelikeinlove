local GLOBAL = require("global")
local ecs = require("vendor.evolved")
local F = require("ecs.constants.fragments")
local E = {}

function E.Player (_F, x, y)
    assert(_F.Player, "Player fragment is required")
    x = x or 1
    y = y or 1
    return{
        [ecs.NAME] = "Entity.Player",
        [_F.Player] = true,
        [F.Renderable] = { char = "@", color = { 1, 1, 1, 1 } },
        [F.TilePosition] = { x = x, y = y },
        [F.VisualPosition] = { vx = x * GLOBAL.TILE_SIZE, vy = y * GLOBAL.TILE_SIZE }
    }
end

function E.Wall (_F, x, y)
    assert(_F.Wall, "Wall fragment is required")
    return{
        [ecs.NAME] = "Entity.Wall",
        [_F.Wall] = true,
        [F.Renderable] = { char = "#", color = { 1, 0, 0, 1 } },
        [F.TilePosition] = { x = x, y = y },
        [F.VisualPosition] = { vx = x * GLOBAL.TILE_SIZE, vy = y * GLOBAL.TILE_SIZE }
    }
end

return E