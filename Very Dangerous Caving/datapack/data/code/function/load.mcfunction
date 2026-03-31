gamerule doMobSpawning false
gamerule mobGriefing false
gamerule doFireTick false
gamerule doImmediateRespawn true
gamerule locatorBar true
gamerule keepInventory true
setworldspawn 0 -46 0
scoreboard objectives add dashlevtimer dummy


team add player
team modify player collisionRule never
team modify player friendlyFire false

tellraw @a { "color": "#00FF00", "text": "Load"}
