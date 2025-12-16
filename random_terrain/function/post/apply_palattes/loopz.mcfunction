scoreboard players add @s random_terrain.generation_loop.z 1
#Sand is the template, if you change template change sand
execute if block ~ ~ ~ sand if block ~ ~1 ~ sand run function random_terrain:post/activate_with_random_from_array {path:"storage generation:info main_palatte",func:"random_terrain:post/apply_palattes/setblock"}
execute if block ~ ~ ~ sand unless block ~ ~1 ~ sand run function random_terrain:post/activate_with_random_from_array {path:"storage generation:info surface_palatte",func:"random_terrain:post/apply_palattes/setblock"}
data modify storage generation:info custom_rules_c set from storage generation:info custom_rules
function random_terrain:post/apply_palattes/loop_over_custom_rules
execute if score @s random_terrain.generation_loop.z < !z random_terrain.generation_loop positioned ~ ~ ~1 run function random_terrain:post/apply_palattes/loopz