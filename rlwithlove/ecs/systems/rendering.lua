local ecs = require("vendor.evolved")
local F = require("ecs.fragments")
local G = require("ecs.groups")

local TILE_SIZE = 16

return {
    [ecs.NAME] = "System.Rendering",
    [ecs.GROUP] = G.ON_DRAW,
    [ecs.VARIANTS] = { F.TilePosition, F.VisualPosition },
    [ecs.EXECUTE] = function (chunk, _, entity_count)
        local tiles = chunk:components(F.TilePosition)
        local visuals = chunk:components(F.VisualPosition)

        for i = 1, entity_count do
            local tile = tiles[i]
            local visual = visuals[i]
            local pos = visual or { vx = tile.x * TILE_SIZE, vy = tile.y * TILE_SIZE }
            love.graphics.printf("ecs", pos.vx, pos.vy, TILE_SIZE, "center")
        end
    end
}