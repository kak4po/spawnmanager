-- Puts the player in the world. Other resources can take over:
--   exports.spawnmanager:setAutoSpawn(false)
--   exports.spawnmanager:spawnPlayer({ x = 0, y = 0, z = 0, heading = 0, model = 'name' }, function() ... end)

local auto, waiting = true, nil

local function pick(how, at)
    local points = Config.SpawnPoints
    if how == 'random' then return points[math.random(#points)] end
    if how == 'here' and at then return { x = at.x, y = at.y, z = at.z, heading = 0 } end
    if how == 'nearest' and at then
        local best, dist = points[1], math.huge
        for _, p in ipairs(points) do
            local d = #(vector3(p.x, p.y, p.z) - at)
            if d < dist then best, dist = p, d end
        end
        return best
    end
    return points[1]
end

local function spawnPlayer(point, done)
    point = point or pick(Config.FirstSpawn)
    waiting = done
    SudoSix.Spawn(point.x, point.y, point.z, point.heading or 0, point.model)
end

exports('spawnPlayer', spawnPlayer)
exports('setAutoSpawn', function(on) auto = on == true end)
exports('forceRespawn', function() spawnPlayer(pick(Config.Respawn, GetEntityCoords(PlayerPedId()))) end)

AddEventHandler('sudosix:ready', function() -- the world has loaded and the player isn't in it yet
    if auto then spawnPlayer(pick(Config.FirstSpawn)) end
end)

AddEventHandler('sudosix:died', function(at)
    if not auto then return end
    Wait(Config.RespawnAfter)
    if auto and SudoSix.IsDead() then spawnPlayer(pick(Config.Respawn, at)) end
end)

AddEventHandler('playerSpawned', function()
    local done = waiting
    waiting = nil
    if done then done() end
end)
