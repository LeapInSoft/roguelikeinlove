local ecs = require("vendor.evolved")
local F = require("ecs.constants.fragments")

local E = {}

function E.createBorder (tile_position)
    assert(tile_position, "Border entity requires a tile position")
    assert(tile_position.x, "Border entity requires a tile position with an x coordinate")
    assert(tile_position.y, "Border entity requires a tile position with a y coordinate")
    return {
        [ecs.NAME] = "Entity.Border",
        [F.TilePosition] = tile_position
    }
end