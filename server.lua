local ledgerSource = assert(LoadResourceFile(GetCurrentResourceName(), 'ledger.lua'))
local ledger = assert(load(ledgerSource, '@ledger.lua'))()
local award = assert(math.tointeger(Rewards.dailyPoints), 'dailyPoints must be an integer')
assert(award > 0 and award <= 1000000, 'dailyPoints must be between 1 and 1000000')

local function notice(player, message)
    TriggerClientEvent('orbit_rewards:notice', player, message)
end

local function readRecord(key)
    local raw = GetResourceKvpString(key)
    if not raw then return true, nil end
    local ok, record = pcall(json.decode, raw)
    if not ok or type(record) ~= 'table' or math.type(record.day) ~= 'integer'
        or math.type(record.points) ~= 'integer' or record.points < 0
        or record.points > math.maxinteger - award then
        return false, nil
    end
    return true, record
end

RegisterCommand('dailyreward', function(player)
    if player <= 0 then return end
    local license = GetPlayerIdentifierByType(player, 'license')
    if not license then
        notice(player, 'Daily reward requires a Rockstar license identifier.')
        return
    end

    local key = 'daily:v1:' .. license
    local valid, previous = readRecord(key)
    if not valid then
        notice(player, 'Reward storage is unavailable. Contact a server administrator.')
        return
    end

    local record, balance = ledger.claim(previous, os.time() // 86400, award)
    if not record then
        notice(player, ('Already claimed. Balance: %d points.'):format(balance))
        return
    end

    SetResourceKvp(key, json.encode(record))
    notice(player, ('Claimed %d points. Balance: %d points.'):format(award, record.points))
end, false)
