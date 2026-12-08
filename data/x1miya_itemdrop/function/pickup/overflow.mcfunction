scoreboard players operation $extra x1di.tmp = $remaining x1di.tmp
scoreboard players operation $extra x1di.tmp -= $original x1di.tmp
execute store result entity @e[type=minecraft:item,tag=x1di.match,limit=1] Item.count int 1 run scoreboard players get $extra x1di.tmp
execute as @e[type=minecraft:item,tag=x1di.match,limit=1] run data merge entity @s {NoGravity:0b,Invulnerable:0b}
execute as @e[type=minecraft:item,tag=x1di.match,limit=1] run tag @s remove x1di.internal
execute as @e[type=minecraft:item,tag=x1di.match,limit=1] run tag @s remove x1di.pickup_probe
execute as @e[type=minecraft:item,tag=x1di.match,limit=1] run tag @s remove x1di.match

execute as @e[type=minecraft:interaction,tag=x1di.hitbox,tag=x1di.pending] if score @s x1di.id = $pair x1di.tmp run function x1miya_itemdrop:pickup/none_hitbox
tag @s remove x1di.pending
