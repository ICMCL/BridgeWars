# 零宏 10 秒倒计时提醒
scoreboard players operation #sec10 zq_var = #sec zq_var
scoreboard players add #sec10 zq_var 10
execute if score #o_bridge zq_var matches 1 if score #t_gap zq_var matches 1.. if score #sec10 zq_var = #t_gap zq_var run tellraw @a [{text:"⚠ 10 秒后：",color:"gold"},{text:"间断桥出现",color:"yellow"}]
execute if score #o_bridge zq_var matches 1 if score #t_full zq_var matches 1.. if score #sec10 zq_var = #t_full zq_var run tellraw @a [{text:"⚠ 10 秒后：",color:"gold"},{text:"桥补全",color:"yellow"}]
execute if score #o_bridge zq_var matches 1 if score #t_bed zq_var matches 1.. if score #sec10 zq_var = #t_bed zq_var run tellraw @a [{text:"⚠ 10 秒后：",color:"gold"},{text:"桥变基岩",color:"yellow"}]
execute if score #o_pull zq_var matches 1 if score #sec10 zq_var = #t_ps zq_var run tellraw @a [{text:"⚠ 10 秒后：",color:"gold"},{text:"两岛开始靠近",color:"yellow"}]
execute if score #o_poison zq_var matches 1 if score #sec10 zq_var = #t_xs zq_var run tellraw @a [{text:"⚠ 10 秒后：",color:"gold"},{text:"毒墙开始收拢",color:"yellow"}]
execute if score #o_sudden zq_var matches 1 if score #sec10 zq_var = #t_sd zq_var run tellraw @a [{text:"⚠ 10 秒后：",color:"gold"},{text:"死斗（不再复活）",color:"yellow"}]
