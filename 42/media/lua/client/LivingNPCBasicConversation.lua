-- LX_SPLITSCREEN_GAMEPAD_Living_NPC: lee el ORIGINAL de Living NPC instalado
-- (media/lua/client/LivingNPCBasicConversation.lua),
-- le aplica estos parches en memoria y lo ejecuta. Si el original cambia y un parche no
-- encaja, se omite y se avisa en pantalla y en console.txt.
-- Generado por gen_livingnpc_split.py: no editar a mano.
require "LXLN_Core"

return LXLN.LoadPatched("media/lua/client/LivingNPCBasicConversation.lua", {
    {
        id = "x_menu_3",
        count = "*",
        find = [=[
ISContextMenu.get(session.playerNum,getMouseX(),getMouseY())]=],
        repl = [=[
LXLN.menu()]=],
    },
    {
        id = "x_cuadro",
        count = "*",
        find = [=[
Events.OnTick.Add(]=],
        repl = [=[
LXLN.onTick('LivingNPCBasicConversation',]=],
    },
})
