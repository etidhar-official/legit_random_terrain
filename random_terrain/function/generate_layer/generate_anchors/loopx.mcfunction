scoreboard players add @s random_terrain.generation_loop.x 1
function random_terrain:generate_layer/generate_anchors/loopz
scoreboard players reset @s random_terrain.generation_loop.z
execute if score @s random_terrain.generation_loop.x < !x random_terrain.generation_loop positioned ~1 ~ ~ run function random_terrain:generate_layer/generate_anchors/loopx