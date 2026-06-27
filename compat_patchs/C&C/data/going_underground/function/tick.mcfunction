execute if score #timer going_underground matches 200.. run function going_underground:germination/check
execute if score #timer going_underground matches 200.. run scoreboard players set #timer going_underground 0
scoreboard players add #timer going_underground 1

scoreboard players remove @e[type=marker, tag=veronze_light] light_timer 1
execute as @e[type=marker, tag=veronze_light, scores={light_timer=..0}] at @s run fill ~ ~ ~ ~ ~ ~ air replace minecraft:light
kill @e[type=marker,tag=veronze_light,scores={light_timer=..0}]

execute as @a[scores={glowdew_timer=1..}] run scoreboard players remove @s glowdew_timer 1
execute as @a[scores={glowdew_timer=0}] run function going_underground:glowdew/cooldown

execute as @e[type=snowball,nbt={Item:{components:{"minecraft:custom_model_data":1050203}}}] at @s run function going_underground:flareball/check
execute as @e[type=minecraft:marker, tag=is_veronze_block] at @s unless block ~ ~ ~ minecraft:tuff_slab[type=double] run kill @s