
local sceneManager = {}

sceneManager.currentScene = nil
sceneManager.scenes = {
    ["start"] = require("ecs.scenes.start"),
    ["game"] = require("ecs.scenes.game")
}


local function nextScene (scene)
    if sceneManager.currentScene then
        sceneManager.currentScene:destroy()
        sceneManager.currentScene = nil
    end
    if type(sceneManager.scenes[scene]) == "function" then
        sceneManager.currentScene = sceneManager.scenes[scene](nextScene)
    else
        print("Scene not found: " .. scene)
    end
end

sceneManager.nextScene = nextScene

return sceneManager