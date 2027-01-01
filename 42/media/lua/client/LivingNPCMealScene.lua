-- LX_SPLITSCREEN_GAMEPAD_Living_NPC: lee el ORIGINAL de Living NPC instalado
-- (media/lua/client/LivingNPCMealScene.lua),
-- le aplica estos parches en memoria y lo ejecuta. Si el original cambia y un parche no
-- encaja, se omite y se avisa en pantalla y en console.txt.
-- Generado por gen_livingnpc_split.py: no editar a mano.
require "LXLN_Core"

return LXLN.LoadPatched("media/lua/client/LivingNPCMealScene.lua", {
    {
        id = "en_su_parte",
        count = 1,
        find = [=[
    local panel=Panel:new(20,getCore():getScreenHeight()-140,500,110)
]=],
        repl = [=[
    local left,top,_,height=LXLN.box(s.player:getPlayerNum())
    local panel=Panel:new(left+20,top+height-140,500,110)
]=],
    },
    {
        id = "escape_del_teclado",
        count = 1,
        find = [=[
if key==Keyboard.KEY_ESCAPE and S.active then]=],
        repl = [=[
if key==Keyboard.KEY_ESCAPE and S.active and S.active.player:getPlayerNum()==0 and not LXLN.hasPad(0) then]=],
    },
    {
        id = "x_cuadro",
        count = "*",
        find = [=[
Events.OnTick.Add(]=],
        repl = [=[
LXLN.onTick('LivingNPCMealScene',]=],
    },
})
