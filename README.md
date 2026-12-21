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

## Watch one slot inside a table

```lua
-- Keep the second slot up to date.
ReplicationController.WatchLocalPlayerValue("Loadout.2", function(item)
    slotLabel.Text = item or "Empty"
end)
```

If I remove the first item, the third item shifts into slot 2. The label updates automatically. I don’t have to figure out what moved or check whether an item was added or removed.

For a dictionary, I can use the same method with `"OwnedItems.IronSword"` to watch just that sword’s ownership.

If I need to know **what changed anywhere in the loadout**, I use `WatchLocalPlayerChanges` on `"Loadout"`. An insertion tells me which item was added and at what index.

Without these watchers, I’d have to get the starting data, handle updates, and make sure a menu opened later didn’t miss anything. Now I can add a new reward without writing any UI code.

[HUD example](Client/HUDController/Core/Methods.lua) · [Data paths](Shared/DataPaths.lua) · [My portfolio](https://thunderblox.dev/)

*This example uses the client controller from my private framework.*
