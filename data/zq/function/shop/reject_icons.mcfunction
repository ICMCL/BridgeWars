clear @s *[custom_data~{zq_shop:1}]
scoreboard players set #stock_red zq_var 1
scoreboard players set #stock_blue zq_var 1
tellraw @s {text:"只能在自家商店旁购买，且必须正在参战、未扛旗。商品图标已回收，未扣款。",color:"red"}
