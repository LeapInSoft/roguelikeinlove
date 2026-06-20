local ecs = require("vendor.evolved")

local G = {}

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