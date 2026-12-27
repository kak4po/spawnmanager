# Spawn manager

Decides where players appear on a server, both when they join and after they die.

It is one of the resources every new server starts with. When you click **Create server** in SudoSix, the newest version is downloaded from here.

## What it does

- Puts new players at your first spawn point, or a random one
- Brings players back after they die, at the closest spawn point by default
- Lets you add as many spawn points as you like
- Lets other resources take over spawning

By default, players appear on the runway of Vice City Airport.

## Install

New servers made with SudoSix already have it. To add it yourself:

1. Download this repository (**Code > Download ZIP**).
2. Put the files in your server's `resources` folder, in a folder called `spawnmanager`.
3. Add this line to your `server.cfg`:

```
ensure spawnmanager
```

## Settings

Everything is in `config.lua`. Save the file and it counts from the next spawn.

```lua
Config.SpawnPoints = {
    { label = 'Vice City Airport', x = -3553.8, y = -258.0, z = 9.1, heading = 70.9 },
}

Config.FirstSpawn = 'first'
Config.Respawn = 'nearest'
Config.RespawnAfter = 3000
```

| Setting | What it does | Choices |
|---|---|---|
| `Config.SpawnPoints` | Where players can appear | `x`, `y`, `z`, and `heading` (the way they face, 0 to 360) |
| `Config.FirstSpawn` | Where they appear when they join | `'first'`, `'random'` |
| `Config.Respawn` | Where they come back after dying | `'nearest'`, `'first'`, `'random'`, `'here'` (where they died) |
| `Config.RespawnAfter` | How long they wait after dying | Milliseconds, so `3000` is 3 seconds |

**Tip:** type `coords` in the F8 console to see where you are standing, then copy the numbers into a new spawn point.

## For developers

These work from the client scripts of other resources.

```lua
-- Stop automatic spawning, so your own resource decides
exports.spawnmanager:setAutoSpawn(false)

-- Spawn the player somewhere. model and the function are optional
exports.spawnmanager:spawnPlayer({ x = -3553.8, y = -258.0, z = 9.1, heading = 70.9 }, function()
    print('spawned')
end)

-- Respawn the player now, using Config.Respawn
exports.spawnmanager:forceRespawn()
```

The `playerSpawned` event runs every time the player has appeared:

```lua
AddEventHandler('playerSpawned', function()
    print('welcome')
end)
```

## Files

| File | What it is |
|---|---|
| `fxmanifest.lua` | Tells the server what to load |
| `config.lua` | Your settings |
| `client.lua` | The script itself |
