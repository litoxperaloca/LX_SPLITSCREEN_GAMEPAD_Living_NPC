-- LX_SPLITSCREEN_GAMEPAD_Living_NPC: lee el ORIGINAL de Living NPC instalado
-- (media/lua/client/LivingNPCTravelUI.lua),
-- le aplica estos parches en memoria y lo ejecuta. Si el original cambia y un parche no
-- encaja, se omite y se avisa en pantalla y en console.txt.
-- Generado por gen_livingnpc_split.py: no editar a mano.
require "LXLN_Core"

return LXLN.LoadPatched("media/lua/client/LivingNPCTravelUI.lua", {
    {
        id = "cerrar_del_todo",
        count = 1,
        find = [=[
ISCollapsableWindow.close(self);T.window=nil]=],
        repl = [=[
ISCollapsableWindow.close(self);self:removeFromUIManager();T.window=nil]=],
    },
    {
        id = "x_uno_por_jugador",
        count = 1,
        find = [=[
local T=LivingNPC.Travel
]=],
        repl = [=[
local T=LivingNPC.Travel
LXLN.PerPlayer(T,'window')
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
        id = "x_abrir",
        count = "*",
        find = [=[
:addToUIManager()]=],
        repl = [=[
:lxlnShow()]=],
    },
})
