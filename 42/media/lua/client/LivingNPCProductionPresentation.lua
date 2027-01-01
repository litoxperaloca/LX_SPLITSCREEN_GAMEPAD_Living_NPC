-- LX_SPLITSCREEN_GAMEPAD_Living_NPC: lee el ORIGINAL de Living NPC instalado
-- (media/lua/client/LivingNPCProductionPresentation.lua),
-- le aplica estos parches en memoria y lo ejecuta. Si el original cambia y un parche no
-- encaja, se omite y se avisa en pantalla y en console.txt.
-- Generado por gen_livingnpc_split.py: no editar a mano.
require "LXLN_Core"

return LXLN.LoadPatched("media/lua/client/LivingNPCProductionPresentation.lua", {
    {
        id = "x_cursor_propio_x",
        count = "*",
        find = [=[
:getMouseX()]=],
        repl = [=[
:lxMouseX()]=],
    },
    {
        id = "x_cursor_propio_y",
        count = "*",
        find = [=[
:getMouseY()]=],
        repl = [=[
:lxMouseY()]=],
    },
    {
        id = "x_cursor_propio_x2",
        count = "*",
        find = [=[
:lxMouseX()]=],
        repl = [=[
:getMouseX()]=],
    },
    {
        id = "x_cursor_propio_y2",
        count = "*",
        find = [=[
:lxMouseY()]=],
        repl = [=[
:getMouseY()]=],
    },
})
