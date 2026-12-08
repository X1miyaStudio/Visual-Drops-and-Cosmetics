execute as @e[type=minecraft:item_display,tag=x1di.display] at @s run function x1miya_itemdrop:pair/restore_item
kill @e[type=minecraft:item_display,tag=x1di.display]
kill @e[type=minecraft:interaction,tag=x1di.hitbox]
kill @e[type=minecraft:item,tag=x1di.pickup_probe]
tag @a remove x1di.picking_up
tag @a remove x1di.claimed_key
team remove x1di.glow_lock
team remove x1di.glow_unlock
scoreboard objectives remove x1di.id
scoreboard objectives remove x1di.life
scoreboard objectives remove x1di.tmp
scoreboard objectives remove x1di.yaw
scoreboard objectives remove x1di.lock_key
scoreboard objectives remove x1di.glow
scoreboard objectives remove x1di.cfg
tellraw @a [{"text":"[Visual Drops] ","color":"aqua"},{"text":"Uninstalled cleanly and restored grounded items. Disable or remove the datapack to finalize.","color":"yellow"}]
