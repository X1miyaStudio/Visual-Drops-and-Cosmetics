scoreboard players set @s x1di.lock_key 0
execute unless score $allow_key_trigger x1di.cfg matches 1 run return run title @s actionbar {"translate":"x1miya_itemdrop.message.key_disabled","fallback":"XS // Free key trigger is disabled in survival. Craft the XS Lock Key instead.","color":"yellow"}
execute if entity @s[tag=x1di.claimed_key] run return run title @s actionbar {"translate":"x1miya_itemdrop.message.key_already_claimed","fallback":"XS // You already claimed your Lock Key.","color":"yellow"}
tag @s add x1di.claimed_key
function x1miya_itemdrop:tool/give_lock_key
