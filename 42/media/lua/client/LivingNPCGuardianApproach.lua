-- LX_SPLITSCREEN_GAMEPAD_Living_NPC: lee el ORIGINAL de Living NPC instalado
-- (media/lua/client/LivingNPCGuardianApproach.lua),
-- le aplica estos parches en memoria y lo ejecuta. Si el original cambia y un parche no
-- encaja, se omite y se avisa en pantalla y en console.txt.
-- Generado por gen_livingnpc_split.py: no editar a mano.
require "LXLN_Core"

return LXLN.LoadPatched("media/lua/client/LivingNPCGuardianApproach.lua", {
    {
        id = "cada_bebe_con_su_duenio",
        count = 1,
        find = [=[
    local player=getSpecificPlayer(0);if not player then return end
    for id,j in pairs(jobs) do
        local baby=B.Babies()[id]
]=],
        repl = [=[
    if not LXLN.P() then return end
    for id,j in pairs(jobs) do
        local baby=B.Babies()[id];local player=baby and LXLN.Owner(baby.owner) or LXLN.P()
]=],
    },
    {
        id = "cada_bebe_con_su_duenio_2",
        needs = "cada_bebe_con_su_duenio",
        count = 1,
        find = [=[
    for id,baby in pairs(B.Babies()) do
        local p=baby.position
]=],
        repl = [=[
    for id,baby in pairs(B.Babies()) do
        local p=baby.position;local player=LXLN.Owner(baby.owner) or LXLN.P()
]=],
    },
    {
        id = "x_cuadro",
        count = "*",
        find = [=[
Events.OnTick.Add(]=],
        repl = [=[
LXLN.onTick('LivingNPCGuardianApproach',]=],
    },
})
