
local ecs = require("vendor.evolved")
local F = require("ecs.constants.fragments")
local G = require("ecs.constants.groups")

local Scene = require("ecs.scenes.scene")

return function ()
    local scene = Scene:new("GameScene")
    local _F = { 
        Player = scene:id() 
    }

    scene:spawn({
        [ecs.NAME] = "Entity.Player",
        [_F.Player] = true,
        [F.Renderable] = { char = "@", color = { 1, 1, 1, 1 } },
        [F.TilePosition] = { x = 1, y = 1 },
        [F.VisualPosition] = nil
    })

    -- Systemes
    scene:spawn({
        [ecs.NAME] = "System.GameSceneKeyPressed",
        [ecs.GROUP] = G.ON_KEY_PRESSED,
        [ecs.INCLUDES] = { _F.Player, F.TilePosition, F.Renderable },
        [ecs.EXECUTE] = function (chunk, _, entity_count, key, scancode, isrepeat)
            if entity_count ~= 1 then return end
            local pos = chunk:components(F.TilePosition)[1]
   
            if key == "up" and not isrepeat then
                print("Y:" .. pos.y)
                print("X:" .. pos.x)
                pos.y = pos.y - 1
            elseif key == "down" and not isrepeat then
                pos.y = pos.y + 1
            elseif key == "left" and not isrepeat then
                pos.x = pos.x - 1
            elseif key == "right" and not isrepeat then
                pos.x = pos.x + 1
            end

        end
    })

    return scene
end
