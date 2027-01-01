-- LX_SPLITSCREEN_GAMEPAD_Living_NPC: lee el ORIGINAL de Living NPC instalado
-- (media/lua/client/LivingNPCBabySupplyFetch.lua),
-- le aplica estos parches en memoria y lo ejecuta. Si el original cambia y un parche no
-- encaja, se omite y se avisa en pantalla y en console.txt.
-- Generado por gen_livingnpc_split.py: no editar a mano.
require "LXLN_Core"

return LXLN.LoadPatched("media/lua/client/LivingNPCBabySupplyFetch.lua", {
    {
        id = "cada_bebe_con_su_duenio",
        count = 1,
        find = [=[
        local baby=LivingNPC.Birth.Babies()[job.baby.id];local pos=baby and baby.position
]=],
        repl = [=[
        local baby=LivingNPC.Birth.Babies()[job.baby.id];local pos=baby and baby.position
        local player=LXLN.Owner(job.baby.owner) or player
]=],
    },
})
