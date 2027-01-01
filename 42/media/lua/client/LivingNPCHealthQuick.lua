-- LX_SPLITSCREEN_GAMEPAD_Living_NPC: lee el ORIGINAL de Living NPC instalado
-- (media/lua/client/LivingNPCHealthQuick.lua),
-- le aplica estos parches en memoria y lo ejecuta. Si el original cambia y un parche no
-- encaja, se omite y se avisa en pantalla y en console.txt.
-- Generado por gen_livingnpc_split.py: no editar a mano.
require "LXLN_Core"

return LXLN.LoadPatched("media/lua/client/LivingNPCHealthQuick.lua", {
    {
        id = "los_suyos",
        count = 1,
        find = [=[
if a.b and L.Near(player,a) then]=],
        repl = [=[
if a.b and IndependentCrew.IsOwnedBy(a.b,player.z) and L.Near(player,a) then]=],
    },
    {
        id = "menu_de_cualquiera",
        count = 1,
        find = [=[
if test or index~=0 or isServer()]=],
        repl = [=[
if test or isServer()]=],
    },
    {
        id = "x_uno_por_jugador",
        count = 1,
        find = [=[
local Q=ISCollapsableWindow:derive('LNPCMedicalQuick')
]=],
        repl = [=[
local Q=ISCollapsableWindow:derive('LNPCMedicalQuick')
LXLN.PerPlayer(Q,'instance')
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
        id = "x_curador",
        count = "*",
        find = [=[
'player:0']=],
        repl = [=[
LXLN.PA()]=],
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
