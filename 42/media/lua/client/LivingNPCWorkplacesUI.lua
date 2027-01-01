-- LX_SPLITSCREEN_GAMEPAD_Living_NPC: lee el ORIGINAL de Living NPC instalado
-- (media/lua/client/LivingNPCWorkplacesUI.lua),
-- le aplica estos parches en memoria y lo ejecuta. Si el original cambia y un parche no
-- encaja, se omite y se avisa en pantalla y en console.txt.
-- Generado por gen_livingnpc_split.py: no editar a mano.
require "LXLN_Core"

return LXLN.LoadPatched("media/lua/client/LivingNPCWorkplacesUI.lua", {
    {
        id = "x_uno_por_jugador",
        count = 1,
        find = [=[
local A=LivingNPC.Workplaces
]=],
        repl = [=[
local A=LivingNPC.Workplaces
LXLN.PerPlayer(A,'instance')
]=],
    },
    {
        id = "x_ancho_2",
        count = "*",
        find = [=[
getCore():getScreenWidth()]=],
        repl = [=[
LXLN.WW()]=],
    },
    {
        id = "x_alto_2",
        count = "*",
        find = [=[
getCore():getScreenHeight()]=],
        repl = [=[
LXLN.WH()]=],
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
        id = "x_abrir",
        count = "*",
        find = [=[
:addToUIManager()]=],
        repl = [=[
:lxlnShow()]=],
    },
    {
        id = "x_menu_de_quien_0",
        count = "*",
        find = [=[
Events.OnFillWorldObjectContextMenu.Add(]=],
        repl = [=[
LXLN.onMenu('OnFillWorldObjectContextMenu',]=],
    },
})
