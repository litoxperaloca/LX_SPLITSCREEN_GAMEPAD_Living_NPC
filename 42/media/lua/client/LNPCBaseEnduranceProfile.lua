-- LX_SPLITSCREEN_GAMEPAD_Living_NPC: lee el ORIGINAL de Living NPC instalado
-- (media/lua/client/LNPCBaseEnduranceProfile.lua),
-- le aplica estos parches en memoria y lo ejecuta. Si el original cambia y un parche no
-- encaja, se omite y se avisa en pantalla y en console.txt.
-- Generado por gen_livingnpc_split.py: no editar a mano.
require "LXLN_Core"

return LXLN.LoadPatched("media/lua/client/LNPCBaseEnduranceProfile.lua", {
    {
        id = "inventario_angosto_retrato",
        count = 1,
        find = [=[
30,43,win.width*.5,{.39,.8,.73})
]=],
        repl = [=[
30,43,win.width*.5,{.39,.8,.73})
    if LXLN.slim(win) then LivingNPC.Portrait3D.Show(win,nil);win.lnpcLTTStats=nil;return end
]=],
    },
})
