tag @s add x1di.restore_src
summon minecraft:item ~ ~0.1 ~ {Tags:["x1di.restored_new"],PickupDelay:10s,Age:0s,Item:{id:"minecraft:stone",count:1}}
execute as @e[type=minecraft:item,tag=x1di.restored_new,distance=..0.5,sort=nearest,limit=1] run data modify entity @s Item set from entity @e[type=minecraft:item_display,tag=x1di.restore_src,limit=1] item
tag @e[type=minecraft:item,tag=x1di.restored_new] remove x1di.restored_new
tag @s remove x1di.restore_src
