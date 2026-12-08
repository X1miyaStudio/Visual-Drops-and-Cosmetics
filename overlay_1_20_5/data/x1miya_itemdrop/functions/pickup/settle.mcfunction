execute as @e[type=minecraft:item_display,tag=x1di.display,tag=x1di.pending] at @s run function x1miya_itemdrop:pickup/settle_display
tag @a[tag=x1di.picking_up] remove x1di.picking_up
