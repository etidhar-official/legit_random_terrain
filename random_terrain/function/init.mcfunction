scoreboard objectives add random_terrain.generation_loop dummy
scoreboard objectives add random_terrain.generation_loop.x dummy
scoreboard objectives add random_terrain.generation_loop.y dummy
scoreboard objectives add random_terrain.generation_loop.z dummy
scoreboard objectives add random_terrain.distance_from_anchor dummy

scoreboard objectives add random_terrain.general_data dummy

##Example pallates
# use same block multiple times for weighted chance
data merge storage generation:palattes {\
stony_palatte: {\
   main: [{block:"stone"},{block:"andesite"},{block:"cobblestone"},{block:"stone"}]\
  ,surface: [{block:"gravel"},{block:"andesite"},{block:"stone_slab[type=bottom]"},{block:"stone"}]\
  }\
}

data merge storage generation:palattes {\
grassy_mountains: {\
   main: [{block:"stone"},{block:"andesite"},{block:"cobblestone"},{block:"stone"}]\
  ,surface: [{block:"grass_block"},{block:"moss_block"},{block:"grass_block"}]\
  }\
}

data merge storage generation:palattes {\
vannila_style: {\
   main: [{block:"stone"},{block:"andesite"},{block:"cobblestone"},{block:"stone"}]\
  ,surface: [{block:"grass_block"},{block:"moss_block"},{block:"grass_block"}]\
  ,custom_rules: [\
        {palatte:[{block:"water"}]\
        ,req:"if block ~ ~ ~ air if score @s random_terrain.generation_loop.y matches ..1",\
        desc:"River creation"}\
       ,{palatte:[{block:"snow_block"},{block:"snow_block"},{block:"snow_block"},{block:"snow[layers=4]"},{block:"snow[layers=5]"},{block:"snow[layers=6]"}]\
       ,req:"unless block ~ ~ ~ air if block ~ ~1 ~ air if score @s random_terrain.generation_loop.y matches 5..",\
       desc:"Snowy mountains"}\
    ]\
  }\
}

data merge storage generation:palattes {\
pink_hadadata merge storage generation:palattes {\
mesa_hadas: {\
   main: [{block:"sand"}]\
   ,surface: [{block:"sand"}]\
  ,custom_rules: [\
        {palatte:[{block:"smooth_quartz"}]\
        ,req:"unless block ~ ~ ~ air if score @s random_terrain.generation_loop.y matches ..3",\
        }\
        ,{palatte:[{block:"terracotta"}]\
        ,req:"unless block ~ ~ ~ air if score @s random_terrain.generation_loop.y matches 4..5",\
        }\
        ,{palatte:[{block:"brown_terracotta"}]\
        ,req:"unless block ~ ~ ~ air if score @s random_terrain.generation_loop.y matches 6",\
        }\
        ,{palatte:[{block:"brown_terracotta"},{block:"smooth_quartz"}]\
        ,req:"unless block ~ ~ ~ air if score @s random_terrain.generation_loop.y matches 7..",\
        }\
    ]\
  }\
}s: {\
   main: [{block:"pink_concrete"},{block:"pink_concrete"},{block:"pink_concrete"},{block:"pink_wool"},{block:"pink_wool"},{block:"pink_terracotta"}]\
   ,surface: [{block:"pink_concrete"},{block:"pink_concrete"},{block:"pink_concrete"},{block:"pink_wool"},{block:"pink_wool"},{block:"pink_terracotta"}]\
  ,custom_rules: [\
        {palatte:[{block:"water"}]\
        ,req:"if block ~ ~ ~ air if score @s random_terrain.generation_loop.y matches ..1",\
        desc:"River creation"}\
       ,{palatte:[{block:"pink_petals[flower_amount=4]"},{block:"pink_petals[flower_amount=3]"},{block:"pink_petals[flower_amount=2]"},{block:"pink_petals[flower_amount=1]"}]\
       ,req:"if block ~ ~ ~ air/ unless block ~ ~-1 ~ air unless block ~ ~-1 ~ water if predicate {condition:\"random_chance\",chance:0.1} if block ~ ~ ~ air if score @s random_terrain.generation_loop.y matches 2..",\
       desc:"Snowy mountains"}\
    ]\
  }\
}



data merge storage generation:palattes {\
israel_hadas: {\
   main: [{block:"sand"}]\
   ,surface: [{block:"sand"}]\
  ,custom_rules: [\
        {palatte:[{block:"cyan_concrete"}]\
        ,req:"unless block ~ ~ ~ air if score @s random_terrain.generation_loop.y matches ..3",\
        }\
        ,{palatte:[{block:"smooth_quartz"}]\
        ,req:"unless block ~ ~ ~ air if score @s random_terrain.generation_loop.y matches 4..5",\
        }\
        ,{palatte:[{block:"light_blue_wool"}]\
        ,req:"unless block ~ ~ ~ air if score @s random_terrain.generation_loop.y matches 6",\
        }\
        ,{palatte:[{block:"light_blue_wool"},{block:"smooth_quartz"},{block:"cyan_concrete"}]\
        ,req:"unless block ~ ~ ~ air if score @s random_terrain.generation_loop.y matches 7..",\
        }\
        ,{palatte:[{block:"water"}]\
        ,req:"if block ~ ~ ~ air if score @s random_terrain.generation_loop.y matches ..1",\
        }\
    ]\
  }\
}
