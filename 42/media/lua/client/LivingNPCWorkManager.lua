-- LX_SPLITSCREEN_GAMEPAD_Living_NPC: lee el ORIGINAL de Living NPC instalado
-- (media/lua/client/LivingNPCWorkManager.lua),
-- le aplica estos parches en memoria y lo ejecuta. Si el original cambia y un parche no
-- encaja, se omite y se avisa en pantalla y en console.txt.
-- Generado por gen_livingnpc_split.py: no editar a mano.
require "LXLN_Core"

return LXLN.LoadPatched("media/lua/client/LivingNPCWorkManager.lua", {
    {
        id = "angosto_filas",
        count = 1,
        find = [=[
    local listY=90+fh+24
    self.driverShortcut=nil;self.summaryY=90
]=],
        repl = [=[
    local drop=LXLN.tight(self) and not register and math.max(36,fh+14)+10 or 0
    local listY=90+drop+fh+24
    self.driverShortcut=nil;self.summaryY=90+drop
]=],
    },
    {
        id = "angosto_chofer",
        count = 1,
        find = [=[
button(self,20,90,math.min(300,self.width-40),]=],
        repl = [=[
button(self,20,90+drop,math.min(300,self.width-40),]=],
    },
    {
        id = "angosto_chofer_resumen",
        count = 1,
        find = [=[
self.summaryY=90+math.max(36,fh+14)+10;]=],
        repl = [=[
self.summaryY=90+drop+math.max(36,fh+14)+10;]=],
    },
    {
        id = "angosto_paginas",
        count = 1,
        find = [=[
        local navWidth=(self.width-320)/3
]=],
        repl = [=[
        local navWidth=(self.width-320)/3;local navX,navY=300,45
        if drop>0 then navWidth=(self.width-20)/3;navX,navY=20,84 end
]=],
    },
    {
        id = "angosto_pagina_1",
        count = 1,
        find = [=[
button(self,300,45,]=],
        repl = [=[
button(self,navX,navY,]=],
    },
    {
        id = "angosto_pagina_2",
        count = 1,
        find = [=[
button(self,300+navWidth,45,]=],
        repl = [=[
button(self,navX+navWidth,navY,]=],
    },
    {
        id = "angosto_pagina_3",
        count = 1,
        find = [=[
button(self,300+2*navWidth,45,]=],
        repl = [=[
button(self,navX+2*navWidth,navY,]=],
    },
    {
        id = "angosto_orden_1",
        count = 1,
        find = [=[
button(self,20,bottom-35,]=],
        repl = [=[
button(self,20,bottom-35-drop,]=],
    },
    {
        id = "angosto_orden_2",
        count = 1,
        find = [=[
button(self,130,bottom-35,]=],
        repl = [=[
button(self,130,bottom-35-drop,]=],
    },
    {
        id = "angosto_orden_3",
        count = 1,
        find = [=[
button(self,240,bottom-35,]=],
        repl = [=[
button(self,240,bottom-35-drop,]=],
    },
    {
        id = "angosto_carpinteria",
        count = 1,
        find = [=[
button(self,610,bottom-35,math.min(180,self.width-630),]=],
        repl = [=[
button(self,drop>0 and 210 or 610,bottom-35,drop>0 and 180 or math.min(180,self.width-630),]=],
    },
    {
        id = "angosto_editar",
        count = 1,
        find = [=[
button(self,410,bottom-35,180,]=],
        repl = [=[
button(self,drop>0 and 20 or 410,bottom-35,180,]=],
    },
    {
        id = "x_uno_por_jugador",
        count = 1,
        find = [=[
local W=ISCollapsableWindow:derive('LivingNPCWorkManager')
]=],
        repl = [=[
local W=ISCollapsableWindow:derive('LivingNPCWorkManager')
LXLN.PerPlayer(W,'instance')
]=],
    },
    {
        id = "x_ancho_2",
        count = "*",
        find = [=[
getCore():getScreenWidth()]=],
        repl = [=[
LXLN.WW()]=],
    },
    {
        id = "x_alto_2",
        count = "*",
        find = [=[
getCore():getScreenHeight()]=],
        repl = [=[
LXLN.WH()]=],
    },
    {
        id = "x_quien",
        count = "*",
        find = [=[
getSpecificPlayer(0)]=],
        repl = [=[
LXLN.P()]=],
    },
    {
        id = "x_abrir",
        count = "*",
        find = [=[
:addToUIManager()]=],
        repl = [=[
:lxlnShow()]=],
    },
})
