-- LX_SPLITSCREEN_GAMEPAD_Living_NPC: lee el ORIGINAL de Living NPC instalado
-- (media/lua/client/LNPCBaseHub.lua),
-- le aplica estos parches en memoria y lo ejecuta. Si el original cambia y un parche no
-- encaja, se omite y se avisa en pantalla y en console.txt.
-- Generado por gen_livingnpc_split.py: no editar a mano.
require "LXLN_Core"

return LXLN.LoadPatched("media/lua/client/LNPCBaseHub.lua", {
    {
        id = "en_su_mitad",
        count = 1,
        find = [=[
 self:setX(math.max(0,math.min(self.x,core:getScreenWidth()-self.width)))
 self:setY(math.max(0,math.min(self.y,core:getScreenHeight()-self.height)))
]=],
        repl = [=[
 LXLN.keep(self)
]=],
    },
    {
        id = "x_uno_por_jugador",
        count = 1,
        find = [=[
local H=ISPanel:derive('LNPCBaseLifeHub');A.Hub=H
]=],
        repl = [=[
local H=ISPanel:derive('LNPCBaseLifeHub');A.Hub=H
LXLN.PerPlayer(H,'instance')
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
        id = "x_cuadro",
        count = "*",
        find = [=[
Events.OnTick.Add(]=],
        repl = [=[
LXLN.onTick('LNPCBaseHub',]=],
    },
})
