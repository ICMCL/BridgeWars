# 零宏快速跳过：玩家身上和鼠标都没有任何商店图标时立即返回
execute unless items entity @s player.cursor barrier[custom_data~{zq_shop:1}] unless items entity @s container.* barrier[custom_data~{zq_shop:1}] unless items entity @s weapon.offhand barrier[custom_data~{zq_shop:1}] unless items entity @s player.crafting.* barrier[custom_data~{zq_shop:1}] unless items entity @s armor.* barrier[custom_data~{zq_shop:1}] run return 0
execute unless entity @s[tag=zq_ingame,tag=!zq_carry,gamemode=adventure] run return run function zq:shop/reject_icons
execute if entity @s[team=red] if entity @e[type=chest_minecart,tag=zq_store_red,distance=..5] run return run function zq:shop/scan {team:"red"}
execute if entity @s[team=blue] if entity @e[type=chest_minecart,tag=zq_store_blue,distance=..5] run return run function zq:shop/scan {team:"blue"}
function zq:shop/reject_icons
