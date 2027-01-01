-- LX_SPLITSCREEN_GAMEPAD_Living_NPC: lee el ORIGINAL de Living NPC instalado
-- (media/lua/client/LivingNPCChildConversationUI.lua),
-- le aplica estos parches en memoria y lo ejecuta. Si el original cambia y un parche no
-- encaja, se omite y se avisa en pantalla y en console.txt.
-- Generado por gen_livingnpc_split.py: no editar a mano.
require "LXLN_Core"

return LXLN.LoadPatched("media/lua/client/LivingNPCChildConversationUI.lua", {
    {
        id = "una_por_jugador",
        group = "una_por_jugador",
        count = 1,
        find = [=[
local active,sequence=nil,0
]=],
        repl = [=[
local LX=LXLN.PerPlayer({},'active');local sequence=0
]=],
    },
    {
        id = "una_por_jugador_2",
        group = "una_por_jugador",
        count = 1,
        find = [=[
if active==self then active=nil end]=],
        repl = [=[
if LX.active==self then LX.active=nil end]=],
    },
    {
        id = "una_por_jugador_3",
        group = "una_por_jugador",
        count = 1,
        find = [=[
    if active then active:close() end
]=],
        repl = [=[
    if LX.active then LX.active:close() end
]=],
    },
    {
        id = "una_por_jugador_4",
        group = "una_por_jugador",
        count = 1,
        find = [=[
active=win
]=],
        repl = [=[
LX.active=win
]=],
    },
    {
        id = "una_por_jugador_5",
        group = "una_por_jugador",
        count = 1,
        find = [=[
=='Player2Result' and active then active:receiveAI]=],
        repl = [=[
=='Player2Result' and LX.active then LX.active:receiveAI]=],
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
})
