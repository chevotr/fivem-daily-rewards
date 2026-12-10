local Ledger = {}

function Ledger.claim(previous, utcDay, award)
    if previous and previous.day >= utcDay then
        return nil, previous.points
    end

    local total = previous and previous.points or 0
    return { day = utcDay, points = total + award }
end

return Ledger
