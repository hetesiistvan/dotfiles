-- Show the created-at (birth) time of the hovered file in the status line
Status:children_add(function()
    local h = cx.active.current.hovered
    if not h or not h.cha.btime then
        return ""
    end

    return ui.Line({
        ui.Span(" created " .. os.date("%Y-%m-%d %H:%M", math.floor(h.cha.btime)) .. " "):fg("blue"),
    })
end, 500, Status.RIGHT)
