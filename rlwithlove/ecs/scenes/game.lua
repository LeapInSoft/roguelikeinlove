
local ecs = require("vendor.evolved")
local F = require("ecs.constants.fragments")
local G = require("ecs.constants.groups")

local Scene = require("ecs.scenes.scene")

return function ()
    local scene = Scene:new("GameScene")

    scene:spawn({
        [ecs.NAME] = "Entity.Player",
        [F.Renderable] = { char = "@", color = { 1, 1, 1, 1 } },
        [F.TilePosition] = { x = 1, y = 1 },
    })



    return scene
end
