-- LX_SPLITSCREEN_GAMEPAD_Living_NPC: lee el ORIGINAL de Living NPC instalado
-- (media/lua/client/LivingNPCHealthMPClient.lua),
-- le aplica estos parches en memoria y lo ejecuta. Si el original cambia y un parche no
-- encaja, se omite y se avisa en pantalla y en console.txt.
-- Generado por gen_livingnpc_split.py: no editar a mano.
require "LXLN_Core"

return LXLN.LoadPatched("media/lua/client/LivingNPCHealthMPClient.lua", {
    {
        id = "solo_en_red",
        count = 1,
        find = [=[
require 'LivingNPCHealthSafety'
]=],
        repl = [=[
if not isClient() then return LivingNPCHealth end
require 'LivingNPCHealthSafety'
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
LXLN.onTick('LivingNPCHealthMPClient',]=],
    },
})
