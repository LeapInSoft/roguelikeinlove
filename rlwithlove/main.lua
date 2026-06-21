-- RL With Love

local ecs = require("vendor.evolved")
local G = require("ecs.constants.groups")
local rendering_system = require("ecs.systems.rendering")

local sceneManager = require("ecs.scenes.scene_manager")

local VIRTUAL_WIDTH = 480  -- La largeur fixe de ton jeu (en pixels)
local VIRTUAL_HEIGHT = 270 -- La hauteur fixe de ton jeu (en pixels)
local canvas

function love.load()
    -- Seed RNG
    math.randomseed(os.time())
    VIRTUAL_WIDTH, VIRTUAL_HEIGHT = love.graphics.getDimensions()
    canvas = love.graphics.newCanvas(VIRTUAL_WIDTH, VIRTUAL_HEIGHT)
    canvas:setFilter("nearest", "nearest")
    
    ecs.spawn(rendering_system)

    -- Create a new scene
    sceneManager.nextScene("start")
end

function love.update(dt)
   ecs.process_with(G.ON_UPDATE, dt)
end

function love.draw()
    love.graphics.setCanvas(canvas)
    love.graphics.clear()
    ecs.process(G.ON_DRAW)
    love.graphics.setCanvas()
    local window_width, window_height = love.graphics.getDimensions()
    local scale = math.min(window_width / VIRTUAL_WIDTH, window_height / VIRTUAL_HEIGHT)
    local x = (window_width - (VIRTUAL_WIDTH * scale)) / 2
    local y = (window_height - (VIRTUAL_HEIGHT * scale)) / 2
    love.graphics.setColor(1, 1, 1)
    love.graphics.draw(canvas, x, y, 0, scale, scale)
end

function love.keypressed(key, scancode, isrepeat)
    ecs.process_with(G.ON_KEY_PRESSED, key, scancode, isrepeat)
end

function love.resize(w, h)
end

-- TODO : Save when quit
function love.quit()
end
