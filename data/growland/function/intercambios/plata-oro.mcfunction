# Guarda el Item.count de cada entidad item de moneda de plata en la tabla temp_plata
execute as @e[x=5,y=69,z=0,distance=..1,nbt={Item:{components:{"minecraft:custom_model_data": {strings:["moneda_plata"]}}}}] store result score @s temp_plata run data get entity @s Item.count

# Cada entidad de moneda de plata suma su valor en temp_plata a la entidad banco en la tabla total_plata
scoreboard players operation #banco total_plata += @e[x=5,y=69,z=0,distance=..1,nbt={Item:{components:{"minecraft:custom_model_data": {strings:["moneda_plata"]}}}}] temp_plata

# Efectos especiales
execute as @e[limit=1,x=5,y=69,z=0,distance=..1,nbt={Item:{components:{"minecraft:custom_model_data": {strings:["moneda_plata"]}}}}] at @s if score #banco total_plata matches 100.. run playsound minecraft:entity.player.levelup master @a[distance=..10] ~ ~ ~ 123 0
execute as @e[x=5,y=69,z=0,distance=..1,nbt={Item:{components:{"minecraft:custom_model_data": {strings:["moneda_plata"]}}}}] at @s if score #banco total_plata matches 100.. run particle minecraft:totem_of_undying ~ ~1 ~ 0.5 0.5 0.5 0.2 50 force

# Te doy 1 moneda si hay 100 de plata
execute as @e[limit=1,x=5,y=69,z=0,distance=..1,nbt={Item:{components:{"minecraft:custom_model_data": {strings:["moneda_plata"]}}}}] at @s if score #banco total_plata matches 100.. run summon item ~ ~1 ~ {Item:{count:1,id:"minecraft:gold_nugget",components:{"minecraft:custom_model_data": {strings:["moneda_oro"]},"minecraft:lore":['{"italic":false,"text":"Moneda oficial"}','{"text":"Equivale a 100 monedas de plata","italic":false}'],"minecraft:custom_name":'{"text":"Moneda de oro","bold":true,"color":"gold","italic":false}'}}}

# Eliminar del suelo 100 monedas
execute if score #banco total_plata matches 100 as @e[x=5,y=69,z=0,distance=..1,nbt={Item:{components:{"minecraft:custom_model_data": {strings:["moneda_plata"]}}}}] run kill @s

# Dejar el resto

execute if score #banco total_plata matches 101.. as @e[limit=1,x=5,y=69,z=0,distance=..1,nbt={Item:{count:64,components:{"minecraft:custom_model_data": {strings:["moneda_plata"]}}}}] run kill @s

execute if score #banco total_plata matches 101.. as @e[x=5,y=69,z=0,distance=..1,type=minecraft:item,nbt={Item:{components:{"minecraft:custom_model_data": {strings:["moneda_plata"]}}}}] store result score @s temp_plata run data get entity @s Item.count

execute if score #banco total_plata matches 101.. as @e[limit=1,scores={temp_plata=36},x=5,y=69,z=0,distance=..1,type=minecraft:item,nbt={Item:{components:{"minecraft:custom_model_data": {strings:["moneda_plata"]}}}}] run kill @s

execute if score #banco total_plata matches 101.. as @e[limit=1,scores={temp_plata=37..},x=5,y=69,z=0,distance=..1,type=minecraft:item,nbt={Item:{components:{"minecraft:custom_model_data": {strings:["moneda_plata"]}}}}] store result entity @s Item.count int 1 run scoreboard players operation @s temp_plata -= #constante 36

# Resetear total
scoreboard players set #banco total_plata 0

# Desactivar canjeo
#setblock 4 68 -2 minecraft:stone_button[face=wall,facing=north,powered=false]