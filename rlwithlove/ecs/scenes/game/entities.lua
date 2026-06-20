local ecs = require("vendor.evolved")
local F = require("ecs.constants.fragments")
local E = {}

function E.Player (_F)
    assert(_F.Player, "Player fragment is required")
    return{
        [ecs.NAME] = "Entity.Player",
        [_F.Player] = true,
        [F.Renderable] = { char = "@", color = { 1, 1, 1, 1 } },
        [F.TilePosition] = { x = 1, y = 1 },
        [F.VisualPosition] = { vx = 16, vy = 16 }
    }
end

return E