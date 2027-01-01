-- LX_SPLITSCREEN_GAMEPAD_Living_NPC: lee el ORIGINAL de Living NPC instalado
-- (media/lua/client/LivingNPCProposalScene.lua),
-- le aplica estos parches en memoria y lo ejecuta. Si el original cambia y un parche no
-- encaja, se omite y se avisa en pantalla y en console.txt.
-- Generado por gen_livingnpc_split.py: no editar a mano.
require "LXLN_Core"

return LXLN.LoadPatched("media/lua/client/LivingNPCProposalScene.lua", {
    {
        id = "fiesta_de_quien",
        count = 1,
        find = [=[
LivingNPC.ProposalAlerts.Celebrate({id='couple:'..h.q.id,]=],
        repl = [=[
LivingNPC.ProposalAlerts.Celebrate({playerIndex=h.p and h.p:getPlayerNum(),id='couple:'..h.q.id,]=],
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
LXLN.onTick('LivingNPCProposalScene',]=],
    },
})
