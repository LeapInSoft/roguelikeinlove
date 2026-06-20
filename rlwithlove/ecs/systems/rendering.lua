local GLOBAL = require("global")
local ecs = require("vendor.evolved")
local F = require("ecs.constants.fragments")
local G = require("ecs.constants.groups")

local TILE_SIZE = GLOBAL.TILE_SIZE

return {
    [ecs.NAME] = "System.Rendering",
    [ecs.GROUP] = G.ON_DRAW,
    [ecs.INCLUDES] = { F.Renderable },
    [ecs.VARIANTS] = { F.TilePosition, F.VisualPosition },
    [ecs.EXECUTE] = function (chunk, _, entity_count)
        local tiles = chunk:components(F.TilePosition)
        local visuals = chunk:components(F.VisualPosition)
        local renderables = chunk:components(F.Renderable)
        for i = 1, entity_count do
            local tile = tiles[i]
            local visual = visuals[i]
            local renderable = renderables[i]
            local pos = visual or { vx = tile.x * TILE_SIZE, vy = tile.y * TILE_SIZE }
            local coloredtext = { renderable.color, renderable.char }
            love.graphics.printf(coloredtext, pos.vx, pos.vy, TILE_SIZE, "center")
        end
    end
}