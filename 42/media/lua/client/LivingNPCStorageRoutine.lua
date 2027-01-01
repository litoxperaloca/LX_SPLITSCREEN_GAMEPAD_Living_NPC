-- LX_SPLITSCREEN_GAMEPAD_Living_NPC: lee el ORIGINAL de Living NPC instalado
-- (media/lua/client/LivingNPCStorageRoutine.lua),
-- le aplica estos parches en memoria y lo ejecuta. Si el original cambia y un parche no
-- encaja, se omite y se avisa en pantalla y en console.txt.
-- Generado por gen_livingnpc_split.py: no editar a mano.
require "LXLN_Core"

return LXLN.LoadPatched("media/lua/client/LivingNPCStorageRoutine.lua", {
    {
        id = "cada_companiero_con_su_duenio",
        count = 1,
        find = [=[
b.masterName==player:getUsername() and S.Profile(b.npcUid).auto then S.StepRoutine(z,b,player:getUsername(),now) end]=],
        repl = [=[
LXLN.OwnedByUs(b) and S.Profile(b.npcUid).auto then LXLN.asOwner(b.masterName,S.StepRoutine,z,b,b.masterName,now) end]=],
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
LXLN.onTick('LivingNPCStorageRoutine',]=],
    },
})
