-- RL With Love

local ecs = require("vendor.evolved")
local F = require("ecs.fragments")
local G = require("ecs.groups")
local rendering_system = require("ecs.systems.rendering")

function love.load()
    -- Seed RNG
    math.randomseed(os.time())

    ecs.spawn(rendering_system)

    -- Temp test Spawn
    ecs.spawn({
        [ecs.NAME] = "Entity.Test",
        [F.TilePosition] = { x = 5, y = 5 },
        [F.Renderable] = { char = "#", color = { 1, 0, 0 } }
    })

    ecs.spawn({
        [ecs.NAME] = "Entity.Test2",
        [F.TilePosition] = { x = 5, y = 5 },
        [F.VisualPosition] = { vx = 100, vy = 100 },
        [F.Renderable] = { char = "@", color = { 0, 1, 1 } }
    })
end

function love.update(dt)
   ecs.process_with(G.ON_UPDATE, dt)
end

function love.draw()
    ecs.process(G.ON_DRAW)
end

function love.keypressed(key, scancode, isrepeat)
    
end

function love.resize(w, h)
end

-- TODO : Save when quit
function love.quit()
end
