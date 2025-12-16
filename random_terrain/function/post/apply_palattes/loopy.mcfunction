scoreboard players add @s random_terrain.generation_loop.y 1
function random_terrain:post/apply_palattes/loopx
scoreboard players reset @s random_terrain.generation_loop.x
execute if score @s random_terrain.generation_loop.y < !y random_terrain.generation_loop positioned ~ ~1 ~ run function random_terrain:post/apply_palattes/loopy