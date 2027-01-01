-- LX_SPLITSCREEN_GAMEPAD_Living_NPC: lee el ORIGINAL de Living NPC instalado
-- (media/lua/client/LivingNPCConversationPause.lua),
-- le aplica estos parches en memoria y lo ejecuta. Si el original cambia y un parche no
-- encaja, se omite y se avisa en pantalla y en console.txt.
-- Generado por gen_livingnpc_split.py: no editar a mano.
require "LXLN_Core"

return LXLN.LoadPatched("media/lua/client/LivingNPCConversationPause.lua", {
    {
        id = "con_dos_no_se_para_el_juego",
        count = 1,
        find = [=[
if not singleplayer() or not win]=],
        repl = [=[
if not singleplayer() or not LXLN.mayPause() or not win]=],
    },
})
