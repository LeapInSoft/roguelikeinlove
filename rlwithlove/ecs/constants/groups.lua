local ecs = require("vendor.evolved")

local G = {}

G.ON_UPDATE = ecs.spawn {
    [ecs.NAME] = "Group.OnUpdate",
}

G.ON_DRAW = ecs.spawn {
    [ecs.NAME] = "Group.OnDraw",
}

return G