-- LX_SPLITSCREEN_GAMEPAD_Living_NPC: lee el ORIGINAL de Living NPC instalado
-- (media/lua/client/LivingNPCHealthApproach.lua),
-- le aplica estos parches en memoria y lo ejecuta. Si el original cambia y un parche no
-- encaja, se omite y se avisa en pantalla y en console.txt.
-- Generado por gen_livingnpc_split.py: no editar a mano.
require "LXLN_Core"

return LXLN.LoadPatched("media/lua/client/LivingNPCHealthApproach.lua", {
    {
        id = "quien_cura",
        count = 1,
        find = [=[
if healer~='player:0' then]=],
        repl = [=[
if not LXLN.isPA(healer) then]=],
    },
    {
        id = "cuando_llega",
        count = 1,
        find = [=[
action:setOnComplete(function() pending[uid]=nil;approach(uid,wound,operation,body,attempt+1) end)]=],
        repl = [=[
action:setOnComplete(LXLN.bind(function() pending[uid]=nil;approach(uid,wound,operation,body,attempt+1) end))]=],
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
        id = "x_curador",
        count = "*",
        find = [=[
'player:0']=],
        repl = [=[
LXLN.PA()]=],
    },
})
