-- LX_SPLITSCREEN_GAMEPAD_Living_NPC: lee el ORIGINAL de Living NPC instalado
-- (media/lua/client/LivingNPCWaterSharing.lua),
-- le aplica estos parches en memoria y lo ejecuta. Si el original cambia y un parche no
-- encaja, se omite y se avisa en pantalla y en console.txt.
-- Generado por gen_livingnpc_split.py: no editar a mano.
require "LXLN_Core"

return LXLN.LoadPatched("media/lua/client/LivingNPCWaterSharing.lua", {
    {
        id = "su_duenio_reserva",
        count = 1,
        find = [=[
WaterScene.Reserve(getSpecificPlayer(0),plan)]=],
        repl = [=[
WaterScene.Reserve(LXLN.Owner(plan.owner) or LXLN.P(),plan)]=],
    },
    {
        id = "su_duenio_entrega",
        count = 1,
        find = [=[
        local player=getSpecificPlayer(0)
        local ok
]=],
        repl = [=[
        local player=LXLN.Owner(plan.owner) or LXLN.P()
        local ok
]=],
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
        id = "x_cuadro",
        count = "*",
        find = [=[
Events.OnTick.Add(]=],
        repl = [=[
LXLN.onTick('LivingNPCWaterSharing',]=],
    },
})
