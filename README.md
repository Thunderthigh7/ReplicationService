# ReplicationService

**I can give the same method a path to one number, an entire inventory, or a single item inside it.**

If I only send an event when a player earns coins, a menu opened later misses it. ReplicationService keeps the latest data on the client. Once the player's replica is ready, a watcher reads the value immediately and keeps listening. Opening another menu doesn't require another trip to the server.

```lua
local balanceConnection = ReplicationController.WatchLocalPlayerValue(DataPaths.Coins, function(value)
	coins.Text = tostring(value) .. " coins"
end)
```

### What can I watch?

I can pass any path in the player's replicated data. These are examples of what the first callback receives.

| Path | Value |
| --- | --- |
| `"Coins"` | A number like `150` |
| `"OwnedItems"` | A dictionary like `{IronSword = true}` |
| `"OwnedItems.IronSword"` | Just `true` for that sword |
| `"Loadout"` | An array like `{"IronSword", "Shield"}` |
| `"Loadout.2"` | Just `"Shield"` |

### What exactly changed?

For an inventory, I often need to know which row to update. I use `WatchLocalPlayerChanges` on the collection. It gives me the initial contents, then reports changes inside it.

- **Dictionary:** If the server sets `OwnedItems.IronSword` directly, I get the changed path and the new value, `true`. I can mark that one item as owned.
- **Array:** If the server inserts a bow into `Loadout`, I get `TableInsert`, the array path, the bow, and its index. I can add one slot without comparing two inventories.

If the server replaces a whole table, the watcher reports that replacement. The [sword purchase](https://github.com/Thunderthigh7/ActionService) only needs two value watchers. Whether the shop spends coins or a quest awards them, the same balance label stays current.

[See both HUD bindings](Client/HUDController/Core/Methods.lua) · [See the two data paths](Shared/DataPaths.lua)

### About this sample

This client example requires my private Roblox framework and a persistent `HUD` with `Coins` and `IronSword` text labels. Both watchers disconnect when the HUD is destroyed.

[My portfolio](https://thunderblox.dev/)
