
local SceneManager = {}

_scenes = {
    ["start"] = require("ecs.scenes.start"),
    ["game"] = require("ecs.scenes.game")
}

local function SceneManager:new()
    self.currentScene = nil
end

local function SceneManager:go(scene)
    if self.currentScene then
        self.currentScene:destroy()
        self.currentScene = nil
    end
    sceneCreator = _scenes[scene]
    if type(_scenes[sceneCreator]) == "function" then
        self.currentScene = _scenes[sceneCreator](nextScene)
    else
        print("Scene not found: " .. scene)
    end
end

return SceneManager