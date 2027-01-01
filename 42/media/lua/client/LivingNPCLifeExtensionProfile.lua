-- LX_SPLITSCREEN_GAMEPAD_Living_NPC: lee el ORIGINAL de Living NPC instalado
-- (media/lua/client/LivingNPCLifeExtensionProfile.lua),
-- le aplica estos parches en memoria y lo ejecuta. Si el original cambia y un parche no
-- encaja, se omite y se avisa en pantalla y en console.txt.
-- Generado por gen_livingnpc_split.py: no editar a mano.
require "LXLN_Core"

return LXLN.LoadPatched("media/lua/client/LivingNPCLifeExtensionProfile.lua", {
    {
        id = "inventario_angosto_columna",
        count = 1,
        find = [=[
win.rail=math.min(290,math.max(210,math.floor(win.width*.22)))]=],
        repl = [=[
win.rail=LXLN.slim(win) and 0 or math.min(290,math.max(210,math.floor(win.width*.22)))]=],
    },
    {
        id = "inventario_angosto_alto",
        count = 1,
        find = [=[
    win.contentY=win.lnpcTabY+math.ceil(n/columns)*h+22
]=],
        repl = [=[
    win.contentY=LXLN.slim(win) and 92 or win.lnpcTabY+math.ceil(n/columns)*h+22
]=],
    },
    {
        id = "inventario_angosto_volver",
        count = 1,
        find = [=[
    back:bringToTop()
end
function P.Layout(win,f)]=],
        repl = [=[
    if LXLN.slim(win) then back:setX(150);back:setWidth(170);back:setY(win.footerY or win.contentBottom+16) end
    back:bringToTop()
end
function P.Layout(win,f)]=],
    },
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
