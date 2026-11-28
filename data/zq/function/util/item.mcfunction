execute if items entity @s contents *[custom_data~{zq_shop:1}] run scoreboard players set #stock_red zq_var 1
execute if items entity @s contents *[custom_data~{zq_shop:1}] run scoreboard players set #stock_blue zq_var 1
execute if items entity @s contents *[custom_data~{zq_shop:1}] run return run kill @s
execute on origin if entity @s[gamemode=creative] run return 0
execute store result score @s zq_tmp run data get entity @s Age
execute if score @s zq_tmp matches 40.. run return run kill @s
data modify entity @s PickupDelay set value 0s
tag @s add zq_it
execute on origin run tp @e[type=item,tag=zq_it,limit=1] @s
tag @s remove zq_it
