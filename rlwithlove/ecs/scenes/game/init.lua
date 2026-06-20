
local GLOBAL = require("global")
local ecs = require("vendor.evolved")
local F = require("ecs.constants.fragments")
local G = require("ecs.constants.groups")
local E = require("ecs.scenes.game.entities")
local Scene = require("ecs.lib.scene")

return function ()
    local scene = Scene:new("GameScene")
    local currentAction = nil
    local _F = { 
        Player = scene:id() 
    }

    scene:spawn(E.Player(_F))

    -- Systemes
    scene:spawn({
        [ecs.NAME] = "System.GameSceneKeyPressed",
        [ecs.GROUP] = G.ON_KEY_PRESSED,
        [ecs.INCLUDES] = { _F.Player, F.TilePosition, F.VisualPosition },
        [ecs.EXECUTE] = function (chunk, _, entity_count, key, scancode, isrepeat)
            if entity_count ~= 1 then return end
            if currentAction ~= nil then return end
            local pos = chunk:components(F.TilePosition)[1]

            if key == "up" then
                currentAction = { action = "move", x = pos.x, y = pos.y - 1 }
            elseif key == "down" then
                currentAction = { action = "move", x = pos.x, y = pos.y + 1 }
            elseif key == "left" then
                currentAction = { action = "move", x = pos.x - 1, y = pos.y }
            elseif key == "right" then
                currentAction = { action = "move", x = pos.x + 1, y = pos.y }
            end
        end
    })

    scene:spawn({
        [ecs.NAME] = "System.GameSceneKeyPressed",
        [ecs.GROUP] = G.ON_UPDATE,
        [ecs.INCLUDES] = { _F.Player, F.TilePosition, F.VisualPosition },
        [ecs.EXECUTE] = function (chunk, _, entity_count, dt)
            if entity_count ~= 1 then return end
            if currentAction ~= nil then return end
            local pos = chunk:components(F.TilePosition)[1]

            if love.keyboard.isDown("up") then
                currentAction = { action = "move", x = pos.x, y = pos.y - 1 }
            elseif love.keyboard.isDown("down") then
                currentAction = { action = "move", x = pos.x, y = pos.y + 1 }
            elseif love.keyboard.isDown("left") then
                currentAction = { action = "move", x = pos.x - 1, y = pos.y }
            elseif love.keyboard.isDown("right") then
                currentAction = { action = "move", x = pos.x + 1, y = pos.y }
            end
        end
    })

    local TILE_SIZE = GLOBAL.TILE_SIZE

    scene:spawn({
        [ecs.NAME] = "System.GameSceneUpdate",
        [ecs.GROUP] = G.ON_UPDATE,
        [ecs.INCLUDES] = { _F.Player, F.TilePosition, F.VisualPosition },
        [ecs.EXECUTE] = function (chunk, _, entity_count, dt)
            if entity_count ~= 1 then return end

            local tilePos = chunk:components(F.TilePosition)[1]
            local visualPos = chunk:components(F.VisualPosition)[1]

            if currentAction == nil then
                visualPos.vx = tilePos.x * TILE_SIZE
                visualPos.vy = tilePos.y * TILE_SIZE
                return
            end

            if currentAction.action == "move" then
                local targetVx = currentAction.x * TILE_SIZE
                local targetVy = currentAction.y * TILE_SIZE
                local dx = targetVx - visualPos.vx
                local dy = targetVy - visualPos.vy
                local distance = math.abs(dx) + math.abs(dy)
                local speed = TILE_SIZE * 5
                local step = speed * dt

                if distance <= step then
                    visualPos.vx = targetVx
                    visualPos.vy = targetVy
                    tilePos.x = currentAction.x
                    tilePos.y = currentAction.y
                    currentAction = nil
                else
                    if dx ~= 0 then
                        visualPos.vx = visualPos.vx + (dx > 0 and step or -step)
                    elseif dy ~= 0 then
                        visualPos.vy = visualPos.vy + (dy > 0 and step or -step)
                    end
                end
            end
        end
    })

    return scene
end
