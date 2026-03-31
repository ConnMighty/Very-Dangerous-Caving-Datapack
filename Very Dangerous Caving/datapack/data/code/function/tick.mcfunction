execute as @a at @s if predicate code:death_block_below run damage @s 9999999 stalagmite

execute as @a run attribute @s max_health base set 4
effect give @a saturation infinite 255 true

execute as @a unless score @s dashlevtimer matches 0.. run scoreboard players set @s dashlevtimer 0
#execute as @a at @s if predicate code:is_sneaking if block ~ ~-1 ~ air if score @s dashlevtimer matches 0 run effect give @s levitation 1 20 true
execute as @a at @s if predicate code:is_sneaking if block ~ ~-1 ~ air if score @s dashlevtimer matches 0 run data modify entity @s Motion[1] set value .8
execute as @a at @s if predicate code:is_sneaking if block ~ ~-1 ~ air if score @s dashlevtimer matches 0 run playsound entity.breeze.jump master @s ~ ~2 ~ .35 .8
#new double jump code ^ ^ ^
execute as @a at @s if predicate code:is_sneaking if block ~ ~-1 ~ air if score @s dashlevtimer matches 0 run scoreboard players set @s dashlevtimer 47
execute as @a at @s unless score @s dashlevtimer matches 0 run scoreboard players remove @s dashlevtimer 1
#execute as @a at @s if score @s dashlevtimer matches 41 run effect clear @s levitation
execute as @a at @s unless block ~ ~-1 ~ air if score @s dashlevtimer matches ..30 run scoreboard players set @s dashlevtimer 0

execute as @a run title @s actionbar {"score":{"name":"@s","objective":"dashlevtimer"}}

#clear @a[gamemode=adventure] stick
#item replace entity @a[gamemode=adventure] weapon with stick[item_model=air,consumable={consume_seconds:0,has_consume_particles:false,sound:"block.sand.break"},item_name=""]
#kill @e[type=item]

execute as @a at @s positioned ~ ~1 ~ if block ^ ^ ^1 air run effect clear @s slow_falling


execute as @a at @s if block ~ ~-.5 ~ gold_block run spawnpoint @s ~ ~ ~
execute as @e[tag=sparkles] at @s run particle end_rod ~ ~ ~ 1 .1 1 0 2 force @a

execute as @a[advancements={code:relog_detect=false}] run kill @s
execute as @a[advancements={code:relog_detect=false}] run advancement grant @s only code:relog_detect

team join player @a

