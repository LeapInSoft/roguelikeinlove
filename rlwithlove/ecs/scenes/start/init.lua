
local ecs = require("vendor.evolved")
local F = require("ecs.constants.fragments")
local G = require("ecs.constants.groups")

local Scene = require("ecs.scenes.scene")

local SCREEN = [[
##########################################
#       RL With Love                     #
#       A Roguelike Template for LÖVE2D  #
##########################################
> New Game
  Continue
]]
local NUMBER_OF_CHOICES = 2
local COLOR_MAP = {
    ["#"] = { 1, 0, 0 },
    [">"] = { 0, 1, 0 },
    ["default"] = { 1, 1, 1 }
}
return function (nextSceneCallback)
    local scene = Scene:new("StartScene")
    local _F = { Selector = scene:id() }
    local min_y = 0
    local max_y = 0

    local y = 1
    for line in string.gmatch(SCREEN, "[^\r\n]+") do
        local x = 1
        for char in string.gmatch(line, "[%z\1-\127\194-\244][\128-\191]*") do
            local color = COLOR_MAP[char] or COLOR_MAP["default"]
            local e = {
                [F.TilePosition] = { x = x, y = y },
                [F.Renderable] = { char = char, color = color },
            }
            if char == ">" then
---             @diagnostic disable-next-line: assign-type-mismatch
                e[_F.Selector] = true
                min_y = y
                max_y = min_y + NUMBER_OF_CHOICES - 1
            end
            scene:spawn(e)
            x = x + 1
        end
        y = y + 1
    end


    scene:spawn({
        [ecs.NAME] = "System.StartSceneKeyPressed",
        [ecs.GROUP] = G.ON_KEY_PRESSED,
        [ecs.INCLUDES] = { _F.Selector },
        [ecs.EXECUTE] = function (chunk, _, entity_count, key, scancode, isrepeat)
            if entity_count ~= 1 then return end
            local pos = chunk:components(F.TilePosition)[1]
   
            if key == "up" and not isrepeat then
                pos.y = math.max(min_y, pos.y - 1)
            elseif key == "down" and not isrepeat then
                pos.y = math.min(max_y, pos.y + 1)
            elseif key == "return" then
                if pos.y == min_y then
                    print("Starting new game...")
                    local _ = nextSceneCallback and nextSceneCallback("createGameScene")
                elseif pos.y == min_y + 1 then
                    -- TODO : Load game
                end
            end

        end
    })
    return scene
end
