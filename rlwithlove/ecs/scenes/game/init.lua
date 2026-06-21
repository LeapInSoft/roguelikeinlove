
local GLOBAL = require("global")
local ecs = require("vendor.evolved")
local F = require("ecs.constants.fragments")
local G = require("ecs.constants.groups")
local E = require("ecs.scenes.game.entities")
local S = require("ecs.scenes.game.systems")
local Scene = require("ecs.lib.scene")
local simplemap = require("ecs.scenes.game.simplemap")


return function ()
    local scene = Scene:new("GameScene")
    local currentAction = nil
    scene:addFragment("Player")
    scene:addFragment("Floor")
    local _F = scene.F

    -- Entities & Componants
    simplemap.init(100, 100)
    simplemap.map(function (x, y, value)
        local e = {
            [F.TilePosition] = { x = x, y = y},
            [F.Renderable] = value
        }
        if value.char == "." then
            e[_F.Floor] = true
        else
            e[F.Impassable] = true
        end
        scene:spawn(e)
    end)
    scene:spawn(E.Player(_F))

    -- Systems
    scene:spawn(S.playerInput(scene, function (action)
        if currentAction ~= nil then return end
        currentAction = action
    end))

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
