-- LX_SPLITSCREEN_GAMEPAD_Living_NPC: lee el ORIGINAL de Living NPC instalado
-- (media/lua/client/LivingNPCBabyInteraction.lua),
-- le aplica estos parches en memoria y lo ejecuta. Si el original cambia y un parche no
-- encaja, se omite y se avisa en pantalla y en console.txt.
-- Generado por gen_livingnpc_split.py: no editar a mano.
require "LXLN_Core"

return LXLN.LoadPatched("media/lua/client/LivingNPCBabyInteraction.lua", {
    {
        id = "accion_de_quien_la_pide",
        count = 1,
        find = [=[
ISBaseTimedAction.new(Action,player);action.maxTime=]=],
        repl = [=[
LXLN.action(ISBaseTimedAction.new(Action,player));action.maxTime=]=],
    },
    {
        id = "x_quien",
        count = "*",
        find = [=[
getSpecificPlayer(0)]=],
        repl = [=[
LXLN.P()]=],
    },
    {
        id = "x_menu_de_quien_0",
        count = "*",
        find = [=[
Events.OnFillWorldObjectContextMenu.Add(]=],
        repl = [=[
LXLN.onMenu('OnFillWorldObjectContextMenu',]=],
    },
    {
        id = "x_menu_de_quien_2",
        count = "*",
        find = [=[
Events.OnFillInventoryObjectContextMenu.Add(]=],
        repl = [=[
LXLN.onMenu('OnFillInventoryObjectContextMenu',]=],
    },
})
