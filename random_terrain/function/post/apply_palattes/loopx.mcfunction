scoreboard players add @s random_terrain.generation_loop.x 1
function random_terrain:post/apply_palattes/loopz
scoreboard players reset @s random_terrain.generation_loop.z
execute if score @s random_terrain.generation_loop.x < !x random_terrain.generation_loop positioned ~1 ~ ~ run function random_terrain:post/apply_palattes/loopx