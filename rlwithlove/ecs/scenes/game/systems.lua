local ecs = require("vendor.evolved")
local F = require("ecs.constants.fragments")
local G = require("ecs.constants.groups")
local GLOBAL = require("global")

local S = {}

local MOVES = {
    up = { dx = 0, dy = -1 },
    down = { dx = 0, dy = 1 },
    left = { dx = -1, dy = 0 },
    right = { dx = 1, dy = 0 }
}
local TILE_SIZE = GLOBAL.TILE_SIZE

local function hasTile(target)
    return function(e)
        local pos = ecs.get(e, F.TilePosition)
        local name = ecs.get(e, ecs.NAME)
        if name then print(name) end
        if not pos then return false end
        if pos.x == target.x and pos.y == target.y then
            print("Ok")
            return true            
        end
        return false
    end
end
function S.playerInput(scene)
    local _F = scene.F
    return {
        [ecs.NAME] = "System.GameSceneKeyPressed",
        [ecs.GROUP] = G.ON_UPDATE,
        [ecs.INCLUDES] = { _F.Player, F.TilePosition, F.VisualPosition },
        [ecs.EXECUTE] = function (chunk, _, entity_count, dt)
            local currentAction = scene:getState("currentAction")
            if currentAction ~= nil then return end
            if entity_count ~= 1 then return end
            
            local pos = chunk:components(F.TilePosition)[1]
            
            for key, value in pairs(MOVES) do
                if love.keyboard.isDown(key) then
                    local target = { x =  pos.x + value.dx, y = pos.y + value.dy }
    
                    local e = scene:firstEntity(hasTile(target), { F.Impassable, F.TilePosition })
                    if e then return end
                    scene:setState("currentAction", {
                        action = "move",
                        x = target.x,
                        y = target.y
                    })
                end
            end
        end
    }
end

function S.sceneUpdate(scene)
    local _F = scene.F
    return {
        [ecs.NAME] = "System.GameSceneUpdate",
        [ecs.GROUP] = G.ON_UPDATE,
        [ecs.INCLUDES] = { _F.Player, F.TilePosition, F.VisualPosition },
        [ecs.EXECUTE] = function (chunk, _, entity_count, dt)
            if entity_count ~= 1 then return end

            local tilePos = chunk:components(F.TilePosition)[1]
            local visualPos = chunk:components(F.VisualPosition)[1]
            local currentAction = scene:getState("currentAction")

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
                    scene:setState("currentAction", nil)
                else
                    if dx ~= 0 then
                        visualPos.vx = visualPos.vx + (dx > 0 and step or -step)
                    elseif dy ~= 0 then
                        visualPos.vy = visualPos.vy + (dy > 0 and step or -step)
                    end
                end
            end
        end
    }
end

return S