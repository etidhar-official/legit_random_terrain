execute in random_terrain:generative_plain run forceload remove all
function random_terrain:use_world/select_origin
execute store result storage generation:info tx int 1 run scoreboard players add !x random_terrain.general_data 16
execute store result storage generation:info tz int 1 run scoreboard players add !z random_terrain.general_data 16
function random_terrain:use_world/prepare_chunks with storage generation:info
function random_terrain:use_world/clone_chunk with storage generation:info
