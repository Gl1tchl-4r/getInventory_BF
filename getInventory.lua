local InventoryController = require(game:GetService("ReplicatedStorage").Controllers.UI.Inventory)
local ItemReplication = require(game:GetService("ReplicatedStorage").Util.ItemReplication)

local itemList = {
    { name = "Leviathan Heart", id = 570 },
}

for _, item in ipairs(InventoryController:GetTiles()) do
    local itemId = item.ItemId
    local uid = item.NetworkedUID
    local count = ItemReplication.Quantity.readClient(itemId, uid)

    for _, target in ipairs(itemList) do
        if itemId == target.id then
            print(target.name, count)
        end
    end
end
