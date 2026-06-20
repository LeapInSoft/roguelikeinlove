-- RL With Love

local ecs = require("vendor.evolved")
local F = require("ecs.constants.fragments")
local G = require("ecs.constants.groups")
local rendering_system = require("ecs.systems.rendering")

local sceneManager = require("ecs.scenes.scene_manager")

function love.load()
    -- Seed RNG
    math.randomseed(os.time())

    ecs.spawn(rendering_system)

    -- Create a new scene
    sceneManager.nextScene("start")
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
