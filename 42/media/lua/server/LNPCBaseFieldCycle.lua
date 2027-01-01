-- LX_SPLITSCREEN_GAMEPAD_Living_NPC: lee el ORIGINAL de Living NPC instalado
-- (media/lua/server/LNPCBaseFieldCycle.lua),
-- le aplica estos parches en memoria y lo ejecuta. Si el original cambia y un parche no
-- encaja, se omite y se avisa en pantalla y en console.txt.
-- Generado por gen_livingnpc_split.py: no editar a mano.
require "LXLN_Core"

return LXLN.LoadPatched("media/lua/server/LNPCBaseFieldCycle.lua", {
    {
        id = "su_duenio",
        count = 1,
        find = [=[
 local p=getSpecificPlayer(0)
 if not p or p:getUsername()~=j.owner]=],
        repl = [=[
 local p=LXLN.Owner(j.owner)
 if not p or p:getUsername()~=j.owner]=],
    },
})
