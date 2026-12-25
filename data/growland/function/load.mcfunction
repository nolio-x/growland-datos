# Sonidos y titulos para dar un toque
playsound item.trident.thunder ambient @a ~ ~ ~ 1000 0
title @a title [{"text": "GROW", "color": "#8F00FF", "bold": true},{"text":"LAND", "color": "#FF7B14", "bold": true}]
title @a subtitle [{"text": "Los datos se han cargado", "color": "#2CDCF1"}]
title @a actionbar [{"text": "Atente a las consecuencias", "color": "#279C5C"}]

# Inicializar tablas de puntuaciones por si acaso
scoreboard objectives add temp_papas dummy

scoreboard objectives add temp_plata dummy
scoreboard objectives add temp_oro dummy
scoreboard objectives add total_plata dummy
scoreboard objectives add 36 dummy
scoreboard players set #constante 36 36

# Sistema de invasiones
scoreboard objectives add invasion_wave dummy
scoreboard objectives add invasion_variant dummy
scoreboard objectives add invasion_remaining dummy