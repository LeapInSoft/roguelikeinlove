
local ecs = require("vendor.evolved")
local F = require("ecs.constants.fragments")

local Scene = require("ecs.scenes.scene")

return function ()
    local scene = Scene:new("StartScene")
    scene:spawn({
        [ecs.NAME] = "Entity.Test",
        [F.TilePosition] = { x = 5, y = 5 },
        [F.Renderable] = { char = "#", color = { 1, 0, 0 } }
    })

    scene:spawn({
        [ecs.NAME] = "Entity.Test2",
        [F.TilePosition] = { x = 5, y = 5 },
        [F.VisualPosition] = { vx = 100, vy = 100 },
        [F.Renderable] = { char = "@", color = { 0, 1, 1 } }
    })
    return scene
end
