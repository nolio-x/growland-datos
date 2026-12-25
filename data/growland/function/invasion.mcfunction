scoreboard players add #growland invasion_wave 1
execute store result score #growland invasion_variant run random value 1..3 growland:invasion
title @a actionbar [{"text":"Oleada ","color":"gold","bold":true},{"score":{"name":"#growland","objective":"invasion_wave"}},{"text":" - Invasion iniciada","color":"red"}]

execute if score #growland invasion_variant matches 1 run function growland:invasion/zombis_blindados
execute if score #growland invasion_variant matches 2 run function growland:invasion/esqueletos_especiales
execute if score #growland invasion_variant matches 3 run function growland:invasion/combinada
