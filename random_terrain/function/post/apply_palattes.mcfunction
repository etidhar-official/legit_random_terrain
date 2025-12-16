## This will use:
# generation:info main_palatte -> all blocks that have a block above them
# generation:info surface_palatte -> all blocks dont have a block above them
gamerule maxCommandChainLength 20000000
gamerule maxCommandForkCount 20000000
scoreboard players reset @s random_terrain.generation_loop.x
scoreboard players reset @s random_terrain.generation_loop.y
scoreboard players reset @s random_terrain.generation_loop.z
$data modify storage generation:info main_palatte set from storage generation:palattes $(palatte).main
$data modify storage generation:info surface_palatte set from storage generation:palattes $(palatte).surface
data remove storage generation:info custom_rules
$data modify storage generation:info custom_rules set from storage generation:palattes $(palatte).custom_rules

function random_terrain:post/apply_palattes/loopy