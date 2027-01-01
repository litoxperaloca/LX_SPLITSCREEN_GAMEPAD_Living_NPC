-- LX_SPLITSCREEN_GAMEPAD_Living_NPC: lee el ORIGINAL de Living NPC instalado
-- (media/lua/client/LivingNPCBabyFeeding.lua),
-- le aplica estos parches en memoria y lo ejecuta. Si el original cambia y un parche no
-- encaja, se omite y se avisa en pantalla y en console.txt.
-- Generado por gen_livingnpc_split.py: no editar a mano.
require "LXLN_Core"

return LXLN.LoadPatched("media/lua/client/LivingNPCBabyFeeding.lua", {
    {
        id = "accion_de_quien_la_pide",
        count = 2,
        find = [=[
Feed:new(player)]=],
        repl = [=[
LXLN.action(Feed:new(player))]=],
    },
})
