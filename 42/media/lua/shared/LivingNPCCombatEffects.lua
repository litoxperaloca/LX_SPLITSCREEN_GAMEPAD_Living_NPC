-- LX_SPLITSCREEN_GAMEPAD_Living_NPC: lee el ORIGINAL de Living NPC instalado
-- (media/lua/shared/LivingNPCCombatEffects.lua),
-- le aplica estos parches en memoria y lo ejecuta. Si el original cambia y un parche no
-- encaja, se omite y se avisa en pantalla y en console.txt.
-- Generado por gen_livingnpc_split.py: no editar a mano.
require "LXLN_Core"

return LXLN.LoadPatched("media/lua/shared/LivingNPCCombatEffects.lua", {
    {
        id = "su_duenio",
        count = 1,
        find = [=[
local player=getSpecificPlayer and getSpecificPlayer(0)
 if not player or not C.IsOwnedBy]=],
        repl = [=[
local player=LXLN.Owner(b.masterName)
 if not player or not C.IsOwnedBy]=],
    },
})
