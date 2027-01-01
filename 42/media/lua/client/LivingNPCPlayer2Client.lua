-- LX_SPLITSCREEN_GAMEPAD_Living_NPC: lee el ORIGINAL de Living NPC instalado
-- (media/lua/client/LivingNPCPlayer2Client.lua),
-- le aplica estos parches en memoria y lo ejecuta. Si el original cambia y un parche no
-- encaja, se omite y se avisa en pantalla y en console.txt.
-- Generado por gen_livingnpc_split.py: no editar a mano.
require "LXLN_Core"

return LXLN.LoadPatched("media/lua/client/LivingNPCPlayer2Client.lua", {
    {
        id = "un_jugador_por_vez",
        count = 1,
        find = [=[
 local player=getSpecificPlayer(0);if not player then return end
 if isClient() then sendClientCommand(player,'LivingNPC','Player2Profiles',{})]=],
        repl = [=[
 local player=LXLN.turn('perfiles');if not player then return end
 if isClient() then sendClientCommand(player,'LivingNPC','Player2Profiles',{})]=],
    },
    {
        id = "x_cuadro",
        count = "*",
        find = [=[
Events.OnTick.Add(]=],
        repl = [=[
LXLN.onTick('LivingNPCPlayer2Client',]=],
    },
})
