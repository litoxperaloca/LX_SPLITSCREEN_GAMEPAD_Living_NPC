-- LX_SPLITSCREEN_GAMEPAD_Living_NPC: lee el ORIGINAL de Living NPC instalado
-- (media/lua/client/LivingNPCRadialMenu.lua),
-- le aplica estos parches en memoria y lo ejecuta. Si el original cambia y un parche no
-- encaja, se omite y se avisa en pantalla y en console.txt.
-- Generado por gen_livingnpc_split.py: no editar a mano.
require "LXLN_Core"

return LXLN.LoadPatched("media/lua/client/LivingNPCRadialMenu.lua", {
    {
        id = "a_quien_mira",
        count = 1,
        find = [=[
 if not p or p:getPlayerNum()~=0 or (JoypadState and JoypadState.players[1]) then return end
 local handled]=],
        repl = [=[
 if p and LXLN.hasPad(p:getPlayerNum()) then return LXLN.facing(p) end
 if not p or p:getPlayerNum()~=0 then return end
 local handled]=],
    },
    {
        id = "para_todos",
        needs = "a_quien_mira",
        count = 1,
        find = [=[
 if playerNum~=0 or (JoypadState and JoypadState.players[1]) then return end
 local player=getSpecificPlayer(playerNum);local b=]=],
        repl = [=[
 local player=getSpecificPlayer(playerNum);local b=]=],
    },
    {
        id = "para_todos_donde",
        needs = "para_todos",
        count = 1,
        find = [=[
 local held=R.input.released and]=],
        repl = [=[
 local pad=LXLN.hasPad(playerNum);if pad then session.x,session.y=LXLN.spot(playerNum,zombie) end
 local held=not pad and R.input.released and]=],
    },
    {
        id = "x_uno_por_jugador",
        count = 1,
        find = [=[
local R={};LivingNPC.RadialMenu=R
]=],
        repl = [=[
local R={};LivingNPC.RadialMenu=R
LXLN.PerPlayer(R,'window')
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
        id = "x_quien",
        count = "*",
        find = [=[
getSpecificPlayer(0)]=],
        repl = [=[
LXLN.P()]=],
    },
    {
        id = "x_menu_2",
        count = "*",
        find = [=[
ISContextMenu.get(player:getPlayerNum(),getMouseX(),getMouseY())]=],
        repl = [=[
LXLN.menu()]=],
    },
    {
        id = "x_lugar_x",
        count = "*",
        find = [=[
isoToScreenX(0,]=],
        repl = [=[
LXLN.sx(]=],
    },
    {
        id = "x_lugar_y",
        count = "*",
        find = [=[
isoToScreenY(0,]=],
        repl = [=[
LXLN.sy(]=],
    },
    {
        id = "x_zoom",
        count = "*",
        find = [=[
getCore():getZoom(0)]=],
        repl = [=[
LXLN.zoom()]=],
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
        id = "x_cuadro",
        count = "*",
        find = [=[
Events.OnTick.Add(]=],
        repl = [=[
LXLN.onTick('LivingNPCRadialMenu',]=],
    },
})
