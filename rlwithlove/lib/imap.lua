return function (t, callback)
    if not callback then return end
    for i, value in ipairs(t) do
        callback(i, value)
    end
end