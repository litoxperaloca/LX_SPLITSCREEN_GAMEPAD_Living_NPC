-- LX_SPLITSCREEN_GAMEPAD_Living_NPC: lee el ORIGINAL de Living NPC instalado
-- (media/lua/client/LivingNPCProposalAlerts.lua),
-- le aplica estos parches en memoria y lo ejecuta. Si el original cambia y un parche no
-- encaja, se omite y se avisa en pantalla y en console.txt.
-- Generado por gen_livingnpc_split.py: no editar a mano.
require "LXLN_Core"

return LXLN.LoadPatched("media/lua/client/LivingNPCProposalAlerts.lua", {
    {
        id = "en_su_mitad",
        count = 1,
        find = [=[
    panel:setVisible(true)
    -- UI-only sound]=],
        repl = [=[
    LXLN.center(panel,panel.notice.playerIndex or 0);panel:setVisible(true)
    if LXLN.hasPad(panel.notice.playerIndex or 0) then panel.notice.expires=getTimestampMs()+9000 end
    -- UI-only sound]=],
    },
    {
        id = "fiesta_de_quien",
        count = 1,
        find = [=[
table.insert(N.queue,1,{args=args,playerIndex=0})]=],
        repl = [=[
table.insert(N.queue,1,{args=args,playerIndex=args.playerIndex or 0})]=],
    },
    {
        id = "petalos_en_su_parte",
        count = 1,
        find = [=[
        local width,height=getCore():getScreenWidth(),getCore():getScreenHeight()
]=],
        repl = [=[
        local left,top,width,height=LXLN.box(panel.notice.playerIndex or 0)
]=],
    },
    {
        id = "petalos_x",
        count = 1,
        find = [=[
x=width*.1+(]=],
        repl = [=[
left=left,top=top,right=left+width,bottom=top+height,x=left+width*.1+(]=],
    },
    {
        id = "petalos_y",
        count = 1,
        find = [=[
y=-20-i%9*16,]=],
        repl = [=[
y=top-20-i%9*16,]=],
    },
    {
        id = "petalos_recorte",
        count = 1,
        find = [=[
            if texture then self:drawTextureScaledAspect(texture,x,y,]=],
        repl = [=[
            if texture and x>=e.left and y>=e.top and x+e.size<=e.right and y+e.size<=e.bottom then self:drawTextureScaledAspect(texture,x,y,]=],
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
        id = "x_cuadro",
        count = "*",
        find = [=[
Events.OnTick.Add(]=],
        repl = [=[
LXLN.onTick('LivingNPCProposalAlerts',]=],
    },
})
