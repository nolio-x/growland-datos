title @a subtitle [{"text":"Esqueletos especiales","color":"aqua","bold":true}]
playsound minecraft:entity.skeleton.ambient hostile @a ~ ~ ~ 2 0.7

summon skeleton ~-4 ~1 ~ {PersistenceRequired:1,equipment:{mainhand:{id:"minecraft:bow",count:1,components:{"minecraft:enchantments":{"minecraft:power":3,"minecraft:punch":1}}}}}
summon skeleton ~-2 ~1 ~ {PersistenceRequired:1,equipment:{mainhand:{id:"minecraft:bow",count:1,components:{"minecraft:enchantments":{"minecraft:flame":1,"minecraft:power":2}}},head:{id:"minecraft:chainmail_helmet",count:1,components:{"minecraft:enchantments":{"minecraft:fire_protection":2}}}}}
summon stray ~ ~1 ~ {PersistenceRequired:1,equipment:{mainhand:{id:"minecraft:bow",count:1,components:{"minecraft:enchantments":{"minecraft:power":2,"minecraft:punch":1}}},chest:{id:"minecraft:chainmail_chestplate",count:1},legs:{id:"minecraft:chainmail_leggings",count:1},feet:{id:"minecraft:chainmail_boots",count:1}}}
summon stray ~2 ~1 ~ {PersistenceRequired:1,equipment:{mainhand:{id:"minecraft:bow",count:1,components:{"minecraft:enchantments":{"minecraft:power":2}}},head:{id:"minecraft:iron_helmet",count:1,components:{"minecraft:enchantments":{"minecraft:projectile_protection":2}}}}}
summon skeleton ~4 ~1 ~ {PersistenceRequired:1,equipment:{mainhand:{id:"minecraft:bow",count:1,components:{"minecraft:enchantments":{"minecraft:infinity":1,"minecraft:power":3}}},chest:{id:"minecraft:leather_chestplate",count:1,components:{"minecraft:enchantments":{"minecraft:projectile_protection":2}}}}}
