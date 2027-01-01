-- LX_SPLITSCREEN_GAMEPAD_Living_NPC: lee el ORIGINAL de Living NPC instalado
-- (media/lua/client/LivingNPCConsumeVisualClient.lua),
-- le aplica estos parches en memoria y lo ejecuta. Si el original cambia y un parche no
-- encaja, se omite y se avisa en pantalla y en console.txt.
-- Generado por gen_livingnpc_split.py: no editar a mano.
require "LXLN_Core"

return LXLN.LoadPatched("media/lua/client/LivingNPCConsumeVisualClient.lua", {
    {
        id = "x_zombis",
        count = "*",
        find = [=[
Events.OnZombieUpdate.Add(]=],
        repl = [=[
LXLN.onZombie('LivingNPCConsumeVisualClient',]=],
    },
    {
        id = "x_cuadro",
        count = "*",
        find = [=[
Events.OnTick.Add(]=],
        repl = [=[
LXLN.onTick('LivingNPCConsumeVisualClient',]=],
    },
})
