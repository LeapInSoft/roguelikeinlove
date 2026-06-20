local ecs = require("vendor.evolved")
local F = require("ecs.constants.fragments")
local G = require("ecs.constants.groups")

local Scene = {}
Scene.__index = Scene

function Scene:new(name)
    return setmetatable({
        name = name,
        world = ecs.spawn({
            [ecs.NAME] = "Scene.World." .. name,
            [ecs.DESTRUCTION_POLICY] = ecs.DESTRUCTION_POLICY_DESTROY_ENTITY,
            [ecs.TAG] = true
        })
    }, self)
end

function Scene:spawn(entity)
    entity[self.world] = true
    return ecs.spawn(entity)
end

function Scene:destroy()
    ecs.destroy(self.world)
end

return Scene