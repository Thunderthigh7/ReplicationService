# ReplicationService

I made ReplicationService so my Roblox games can keep menus, inventories, and hotbars up to date as players earn, spend, and equip items.

**Once the server shares a value with the player, I can use it on any screen without adding more server code.** On the client, I pick a path like `"Coins"` and give the controller a function to call.

```lua
local ReplicationController = require(game.ReplicatedStorage.Client.Controllers.Framework.ReplicationController.API)

ReplicationController.WatchLocalPlayerValue("Coins", function(coins)
	coinsLabel.Text = tostring(coins) .. " coins"
end)
```

If I earn a reward while the shop is closed, the label shows the latest balance when I open it. When I [buy a sword](https://github.com/Thunderthigh7/ActionService), the same function updates the label.

## Update one item in an inventory

Each item has its own ID. I use that ID to update just the card that changed, even if the player owns hundreds of items.

```lua
ReplicationController.WatchLocalPlayerMap("Inventory", {
	Initial = displayInventory,
	Added = showNewItem,
	Updated = updateCard,
	Removed = removeCard,
})
```

| When | Which of my functions runs? |
| --- | --- |
| The inventory first loads | `displayInventory(items)` shows everything the player owns. |
| The player gets a sword | `showNewItem(item, id)` adds a card with a **New** badge. |
| The sword levels up | `updateCard(item, id)` updates that card without marking it new again. |
| The player sells it | `removeCard(item, id)` removes that card. |

## Keep a hotbar in order

A hotbar is an ordered list, so I need the slot number. **The names on the right are functions I write for my UI.** The controller calls them when the corresponding change arrives.

```lua
ReplicationController.WatchLocalPlayerArray("Loadout", {
	Initial = displayHotbar,
	Inserted = insertSlot,
	Removed = removeSlot,
	Updated = updateSlot,
	Replaced = displayHotbar,
})
```

If I remove a shield from slot 2, the controller calls `removeSlot("Shield", 2)` once. My UI shifts the remaining slots over. I only redraw the whole hotbar when it first loads or the server replaces the list.

I can leave out any functions I don’t need. For a pickup notification alone, I just use `Added`.

[HUD example](Client/HUDController/Core/Methods.lua) · [Data paths](Shared/DataPaths.lua) · [My portfolio](https://thunderblox.dev/)

*These examples use the client controller from my private framework.*
