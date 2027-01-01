-- LX_SPLITSCREEN_GAMEPAD_Living_NPC: lee el ORIGINAL de Living NPC instalado
-- (media/lua/client/LivingNPCHealthPlayerCare.lua),
-- le aplica estos parches en memoria y lo ejecuta. Si el original cambia y un parche no
-- encaja, se omite y se avisa en pantalla y en console.txt.
-- Generado por gen_livingnpc_split.py: no editar a mano.
require "LXLN_Core"

return LXLN.LoadPatched("media/lua/client/LivingNPCHealthPlayerCare.lua", {
    {
        id = "cualquier_jugador",
        count = 1,
        find = [=[
p.z~=getSpecificPlayer(0)]=],
        repl = [=[
not LXLN.isLocal(p.z)]=],
    },
    {
        id = "su_lugar_ocupado",
        count = 1,
        find = [=[
busy('player:0',token)]=],
        repl = [=[
busy(LXLN.PA(p.z),token)]=],
    },
    {
        id = "su_lugar",
        count = 1,
        find = [=[
L.service.locks['player:0']~=j.id]=],
        repl = [=[
L.service.locks[LXLN.PA(j.patient.z)]~=j.id]=],
    },
    {
        id = "su_lugar_libre",
        count = 1,
        find = [=[
ipairs({j.medic.uid,'player:0'})]=],
        repl = [=[
ipairs({j.medic.uid,LXLN.PA(j.patient.z)})]=],
    },
    {
        id = "su_lugar_tomado",
        count = 1,
        find = [=[
L.service.locks['player:0']=id
 L.actors[m.uid]=m;L.actors['player:0']={uid='player:0',z=p.z,player=true}]=],
        repl = [=[
local who=LXLN.PA(p.z);L.service.locks[who]=id
 L.actors[m.uid]=m;L.actors[who]={uid=who,z=p.z,player=true}]=],
    },
})
