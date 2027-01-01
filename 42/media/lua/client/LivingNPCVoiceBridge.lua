-- LX_SPLITSCREEN_GAMEPAD_Living_NPC: lee el ORIGINAL de Living NPC instalado
-- (media/lua/client/LivingNPCVoiceBridge.lua),
-- le aplica estos parches en memoria y lo ejecuta. Si el original cambia y un parche no
-- encaja, se omite y se avisa en pantalla y en console.txt.
-- Generado por gen_livingnpc_split.py: no editar a mano.
require "LXLN_Core"

return LXLN.LoadPatched("media/lua/client/LivingNPCVoiceBridge.lua", {
    {
        id = "el_jugador_mas_cercano",
        count = 1,
        find = [=[
local player=getSpecificPlayer(0)
]=],
        repl = [=[
local player=LXLN.nearest(z:getX(),z:getY(),z:getZ())
]=],
    },
})
