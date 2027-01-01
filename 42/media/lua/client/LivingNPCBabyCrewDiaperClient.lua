-- LX_SPLITSCREEN_GAMEPAD_Living_NPC: lee el ORIGINAL de Living NPC instalado
-- (media/lua/client/LivingNPCBabyCrewDiaperClient.lua),
-- le aplica estos parches en memoria y lo ejecuta. Si el original cambia y un parche no
-- encaja, se omite y se avisa en pantalla y en console.txt.
-- Generado por gen_livingnpc_split.py: no editar a mano.
require "LXLN_Core"

return LXLN.LoadPatched("media/lua/client/LivingNPCBabyCrewDiaperClient.lua", {
    {
        id = "cada_bebe_con_su_duenio",
        count = 1,
        find = [=[
    local player=getSpecificPlayer(0);if not player then return end
    LivingNPC.BabySupplyFetch.Update(player,now)
    if player:isDead() then return end
]=],
        repl = [=[
    if not LXLN.P() then return end
    LivingNPC.BabySupplyFetch.Update(LXLN.P(),now)
]=],
    },
    {
        id = "cada_bebe_con_su_duenio_2",
        needs = "cada_bebe_con_su_duenio",
        count = 1,
        find = [=[
        local p=baby.position
        if baby.owner==player:getUsername() and baby.status=='born' and p and player:getZ()==p.z and
]=],
        repl = [=[
        local p=baby.position;local player=LXLN.Owner(baby.owner) or LXLN.P()
        if not player:isDead() and baby.owner==player:getUsername() and baby.status=='born' and p and player:getZ()==p.z and
]=],
    },
    {
        id = "x_cuadro",
        count = "*",
        find = [=[
Events.OnTick.Add(]=],
        repl = [=[
LXLN.onTick('LivingNPCBabyCrewDiaperClient',]=],
    },
})
