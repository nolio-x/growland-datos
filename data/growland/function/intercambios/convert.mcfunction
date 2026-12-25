# Patatas (prueba)
#execute if entity @s[type=item,nbt={Item:{id:"minecraft:potato"}}] run function growland:intercambios/patatas

# DE PLATA A ORO
execute if block 4 68 -2 minecraft:stone_button[powered=true] if entity @e[x=5,y=69,z=0,distance=..1,nbt={Item:{components:{"minecraft:custom_model_data": {strings:["moneda_plata"]}}}}] run function growland:intercambios/plata-oro


# De oro a plata
#execute if block 4 68 -2 minecraft:lever[powered=true] if entity @s[type=item,nbt={Item:{components:{"minecraft:custom_model_data": {strings:["moneda_oro"]}}}}] run playsound minecraft:entity.player.levelup master @a[distance=..10] ~ ~ ~ 123 0
#execute if block 4 68 -2 minecraft:lever[powered=true] if entity @s[type=item,nbt={Item:{components:{"minecraft:custom_model_data": {strings:["moneda_oro"]}}}}] run particle minecraft:totem_of_undying ~ ~1 ~ 0.5 0.5 0.5 0.2 50 force
#execute if block 4 68 -2 minecraft:lever[powered=true] if entity @s[type=item,nbt={Item:{components:{"minecraft:custom_model_data": {strings:["moneda_oro"]}}}}] run summon item ~ ~1 ~ {Item:{count:64,id:"minecraft:iron_nugget",components:{"minecraft:custom_model_data": {strings:["moneda_plata"]},"minecraft:lore":['{"italic":false,"text":"Moneda oficial"}','{"text":"Equivale a 100 monedas de plata","italic":false}'],"minecraft:custom_name":'{"text":"Moneda de plata","bold":true,"color":"gray","italic":false}'}}}
#execute if block 4 68 -2 minecraft:lever[powered=true] if entity @s[type=item,nbt={Item:{components:{"minecraft:custom_model_data": {strings:["moneda_oro"]}}}}] run kill @s