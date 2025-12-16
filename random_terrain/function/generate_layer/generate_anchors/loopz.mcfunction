scoreboard players add @s random_terrain.generation_loop.z 1
execute store result score !random random_terrain.generation_loop run random value 0..100
execute if score !anchor_chance random_terrain.generation_loop > !random random_terrain.generation_loop unless block ~ ~-1 ~ air run summon armor_stand ~ ~ ~ {Tags:["random_terrain.anchor"]}
execute if score @s random_terrain.generation_loop.z < !z random_terrain.generation_loop positioned ~ ~ ~1 run function random_terrain:generate_layer/generate_anchors/loopz