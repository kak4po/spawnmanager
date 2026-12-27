-- Change anything here and save. It counts from the next spawn.

Config = {}

-- Where players can appear. Add as many as you like: x, y, z, and the way they face (0 to 360).
-- Tip: type  coords  in the F8 console to see where you are standing.
Config.SpawnPoints = {
    { label = 'Vice City Airport', x = -3553.8, y = -258.0, z = 9.1, heading = 70.9 },
}

-- The first time:     'first' = the first one above, 'random' = any of them
Config.FirstSpawn = 'first'

-- After dying:        'nearest' = the closest one, 'first', 'random', or 'here' = where you died
Config.Respawn = 'nearest'
Config.RespawnAfter = 3000 -- milliseconds