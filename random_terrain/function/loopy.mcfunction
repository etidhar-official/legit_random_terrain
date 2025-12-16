scoreboard players add @s random_terrain.generation_loop.y 1
function random_terrain:generate_layer/generate
execute if score @s random_terrain.generation_loop.y < !y random_terrain.generation_loop positioned ~ ~1 ~ run function random_terrain:loopy