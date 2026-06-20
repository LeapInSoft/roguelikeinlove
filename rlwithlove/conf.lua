function love.conf(t)
    t.window.title = "Roguelike With Love"
    t.window.width = 960
    t.window.height = 720
    t.window.resizable = true
    t.window.minwidth = 480
    t.window.minheight = 360
    t.console = true
    t.version = "11.5"
    t.modules.joystick = true
    t.modules.audio = true
    t.modules.physics = false
end
