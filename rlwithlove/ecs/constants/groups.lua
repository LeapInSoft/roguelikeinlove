local ecs = require("vendor.evolved")

local G = {}

--[[
    These group are mostly used for systems to register themselves to the ECS engine.
    Each one process in love2d callbacks (update, draw, keypressed, etc.) and will be called in the main.lua file.
]]--
G.ON_UPDATE = ecs.spawn {
    [ecs.NAME] = "Group.OnUpdate",
}

G.ON_DRAW = ecs.spawn {
    [ecs.NAME] = "Group.OnDraw",
}

G.ON_KEY_PRESSED = ecs.spawn {
    [ecs.NAME] = "Group.OnKeyPressed",
}
return G