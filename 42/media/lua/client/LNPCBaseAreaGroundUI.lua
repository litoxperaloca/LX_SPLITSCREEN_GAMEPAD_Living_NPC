-- LX_SPLITSCREEN_GAMEPAD_Living_NPC: lee el ORIGINAL de Living NPC instalado
-- (media/lua/client/LNPCBaseAreaGroundUI.lua),
-- le aplica estos parches en memoria y lo ejecuta. Si el original cambia y un parche no
-- encaja, se omite y se avisa en pantalla y en console.txt.
-- Generado por gen_livingnpc_split.py: no editar a mano.
require "LXLN_Core"

return LXLN.LoadPatched("media/lua/client/LNPCBaseAreaGroundUI.lua", {
    {
        id = "x_uno_por_jugador",
        count = 1,
        find = [=[
local G={kinds={kitchen=true,storage=true,living=true,workshop=true,ranch=true,medical=true},MAX_SIDE=16,RANGE=24}
]=],
        repl = [=[
local G={kinds={kitchen=true,storage=true,living=true,workshop=true,ranch=true,medical=true},MAX_SIDE=16,RANGE=24}
LXLN.PerPlayer(G,'selector')
]=],
    },
    {
        id = "x_ancho_2",
        count = "*",
        find = [=[
getCore():getScreenWidth()]=],
        repl = [=[
LXLN.SW()]=],
    },
    {
        id = "x_alto_2",
        count = "*",
        find = [=[
getCore():getScreenHeight()]=],
        repl = [=[
LXLN.SH()]=],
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
