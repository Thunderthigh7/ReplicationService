# ReplicationService

ReplicationService is part of my Roblox framework. I use it to keep things like coin counters, inventories, and shop menus up to date as the server changes a player’s data.

**I give the client one path to watch and one function to run when it changes.** The path can point to anything in the player’s replicated data, from a single number to an array, a dictionary, or one item inside it.

## Watch a value

```lua
-- Show the current balance and keep it updated.
ReplicationController.WatchLocalPlayerValue("Coins", function(coins)
    coinsLabel.Text = tostring(coins) .. " coins"
end)
```

If I open the shop with 150 coins, the label shows 150 as soon as the data is ready. If I [buy a sword](https://github.com/Thunderthigh7/ActionService) for 100, it shows 50. If a quest gives me 25, it shows 75. **That’s all the code the label needs.**

## Watch changes inside a table

```lua
-- Show which item was added to the loadout and where.
ReplicationController.WatchLocalPlayerChanges("Loadout", function(change)
    if change.action == "TableInsert" then
        print(change.value, change.previousValueOrIndex)
    end
end)
```

If the server inserts `"IronSword"` into slot 2, this prints `IronSword 2`. I can update that slot without comparing the old and new loadouts.

For a dictionary, I use the same method and check for `Set` instead. If I watch `"OwnedItems"` and the server sets `"OwnedItems.IronSword"` to `true`, the callback gets the changed path in `change.changedPath` and the new value in `change.value`.

Without these watchers, I’d have to get the starting data, handle updates, and make sure a menu opened later didn’t miss anything. Now I can add a new reward without writing any UI code.

[HUD example](Client/HUDController/Core/Methods.lua) · [Data paths](Shared/DataPaths.lua) · [My portfolio](https://thunderblox.dev/)

*This example uses the client controller from my private framework.*
