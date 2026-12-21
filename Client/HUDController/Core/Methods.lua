--[[
    Methods

        Shows the player's current balance and sword ownership.
        The same callbacks handle the initial values and later updates.
    -
--]]

--============================--
--          SERVICES          --
--============================--
local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")

--========================--
--      DEPENDENCIES      --
--========================--
local ReplicationController = require(ReplicatedStorage.Client.Controllers.Framework.ReplicationController.API)
local DataPaths = require(ReplicatedStorage.SharedScripts.Config.DataPaths)

--============================--
--         PUBLIC API         --
--============================--
local Methods = {}

--- Binds the persistent HUD to the local player's private replica.
--- @return nil
function Methods.Start()
	local playerGui = Players.LocalPlayer:WaitForChild("PlayerGui")
	local hud = playerGui:WaitForChild("HUD")
	local coins = hud:WaitForChild("Coins")
	local sword = hud:WaitForChild("IronSword")

	local balanceConnection = ReplicationController.WatchLocalPlayerValue(DataPaths.Coins, function(value)
		coins.Text = tostring(value) .. " coins"
	end)

	local swordConnection = ReplicationController.WatchLocalPlayerValue(DataPaths.IronSword, function(owned)
		sword.Text = if owned then "Owned" else "Not owned"
	end)

	hud.Destroying:Connect(function()
		balanceConnection:Disconnect()
		swordConnection:Disconnect()
	end)
end

return Methods
