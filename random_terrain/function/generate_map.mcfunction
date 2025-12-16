$scoreboard players set !y random_terrain.generation_loop $(y)
$scoreboard players set !x random_terrain.generation_loop $(x)
$scoreboard players set !z random_terrain.generation_loop $(z)
##anchor chance
$scoreboard players set !anchor_chance random_terrain.generation_loop $(ac)
scoreboard players reset @s random_terrain.generation_loop.y
function random_terrain:loopy
##How much the distance affects chance
$scoreboard players set !continuos_effect random_terrain.distance_from_anchor $(dfactor)
$data merge storage generation:info {palatte:"$(palatte)"}
summon marker ~ ~ ~ {Tags:["PostOrigin"]}
schedule function random_terrain:post 2s