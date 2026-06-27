execute align xyz positioned ~0.5 ~0.5 ~0.5 run kill @e[type=minecraft:marker, tag=is_veronze_block, distance=..0.01]
execute align xyz positioned ~0.5 ~0.5 ~0.5 run summon minecraft:marker ~ ~ ~ {Tags:["is_veronze_block"]}

return 1