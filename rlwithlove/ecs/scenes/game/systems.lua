local ecs = require("vendor.evolved")
local F = require("ecs.constants.fragments")
local G = require("ecs.constants.groups")

local S = {}

local MOVES = {
    up = { dx = 0, dy = -1 },
    down = { dx = 0, dy = 1 },
    left = { dx = -1, dy = 0 },
    right = { dx = 1, dy = 0 }
}

function S.playerInput(scene, callback)
    local _F = scene.F
    return {
        [ecs.NAME] = "System.GameSceneKeyPressed",
        [ecs.GROUP] = G.ON_UPDATE,
        [ecs.INCLUDES] = { _F.Player, F.TilePosition, F.VisualPosition },
        [ecs.EXECUTE] = function (chunk, _, entity_count, dt)
            if entity_count ~= 1 then return end
            
            local pos = chunk:components(F.TilePosition)[1]
            for key, value in pairs(MOVES) do
                if love.keyboard.isDown(key) then
                    callback({ action = "move", x = pos.x + value.dx, y = pos.y + value.dy })
                end
            end
        end
    }
end
return S