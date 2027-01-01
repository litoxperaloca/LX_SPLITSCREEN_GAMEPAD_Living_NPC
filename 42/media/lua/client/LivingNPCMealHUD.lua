-- LX_SPLITSCREEN_GAMEPAD_Living_NPC: lee el ORIGINAL de Living NPC instalado
-- (media/lua/client/LivingNPCMealHUD.lua),
-- le aplica estos parches en memoria y lo ejecuta. Si el original cambia y un parche no
-- encaja, se omite y se avisa en pantalla y en console.txt.
-- Generado por gen_livingnpc_split.py: no editar a mano.
require "LXLN_Core"

return LXLN.LoadPatched("media/lua/client/LivingNPCMealHUD.lua", {
    {
        id = "cancela_quien_la_llamo",
        count = 1,
        find = [=[
function() if M.Scene then M.Scene.Stop('cancel') end end)]=],
        repl = [=[
function() if M.Scene and (not M.Scene.active or M.Scene.active.player==h.player) then M.Scene.Stop('cancel') end end)]=],
    },
    {
        id = "x_uno_por_jugador",
        count = 1,
        find = [=[
local H=ISCollapsableWindow:derive('LivingNPCMealHUD')
]=],
        repl = [=[
local H=ISCollapsableWindow:derive('LivingNPCMealHUD')
LXLN.PerPlayer(H,'instance')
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
