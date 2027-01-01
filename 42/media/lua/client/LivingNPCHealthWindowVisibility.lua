-- LX_SPLITSCREEN_GAMEPAD_Living_NPC: lee el ORIGINAL de Living NPC instalado
-- (media/lua/client/LivingNPCHealthWindowVisibility.lua),
-- le aplica estos parches en memoria y lo ejecuta. Si el original cambia y un parche no
-- encaja, se omite y se avisa en pantalla y en console.txt.
-- Generado por gen_livingnpc_split.py: no editar a mano.
require "LXLN_Core"

return LXLN.LoadPatched("media/lua/client/LivingNPCHealthWindowVisibility.lua", {
    {
        id = "quien_cura",
        count = 1,
        find = [=[
job.healer=='player:0']=],
        repl = [=[
LXLN.isPA(job.healer)]=],
    },
    {
        id = "de_cada_uno",
        count = 1,
        find = [=[
if owns(win) then]=],
        repl = [=[
if LXLN.as(win.lxNum or 0,owns,win) then]=],
    },
    {
        id = "x_cuadro",
        count = "*",
        find = [=[
Events.OnTick.Add(]=],
        repl = [=[
LXLN.onTick('LivingNPCHealthWindowVisibility',]=],
    },
})
