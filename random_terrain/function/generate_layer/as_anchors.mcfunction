scoreboard players operation @s random_terrain.distance_from_anchor += !continuos_effect random_terrain.distance_from_anchor
scoreboard players set !chance random_terrain.distance_from_anchor 1000
scoreboard players operation !chance random_terrain.distance_from_anchor /= @s random_terrain.distance_from_anchor 
execute store result score !random random_terrain.generation_loop run random value 0..100
execute unless score !chance random_terrain.distance_from_anchor >= !random random_terrain.generation_loop run return 1
setblock ~ ~ ~ sand
execute positioned ~ ~ ~1 run function random_terrain:generate_layer/as_anchors
scoreboard players operation @s random_terrain.distance_from_anchor -= !continuos_effect random_terrain.distance_from_anchor
execute positioned ~1 ~ ~ run function random_terrain:generate_layer/as_anchors
scoreboard players operation @s random_terrain.distance_from_anchor -= !continuos_effect random_terrain.distance_from_anchor
execute positioned ~ ~ ~-1 run function random_terrain:generate_layer/as_anchors
scoreboard players operation @s random_terrain.distance_from_anchor -= !continuos_effect random_terrain.distance_from_anchor
execute positioned ~-1 ~ ~ run function random_terrain:generate_layer/as_anchors
scoreboard players operation @s random_terrain.distance_from_anchor -= !continuos_effect random_terrain.distance_from_anchor