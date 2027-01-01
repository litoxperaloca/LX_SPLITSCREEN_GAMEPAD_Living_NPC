-- LX_SPLITSCREEN_GAMEPAD_Living_NPC: lee el ORIGINAL de Living NPC instalado
-- (media/lua/client/LivingNPCSpeech.lua),
-- le aplica estos parches en memoria y lo ejecuta. Si el original cambia y un parche no
-- encaja, se omite y se avisa en pantalla y en console.txt.
-- Generado por gen_livingnpc_split.py: no editar a mano.
require "LXLN_Core"

return LXLN.LoadPatched("media/lua/client/LivingNPCSpeech.lua", {
    {
        id = "en_cada_mitad",
        count = 1,
        find = [=[
function Overlay:prerender()
]=],
        repl = [=[
function Overlay:prerender() return LXLN.each(self,self.lxDraw) end
function Overlay:lxDraw()
]=],
    },
    {
        id = "tambien_con_dos",
        count = 1,
        find = [=[
    if (getNumActivePlayers() or 1)>1 then return end
]=],
        repl = [=[
]=],
    },
    {
        id = "x_ancho_2",
        count = "*",
        find = [=[
getCore():getScreenWidth()]=],
        repl = [=[
LXLN.SW()]=],
    },
    {
        id = "x_alto_2",
        count = "*",
        find = [=[
getCore():getScreenHeight()]=],
        repl = [=[
LXLN.SH()]=],
    },
})
