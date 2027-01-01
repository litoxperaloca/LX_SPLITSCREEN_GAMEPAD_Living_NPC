-- LX_SPLITSCREEN_GAMEPAD_Living_NPC: lee el ORIGINAL de Living NPC instalado
-- (media/lua/client/LivingNPCHealthProfile.lua),
-- le aplica estos parches en memoria y lo ejecuta. Si el original cambia y un parche no
-- encaja, se omite y se avisa en pantalla y en console.txt.
-- Generado por gen_livingnpc_split.py: no editar a mano.
require "LXLN_Core"

return LXLN.LoadPatched("media/lua/client/LivingNPCHealthProfile.lua", {
    {
        id = "x_quien",
        count = "*",
        find = [=[
getSpecificPlayer(0)]=],
        repl = [=[
LXLN.P()]=],
    },
    {
        id = "x_menu_4",
        count = "*",
        find = [=[
ISContextMenu.get(0,]=],
        repl = [=[
LXLN.menu(]=],
    },
    {
        id = "x_curador",
        count = "*",
        find = [=[
'player:0']=],
        repl = [=[
LXLN.PA()]=],
    },
})
