local ecs = require("vendor.evolved")

local F = {}

F.Impassable = ecs.spawn {
    [ecs.NAME] = "Tag.Impassable",
    [ecs.TAG] = true
}

F.TilePosition = ecs.spawn {
    [ecs.NAME] = "Component.TilePosition",
    [ecs.DEFAULT] = { x = 0, y = 0 }
}

F.VisualPosition = ecs.spawn {
    [ecs.NAME] = "Component.VisualPosition",
    [ecs.DEFAULT] = { vx = 0, vy = 0 }
}

F.Renderable = ecs.spawn {
    [ecs.NAME] = "Component.Renderable",
    [ecs.DEFAULT] = { char = ".", color = { 0, 0, 0 } }
}

return F