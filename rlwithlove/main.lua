-- RL With Love

local ecs = require("vendor.evolved")
local F = require("ecs.constants.fragments")
local G = require("ecs.constants.groups")
local rendering_system = require("ecs.systems.rendering")


local scene_manager = {
    go = nil,
    currentScene = nil,
    createStartScene = require("ecs.scenes.start"),
    createGameScene = require("ecs.scenes.game")
}
scene_manager.go = function (scene)
    if scene_manager.currentScene then
        scene_manager.currentScene:destroy()
    end
    scene_manager.currentScene = scene
end

local current_scene = nil

function love.load()
    -- Seed RNG
    math.randomseed(os.time())

    ecs.spawn(rendering_system)

    -- Create a new scene
    scene_manager.currentScene = scene_manager.createStartScene(function(scene)
        scene_manager.go(scene_manager.createGameScene())
    end)
end

function love.update(dt)
   ecs.process_with(G.ON_UPDATE, dt)
end

function love.draw()
    ecs.process(G.ON_DRAW)
end

function love.keypressed(key, scancode, isrepeat)
    ecs.process_with(G.ON_KEY_PRESSED, key, scancode, isrepeat)
end

function love.resize(w, h)
end

-- TODO : Save when quit
function love.quit()
end
