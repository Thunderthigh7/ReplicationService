# ReplicationService

**I want to add a new way to earn coins without touching every screen that shows them.**

If I just send an event whenever the balance changes, a screen that opens later misses it. I'd also have to fetch the starting balance and keep a copy up to date for every screen to read.

ReplicationService keeps the player's client in sync with the server. I tell each screen which value it needs. One callback handles both the current value and future changes.

```lua
local balanceConnection = ReplicationController.WatchLocalPlayerValue(DataPaths.Coins, function(value)
	coins.Text = tostring(value) .. " coins"
end)
```

### What if I open my inventory after earning coins?

| What happens | What the player sees |
| --- | --- |
| Join with 150 coins | The HUD shows 150 when the replica is ready |
| [Buy the Iron Sword](https://github.com/Thunderthigh7/ActionService) for 100 | The HUD shows 50 and the sword changes to Owned |
| Finish a quest worth 25 | The same label shows 75 |
| Open an inventory screen that watches coins | It starts at 75, even though it missed the purchase and reward |

### Why this saves me time

- **New reward?** I update the balance on the server. Every screen watching it already knows what to do.
- **New screen?** I add a watcher there. I don't have to edit the shop, quests, or rewards.
- **Bigger inventory?** After the initial sync, a single coin update can send just the changed path and value. A player with 5,000 items doesn't need their inventory sent again to update one number.

[See both HUD bindings](Client/HUDController/Core/Methods.lua) · [See the two data paths](Shared/DataPaths.lua)

### About this sample

This client example requires my private Roblox framework and a persistent `HUD` with `Coins` and `IronSword` text labels. Both watchers disconnect when the HUD is destroyed.

[My portfolio](https://thunderblox.dev/)
