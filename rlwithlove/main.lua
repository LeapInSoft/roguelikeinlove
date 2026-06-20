-- RL With Love

local ecs = require("vendor.evolved")
local F = require("ecs.constants.fragments")
local G = require("ecs.constants.groups")
local rendering_system = require("ecs.systems.rendering")

local scene_manager = {
    createStartScene = require("ecs.scenes.start")
}
local current_scene = nil

function love.load()
    -- Seed RNG
    math.randomseed(os.time())

    ecs.spawn(rendering_system)

    -- Create a new scene
    current_scene = scene_manager.createStartScene()
end

function love.update(dt)
   ecs.process_with(G.ON_UPDATE, dt)
end

function love.draw()
    ecs.process(G.ON_DRAW)
end

function love.keypressed(key, scancode, isrepeat)
    if key == "escape" and current_scene then
        current_scene:destroy()
        current_scene = nil
    end
    if key == "space" and not current_scene then
        current_scene = scene_manager.createStartScene()
    end
end

function love.resize(w, h)
end

-- TODO : Save when quit
function love.quit()
end
