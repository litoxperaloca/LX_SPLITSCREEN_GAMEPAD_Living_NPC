-- LX_SPLITSCREEN_GAMEPAD_Living_NPC: lee el ORIGINAL de Living NPC instalado
-- (media/lua/client/LivingNPCHealthGauge.lua),
-- le aplica estos parches en memoria y lo ejecuta. Si el original cambia y un parche no
-- encaja, se omite y se avisa en pantalla y en console.txt.
-- Generado por gen_livingnpc_split.py: no editar a mano.
require "LXLN_Core"

return LXLN.LoadPatched("media/lua/client/LivingNPCHealthGauge.lua", {
    {
        id = "en_cada_mitad",
        count = 1,
        find = [=[
function P:prerender()
]=],
        repl = [=[
function P:prerender() return LXLN.each(self,self.lxDraw) end
function P:lxDraw()
]=],
    },
})
