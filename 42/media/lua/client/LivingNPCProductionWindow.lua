-- LX_SPLITSCREEN_GAMEPAD_Living_NPC: lee el ORIGINAL de Living NPC instalado
-- (media/lua/client/LivingNPCProductionWindow.lua),
-- le aplica estos parches en memoria y lo ejecuta. Si el original cambia y un parche no
-- encaja, se omite y se avisa en pantalla y en console.txt.
-- Generado por gen_livingnpc_split.py: no editar a mano.
require "LXLN_Core"

return LXLN.LoadPatched("media/lua/client/LivingNPCProductionWindow.lua", {
    {
        id = "x_uno_por_jugador",
        count = 1,
        find = [=[
local C,V=IndependentCrew,LivingNPC.ProductionWorkbench
]=],
        repl = [=[
local C,V=IndependentCrew,LivingNPC.ProductionWorkbench
LXLN.PerPlayer(V,'window')
]=],
    },
    {
        id = "x_ancho",
        count = "*",
        find = [=[
core:getScreenWidth()]=],
        repl = [=[
LXLN.WW()]=],
    },
    {
        id = "x_alto",
        count = "*",
        find = [=[
core:getScreenHeight()]=],
        repl = [=[
LXLN.WH()]=],
    },
    {
        id = "x_abrir",
        count = "*",
        find = [=[
:addToUIManager()]=],
        repl = [=[
:lxlnShow()]=],
    },
})
