# Comercios: Se ejecuta si hayentidades tipo item dentro del área
execute if entity @e[type=item,x=5,y=69,z=0,distance=..1] run function growland:intercambios/convert

# Que no desaparezcan las monedas
#data merge entity @e[type=item,limit=1,sort=nearest] {Age:-32768}