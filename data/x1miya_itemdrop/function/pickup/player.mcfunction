# Limit to one active pickup probe per player per tick to prevent vanilla item-entity merging
execute if entity @s[tag=x1di.picking_up] run return 0
execute if entity @s[gamemode=spectator] run return 0
execute unless entity @e[type=minecraft:item_display,tag=x1di.source,limit=1] run return 0

# Spawn invulnerable, zero-gravity probe at torso height (~ ~1.05 ~) above hopper suction & away from ground items
execute at @s run summon minecraft:item ~ ~1.05 ~ {Tags:["x1di.internal","x1di.pickup_probe","x1di.new"],PickupDelay:0s,Age:0s,Invulnerable:1b,NoGravity:1b,Motion:[0.0d,0.0d,0.0d],Item:{id:"minecraft:stone",count:1}}

execute at @s as @e[type=minecraft:item,tag=x1di.new,distance=..1.5,sort=nearest,limit=1] run scoreboard players operation @s x1di.id = $pair x1di.tmp
execute at @s as @e[type=minecraft:item,tag=x1di.new,distance=..1.5,sort=nearest,limit=1] run data modify entity @s Item set from entity @e[type=minecraft:item_display,tag=x1di.source,limit=1] item
execute at @s as @e[type=minecraft:item,tag=x1di.new,distance=..1.5,sort=nearest,limit=1] store result score @s x1di.tmp run data get entity @e[type=minecraft:item_display,tag=x1di.source,limit=1] item.count
execute at @s run data modify entity @e[type=minecraft:item,tag=x1di.new,distance=..1.5,sort=nearest,limit=1] Owner set from entity @s UUID
execute at @s if entity @e[type=minecraft:item,tag=x1di.new,distance=..1.5,limit=1] run scoreboard players set $probe_spawned x1di.tmp 1
execute at @s run tag @e[type=minecraft:item,tag=x1di.new,distance=..1.5,sort=nearest,limit=1] remove x1di.new
execute if score $probe_spawned x1di.tmp matches 1 run tag @s add x1di.picking_up
