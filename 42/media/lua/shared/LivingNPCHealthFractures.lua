-- LX_SPLITSCREEN_GAMEPAD_Living_NPC: lee el ORIGINAL de Living NPC instalado
-- (media/lua/shared/LivingNPCHealthFractures.lua),
-- le aplica estos parches en memoria y lo ejecuta. Si el original cambia y un parche no
-- encaja, se omite y se avisa en pantalla y en console.txt.
-- Generado por gen_livingnpc_split.py: no editar a mano.
require "LXLN_Core"

return LXLN.LoadPatched("media/lua/shared/LivingNPCHealthFractures.lua", {
    {
        id = "ayudan_a_los_suyos",
        count = 1,
        find = [=[
(not server or a.owner==patient.owner)]=],
        repl = [=[
(server and a.owner==patient.owner or not server and a.b.masterName==patient.b.masterName)]=],
    },
    {
        id = "x_cuadro",
        count = "*",
        find = [=[
Events.OnTick.Add(]=],
        repl = [=[
LXLN.onTick('LivingNPCHealthFractures',]=],
    },
})
