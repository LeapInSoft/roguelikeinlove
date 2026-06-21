return function (t, callback)
    if not callback then return end
    for key, value in pairs(t) do
        callback(key, value)
    end
end