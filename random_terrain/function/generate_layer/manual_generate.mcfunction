gamerule maxCommandChainLength 20000000
gamerule maxCommandForkCount 20000000
$scoreboard players set !x random_terrain.generation_loop $(x)
$scoreboard players set !z random_terrain.generation_loop $(z)
$scoreboard players set !anchor_chance random_terrain.generation_loop $(ac)
scoreboard players reset @s random_terrain.generation_loop.x
scoreboard players reset @s random_terrain.generation_loop.z
function random_terrain:generate_layer/generate_anchors/loopx
execute as @e[tag=random_terrain.anchor] at @s run function random_terrain:generate_layer/as_anchors
kill @e[tag=random_terrain.anchor]