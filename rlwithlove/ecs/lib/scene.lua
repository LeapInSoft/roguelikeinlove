local ecs = require("vendor.evolved")
local F = require("ecs.constants.fragments")

local Scene = {}
Scene.__index = Scene

function Scene:new(name)
    self = setmetatable({
        name = name,
        world = ecs.spawn({
            [ecs.NAME] = "Scene.World." .. name,
            [ecs.DESTRUCTION_POLICY] = ecs.DESTRUCTION_POLICY_DESTROY_ENTITY,
            [ecs.TAG] = true
        }),
        next = nil,
        F = {},
    }, self)
    
    return self
end

function Scene:setState(key, value)
    self:spawn({
        
    })
    state[key] = value
end

function Scene:getState(key)
    return state[key]
end

function Scene:addFragment(key)
    local id = self:id()
    self.F[key] = id
    return id
end

function Scene:spawn(entity)
    entity = entity or {}
    entity[self.world] = true
    return ecs.spawn(entity)
end

function Scene:id()
    return ecs.spawn({ [self.world] = true })
end

function Scene:destroy()
    ecs.destroy(self.world)
end

return Scene