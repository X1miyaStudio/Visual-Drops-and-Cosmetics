scoreboard players set $probe_spawned x1di.tmp 0
execute as @e[type=minecraft:item_display,tag=x1di.display] if score @s x1di.id = $pair x1di.tmp run tag @s add x1di.source

execute on target run function x1miya_itemdrop:pickup/player

execute if score $probe_spawned x1di.tmp matches 1 run tag @s add x1di.pending
execute if score $probe_spawned x1di.tmp matches 1 as @e[type=minecraft:item_display,tag=x1di.source] run tag @s add x1di.pending
execute unless score $probe_spawned x1di.tmp matches 1 run data remove entity @s interaction

execute as @e[type=minecraft:item_display,tag=x1di.source] run tag @s remove x1di.source
