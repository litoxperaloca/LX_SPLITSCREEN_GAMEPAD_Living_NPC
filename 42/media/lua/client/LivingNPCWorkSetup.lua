-- LX_SPLITSCREEN_GAMEPAD_Living_NPC: lee el ORIGINAL de Living NPC instalado
-- (media/lua/client/LivingNPCWorkSetup.lua),
-- le aplica estos parches en memoria y lo ejecuta. Si el original cambia y un parche no
-- encaja, se omite y se avisa en pantalla y en console.txt.
-- Generado por gen_livingnpc_split.py: no editar a mano.
require "LXLN_Core"

return LXLN.LoadPatched("media/lua/client/LivingNPCWorkSetup.lua", {
    {
        id = "angosto_filas",
        count = 1,
        find = [=[
    local y=105;local gap=fh+22
]=],
        repl = [=[
    local y=105+(LXLN.tight(win) and math.max(36,fh+14)+10 or 0);local gap=fh+22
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
})
