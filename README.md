# ReplicationService

I made ReplicationService for my Roblox framework to keep things like coin counters, inventories, and hotbars in sync with the server.

**On the client, I require one module, pick a path, and tell it what to do when the data changes.** I can watch a single number, a whole table, or one item inside it.

```lua
local ReplicationController = require(game.ReplicatedStorage.Client.Controllers.Framework.ReplicationController.API)

ReplicationController.WatchLocalPlayerValue("Coins", function(coins)
	coinsLabel.Text = tostring(coins) .. " coins"
end)
```

The label gets the current balance as soon as the data is ready. Whether I [buy a sword](https://github.com/Thunderthigh7/ActionService) or finish a quest, the same listener keeps it updated.

## Show new items without flagging everything on login

My inventory is a dictionary keyed by item ID. I want to show everything the player already owns, but only put a **New** badge on items they receive after that.

```lua
ReplicationController.WatchLocalPlayerMap("Inventory", {
	Initial = displayInventory,

	Added = function(item, id)
		createCard(item, id)
		showNewBadge(id)
	end,

	Updated = updateCard,
	Removed = removeCard,
})
```

If I upgrade one sword, `updateCard(item, id)` gets that sword and its ID. I don’t have to compare two inventories or rebuild every card to find the one that changed.

## Keep a hotbar in order

For an array, I care about where the item goes. My callbacks get the item and its slot number.

```lua
ReplicationController.WatchLocalPlayerArray("Loadout", {
	Initial = displayHotbar,
	Inserted = insertSlot,
	Removed = removeSlot,
	Updated = updateSlot,
	Replaced = displayHotbar,
})
```

If I remove the shield from slot 2, `removeSlot("Shield", 2)` runs once. My UI can shift the remaining slots over. If the server replaces the entire loadout, `displayHotbar` gets the new list.

**Every callback is optional.** If I only want a pickup notification, this is all I need.

```lua
ReplicationController.WatchLocalPlayerMap("Inventory", {
	Added = showPickupNotification,
})
```

[HUD example](Client/HUDController/Core/Methods.lua) · [Data paths](Shared/DataPaths.lua) · [My portfolio](https://thunderblox.dev/)

*These examples show how I use my private framework. The display functions belong to the game.*
