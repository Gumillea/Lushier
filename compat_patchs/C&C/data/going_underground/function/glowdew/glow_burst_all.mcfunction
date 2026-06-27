execute if entity @s[tag=glowboom] run return 1
tag @s[type=minecraft:snowball] add glowboom

tag @s add glowdew_owner
execute at @s run effect give @e[distance=..16,tag=!glowdew_owner] minecraft:glowing 8 0 true
tag @s remove glowdew_owner

kill @s[type=minecraft:snowball]

playsound block.froglight.break block @a[distance=..16] ~ ~ ~ 0.5 1.5
playsound block.small_amethyst_bud.place block @a[distance=..16] ~ ~ ~ 0.8 0.6

particle minecraft:crimson_spore ~ ~ ~ 0.5 0.5 0.5 0.1 20

execute if predicate going_underground:is_replaceable run setblock ~ ~ ~ minecraft:light[level=10]
execute if block ~ ~ ~ minecraft:water run setblock ~ ~ ~ minecraft:light[level=10, waterlogged=true]
summon marker ~ ~ ~ {Tags:["veronze_light"]}
execute as @e[type=marker,tag=veronze_light,sort=nearest,limit=1,distance=..1] run scoreboard players set @s light_timer 600

