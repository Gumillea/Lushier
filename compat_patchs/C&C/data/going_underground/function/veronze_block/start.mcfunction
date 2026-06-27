advancement revoke @s only going_underground:item_used_on_block/veronze_block
fill ~-5 ~-5 ~-5 ~4 ~4 ~4 minecraft:tuff_slab[type=double] replace minecraft:structure_void
execute anchored eyes positioned ^ ^ ^0.1 run function going_underground:veronze_block/raycast

