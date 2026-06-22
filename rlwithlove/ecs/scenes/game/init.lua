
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
    scene:setState("currentAction", nil)
    scene:addFragment("Player")
    scene:addFragment("Floor")
    local _F = scene.F

    -- Entities & Componants
    simplemap.init(100, 100)
    simplemap.spawn(function (x, y, value)
        local e = {
            [F.TilePosition] = { x = x, y = y},
            [F.Renderable] = value
        }
        if value.char == "." then
            e[ecs.NAME] = "Entity.Floor"
            e[_F.Floor] = true
        else
            e[ecs.NAME] = "Entity.Wall"
            e[F.Impassable] = true
        end
        return scene:spawn(e)
    end)
    local startingPoint = simplemap.first(".")
    if startingPoint then
        scene:spawn(E.Player(_F, startingPoint.x, startingPoint.y))
    end

    -- Systems
    scene:spawn(S.playerInput(scene, simplemap))
    scene:spawn(S.sceneUpdate(scene))

    return scene
end
