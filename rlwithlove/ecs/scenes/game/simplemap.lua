
local SimpleMap = {}
local _map = {}
SimpleMap.TILES = {
    floor = { char = ".", color = { 0.5, 0.5, 0.5 } },
    wall = { char = "#", color = { 1, 0, 0 } }
}

function SimpleMap.init (width, height)
    _map.width = width
    _map.height = height
    _map.tiles = {}

    for y = 1, _map.height do
        _map.tiles[y] = {}
        for x = 1, _map.width do
            if x == 1 or x == _map.width or y == 1 or y == _map.height then
                _map.tiles[y][x] = SimpleMap.TILES.wall
            elseif math.random() < 0.2 then
                _map.tiles[y][x] = SimpleMap.TILES.wall
            else
                _map.tiles[y][x] = SimpleMap.TILES.floor
            end
        end
    end

    return _map
end

function SimpleMap.first(char)
    for y, row in ipairs(_map.tiles) do
        for x, value in ipairs(row) do
            if value.char == "." then
                return {
                    x = x,
                    y = y,
                    value = value
                }
            end
        end
    end
end

function SimpleMap.map(callback)
    for y, row in ipairs(_map.tiles) do
        for x, value in ipairs(row) do
            callback(x, y, value)
        end
    end
end

return SimpleMap