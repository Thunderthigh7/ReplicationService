# ReplicationService

I built ReplicationService so I can keep my game's UI up to date without writing separate networking code for every screen.

**Once the server shares a value, I pick its path and write one function on the client.** The controller calls that function with the current value as soon as it's available, then calls it again when the value changes.

```lua
local ReplicationController = require(game.ReplicatedStorage.Client.Controllers.Framework.ReplicationController.API)
```

## My player’s data

I use `WatchLocalPlayerValue` for private data like my coin balance. When I [buy a sword](https://github.com/Thunderthigh7/ActionService), the balance updates. If I earn coins while the shop is closed, the shop shows the correct balance when I open it.

```lua
ReplicationController.WatchLocalPlayerValue("Coins", function(coins)
	coinsLabel.Text = tostring(coins) .. " coins"
end)
```

## Data everyone in the server shares

I use `WatchGlobalValue` for the current round. When a player joins halfway through a match, their HUD can show the current phase immediately.

```lua
ReplicationController.WatchGlobalValue({"Round", "Phase"}, function(phase)
	roundLabel.Text = phase
end)
```

## Another player’s public data

I use `WatchPublicPlayerValue` to show a player's level above their character. I pass their user ID and the path to the level the server shares publicly. Their private data stays private.

```lua
ReplicationController.WatchPublicPlayerValue(otherPlayer.UserId, "Level", function(level)
	levelLabel.Text = "Level " .. tostring(level)
end)
```

If I want that same level on a leaderboard, I can watch it there too. The code that awards XP doesn't need to know which screens display the level.

[HUD example](Client/HUDController/Core/Methods.lua) · [Data paths](Shared/DataPaths.lua) · [My portfolio](https://thunderblox.dev/)

*These examples use sample data paths and the client controller from my private framework.*
