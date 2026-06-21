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

    local state = {}
    function self:setState(key, value)
        state[key] = value
    end

    function self:getState(key)
        return state[key]
    end
    return self
end

function Scene:addFragment(key)
    local id = self:id()
    self.F[key] = id
    return id
end

function Scene:firstEntity(callback, includes)
    table.insert(includes, self.world)

    local query = self:spawn({
        [ecs.INCLUDES] = includes
    })
    local printOnce = 0
    print ("Before query")
    for chunk, entity_list, entity_count in ecs.execute(query) do
        print(entity_count)
        for i = 1, entity_count do
            if callback(entity_list[i]) then
                return entity_list[i]
            end
        end
    end
    return nil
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