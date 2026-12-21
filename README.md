# ReplicationService

When you buy an Iron Sword for 100 coins, how does the HUD know you have 50 left?

I use ReplicationService to keep the client updated as the server changes player data. My HUD watches the fields it displays. That way the shop, quest system, and daily rewards can all change the same balance without each one having to update the UI.

### One purchase, two changes

| HUD | Before | After |
| --- | --- | --- |
| Balance | 150 coins | 50 coins |
| Iron Sword | Not owned | Owned |

The [shop](https://github.com/Thunderthigh7/ActionService) handles the purchase on the server. On the client, I use one method from my replication controller.

```lua
local balanceConnection = ReplicationController.WatchLocalPlayerValue(DataPaths.Coins, function(value)
	coins.Text = tostring(value) .. " coins"
end)
```

That callback gets the current value when the player's replica is ready. It runs again when the value changes. If a quest awards 25 coins next, the same label shows **75 coins**. The shop doesn't have to be open.

I use the same method to watch `OwnedItems.IronSword`. If the purchase is rejected, neither field changes. There's no client-side deduction to undo.

[See both HUD bindings](Client/HUDController/Core/Methods.lua) · [See the two data paths](Shared/DataPaths.lua)

### About this sample

This is the client side of one feature from my private Roblox framework. The server supplies the player's private replica. The sample assumes a persistent `HUD` screen with `Coins` and `IronSword` text labels. The controller disconnects both listeners when the screen is destroyed.

I’ve included only the code that uses the framework. The replication internals and the rest of the game are private.

[My portfolio](https://thunderblox.dev/)
