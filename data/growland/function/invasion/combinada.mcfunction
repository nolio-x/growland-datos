title @a subtitle [{"text":"Invasion combinada","color":"gold","bold":true}]
playsound minecraft:entity.warden.heartbeat hostile @a ~ ~ ~ 1 0.8

summon zombie ~-3 ~1 ~ {PersistenceRequired:1,equipment:{head:{id:"minecraft:iron_helmet",count:1},chest:{id:"minecraft:iron_chestplate",count:1},legs:{id:"minecraft:iron_leggings",count:1},feet:{id:"minecraft:iron_boots",count:1},mainhand:{id:"minecraft:iron_sword",count:1,components:{"minecraft:enchantments":{"minecraft:sharpness":2}}}}}
summon zombie ~-1 ~1 ~ {PersistenceRequired:1,equipment:{head:{id:"minecraft:golden_helmet",count:1,components:{"minecraft:enchantments":{"minecraft:thorns":1}}},chest:{id:"minecraft:golden_chestplate",count:1},mainhand:{id:"minecraft:stone_axe",count:1}}}
summon skeleton ~1 ~1 ~ {PersistenceRequired:1,equipment:{mainhand:{id:"minecraft:bow",count:1,components:{"minecraft:enchantments":{"minecraft:power":2,"minecraft:punch":1}}},head:{id:"minecraft:chainmail_helmet",count:1}}}
summon stray ~3 ~1 ~ {PersistenceRequired:1,equipment:{mainhand:{id:"minecraft:bow",count:1,components:{"minecraft:enchantments":{"minecraft:flame":1,"minecraft:power":2}}},chest:{id:"minecraft:leather_chestplate",count:1}}}
summon spider ~ ~1 ~ {PersistenceRequired:1,Passengers:[{id:"minecraft:zombie",PersistenceRequired:1,equipment:{mainhand:{id:"minecraft:stone_sword",count:1,components:{"minecraft:enchantments":{"minecraft:knockback":1}}},head:{id:"minecraft:golden_helmet",count:1,components:{"minecraft:enchantments":{"minecraft:thorns":1}}}}}]}
