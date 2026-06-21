local AnimQueue = {}

local _queue = {}

function AnimQueue.add(duration, on_update, on_done)
    table.insert(_queue, { duration = duration, elapsed = 0, on_update = on_update, on_done = on_done })
end

function AnimQueue.isBusy()
    return #_queue > 0
end

function AnimQueue.update(dt)
    if #_queue == 0 then return end
    local anim = _queue[1]
    anim.elapsed = anim.elapsed + dt
    local t = math.min(anim.elapsed / anim.duration, 1.0)
    if anim.on_update then anim.on_update(t) end
    if t >= 1.0 then
        if anim.on_done then anim.on_done() end
        table.remove(_queue, 1)
    end
end

return AnimQueue