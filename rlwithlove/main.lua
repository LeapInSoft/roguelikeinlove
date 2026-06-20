-- RL With Love

local ecs = require("vendor.evolved")
local F = require("ecs.constants.fragments")
local G = require("ecs.constants.groups")
local rendering_system = require("ecs.systems.rendering")


local scene_manager = {
    currentScene = nil,
    createStartScene = require("ecs.scenes.start"),
    createGameScene = require("ecs.scenes.game")
}

local function nextScene (scene)
    print("Next scene: " .. scene)
    if scene_manager.currentScene then
        scene_manager.currentScene:destroy()
        scene_manager.currentScene = nil
    end
    if type(scene_manager[scene]) == "function" then
        scene_manager.currentScene = scene_manager[scene](nextScene)
    else
        print("Scene not found: " .. scene)
    end
end


function love.load()
    -- Seed RNG
    math.randomseed(os.time())

    ecs.spawn(rendering_system)

    -- Create a new scene
    nextScene("createStartScene")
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
