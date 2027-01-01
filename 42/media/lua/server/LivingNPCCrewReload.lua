-- LX_SPLITSCREEN_GAMEPAD_Living_NPC: lee el ORIGINAL de Living NPC instalado
-- (media/lua/server/LivingNPCCrewReload.lua),
-- le aplica estos parches en memoria y lo ejecuta. Si el original cambia y un parche no
-- encaja, se omite y se avisa en pantalla y en console.txt.
-- Generado por gen_livingnpc_split.py: no editar a mano.
require "LXLN_Core"

return LXLN.LoadPatched("media/lua/server/LivingNPCCrewReload.lua", {
    {
        id = "su_duenio",
        count = 1,
        find = [=[
local p=getSpecificPlayer(0);if p and not p:isDead() and p:getUsername()==b.masterName]=],
        repl = [=[
local p=LXLN.Owner(b.masterName);if p and not p:isDead() and p:getUsername()==b.masterName]=],
    },
    {
        id = "x_zombis",
        count = "*",
        find = [=[
Events.OnZombieUpdate.Add(]=],
        repl = [=[
LXLN.onZombie('LivingNPCCrewReload',]=],
    },
    {
        id = "x_cuadro",
        count = "*",
        find = [=[
Events.OnTick.Add(]=],
        repl = [=[
LXLN.onTick('LivingNPCCrewReload',]=],
    },
})
