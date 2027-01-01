-- LX_SPLITSCREEN_GAMEPAD_Living_NPC: lee el ORIGINAL de Living NPC instalado
-- (media/lua/shared/LNPCRecoveryEngineV1.lua),
-- le aplica estos parches en memoria y lo ejecuta. Si el original cambia y un parche no
-- encaja, se omite y se avisa en pantalla y en console.txt.
-- Generado por gen_livingnpc_split.py: no editar a mano.
require "LXLN_Core"

return LXLN.LoadPatched("media/lua/shared/LNPCRecoveryEngineV1.lua", {
    {
        id = "su_duenio",
        count = 1,
        find = [=[
pcall(transaction,uid,getSpecificPlayer(0),true,data)]=],
        repl = [=[
pcall(transaction,uid,LXLN.Owner(data.masterName) or LXLN.P(),true,data)]=],
    },
    {
        id = "x_cuadro",
        count = "*",
        find = [=[
Events.OnTick.Add(]=],
        repl = [=[
LXLN.onTick('LNPCRecoveryEngineV1',]=],
    },
})
