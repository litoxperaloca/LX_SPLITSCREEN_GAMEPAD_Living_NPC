-- LX_SPLITSCREEN_GAMEPAD_Living_NPC: lee el ORIGINAL de Living NPC instalado
-- (media/lua/client/LivingNPCHealthRuntime.lua),
-- le aplica estos parches en memoria y lo ejecuta. Si el original cambia y un parche no
-- encaja, se omite y se avisa en pantalla y en console.txt.
-- Generado por gen_livingnpc_split.py: no editar a mano.
require "LXLN_Core"

return LXLN.LoadPatched("media/lua/client/LivingNPCHealthRuntime.lua", {
    {
        id = "todos_los_jugadores",
        count = 1,
        find = [=[
    local p=getSpecificPlayer(0)
    if p then L.actors['player:0']={uid='player:0',z=p,player=true} end
]=],
        repl = [=[
    for _,p in ipairs(LXLN.people()) do local id=LXLN.PA(p);L.actors[id]={uid=id,z=p,player=true} end
]=],
    },
    {
        id = "companieros_de_todos",
        needs = "todos_los_jugadores",
        count = 1,
        find = [=[
b.npcUid and p and C.IsOwnedBy(b,p) and z:isAlive()]=],
        repl = [=[
b.npcUid and LXLN.OwnedByUs(b) and z:isAlive()]=],
    },
    {
        id = "cada_grupo_con_los_suyos",
        count = 1,
        find = [=[
L.State(patient)~=nil and safe(a) and safe(b,true) and L.Near(a,b) and
]=],
        repl = [=[
L.State(patient)~=nil and safe(a) and safe(b,true) and L.Near(a,b) and
        (a.player and C.IsOwnedBy(b.b,a.z) or a.b and a.b.masterName==b.b.masterName) and
]=],
    },
    {
        id = "ayudan_a_los_suyos",
        count = 1,
        find = [=[
(not needsHands or medic) and LivingNPC.EmergencyMedicine.Adult(a.b) then]=],
        repl = [=[
(not needsHands or medic) and LivingNPC.EmergencyMedicine.Adult(a.b) and a.b.masterName==patient.b.masterName then]=],
    },
    {
        id = "x_curador",
        count = "*",
        find = [=[
'player:0']=],
        repl = [=[
LXLN.PA()]=],
    },
    {
        id = "x_cuadro",
        count = "*",
        find = [=[
Events.OnTick.Add(]=],
        repl = [=[
LXLN.onTick('LivingNPCHealthRuntime',]=],
    },
})
