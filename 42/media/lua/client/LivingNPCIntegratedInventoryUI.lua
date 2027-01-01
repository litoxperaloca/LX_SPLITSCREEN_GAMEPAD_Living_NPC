-- LX_SPLITSCREEN_GAMEPAD_Living_NPC: lee el ORIGINAL de Living NPC instalado
-- (media/lua/client/LivingNPCIntegratedInventoryUI.lua),
-- le aplica estos parches en memoria y lo ejecuta. Si el original cambia y un parche no
-- encaja, se omite y se avisa en pantalla y en console.txt.
-- Generado por gen_livingnpc_split.py: no editar a mano.
require "LXLN_Core"

return LXLN.LoadPatched("media/lua/client/LivingNPCIntegratedInventoryUI.lua", {
    {
        id = "inventario_angosto_medidas",
        count = 1,
        find = [=[
    local equipmentW=math.max(150,math.floor(width*.35));local gap=18
    local listW=math.max(60,math.floor((width-equipmentW-3*gap)/2))
    local npcX=x+equipmentW+gap;local playerX=npcX+listW+gap
]=],
        repl = [=[
    local slim=LXLN.slim(self)
    local equipmentW=slim and 250 or math.max(150,math.floor(width*.35));local gap=18
    local listW=slim and math.max(60,width-equipmentW-gap) or math.max(60,math.floor((width-equipmentW-3*gap)/2))
    local npcX=x+equipmentW+gap;local playerX=slim and npcX or npcX+listW+gap
]=],
    },
    {
        id = "inventario_angosto_lugares",
        count = 1,
        find = [=[
    local isChild=child(self);local modelY=top+46
]=],
        repl = [=[
    local playerY=slim and LXLN.stack(a,npcX,listW,top,bottom,fh) or titleY
    local isChild=child(self);local modelY=top+46
]=],
    },
    {
        id = "inventario_angosto_titulo",
        count = 1,
        find = [=[
self:drawText(T('PlayerItems'),playerX,titleY,]=],
        repl = [=[
self:drawText(T('PlayerItems'),playerX,playerY,]=],
    },
    {
        id = "inventario_angosto_modelo",
        count = 1,
        find = [=[
math.max(70,math.min(300,bottom-modelY-240))]=],
        repl = [=[
math.max(70,math.min(300,bottom-modelY-240-(slim and fh+94 or 0)))]=],
    },
    {
        id = "inventario_angosto_armas",
        count = 1,
        find = [=[
math.min(bottom-220,modelY+modelH+fh+20)]=],
        repl = [=[
math.min(bottom-220,modelY+modelH+fh+20+(slim and fh+84 or 0))]=],
    },
    {
        id = "inventario_angosto_arma",
        count = 1,
        find = [=[
        local slotX=x+equipmentW*.25+(i-1)*(equipmentW*.25)
]=],
        repl = [=[
        local slotX=slim and x+93 or x+equipmentW*.25+(i-1)*(equipmentW*.25)
        local weaponY=slim and weaponY-(2-i)*(fh+84) or weaponY
]=],
    },
    {
        id = "x_menu",
        count = "*",
        find = [=[
ISContextMenu.get(0,getMouseX(),getMouseY())]=],
        repl = [=[
LXLN.menu()]=],
    },
})
