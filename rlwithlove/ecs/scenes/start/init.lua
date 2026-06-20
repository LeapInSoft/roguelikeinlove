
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
local COLOR_MAP = {
    ["#"] = { 1, 0, 0 },
    [">"] = { 0, 1, 0 },
    ["default"] = { 1, 1, 1 }
}
return function ()
    local scene = Scene:new("StartScene")
    local seletor = scene:spawn({})
    local y = 1
    for line in string.gmatch(SCREEN, "[^\r\n]+") do
        local x = 1
        for char in string.gmatch(line, "[%z\1-\127\194-\244][\128-\191]*") do
            local color = COLOR_MAP[char] or COLOR_MAP["default"]
            local entitie = {
                [F.TilePosition] = { x = x, y = y },
                [F.Renderable] = { char = char, color = color }
            }
            if char == ">" then
                entitie[seletor] = true
            end
            scene:spawn(entitie)
            x = x + 1
        end
        y = y + 1
    end


    scene:spawn({
        [ecs.NAME] = "System.StartSceneSelector",
        [ecs.GROUP] = G.ON_UPDATE,
        [ecs.INCLUDES] = { seletor },
        [ecs.EXECUTE] = function (chunk, _, entity_count, dt)
            if entity_count ~= 1 then return end
            local selector = chunk:components(seletor)[1]
            for i = 1, entity_count do
                if love.keyboard.isDown("up") then
                    selector[F.TilePosition].y = math.max(1, selector[F.TilePosition].y - 1)
                elseif love.keyboard.isDown("down") then
                    selector[F.TilePosition].y = math.min(3, selector[F.TilePosition].y + 1)
                end
            end
        end
    })
    return scene
end
