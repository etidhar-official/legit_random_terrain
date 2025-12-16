$data merge storage generation:packets {func:"$(func)",path:"$(path)"}
$execute store result score !arr_length random_terrain.general_data run data get $(path)
execute store result storage generation:packets arr_length int 1 run scoreboard players remove !arr_length random_terrain.general_data 1
function random_terrain:post/random_from_array/get_random_index with storage generation:packets

##Example:
#  function random_terrain:post/activate_with_random_from_array {path:"storage test:data arr",func:"random_terrain:print"}